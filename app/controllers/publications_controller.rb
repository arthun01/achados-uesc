class PublicationsController < ApplicationController
  allow_unauthenticated_access
  before_action :ensure_author_token, only: %i[new create]

  rate_limit to: 5, within: 15.minutes, by: -> { cookies.signed[:author_token] || request.remote_ip }, only: :create, with: -> { render "errors/rate_limit", status: :too_many_requests, layout: "application" }

  def index
    @publications = Publication.active.search_by_query(params[:query]).order(created_at: :desc)

    if Publication.kinds.key?(params[:filter])
      @publications = @publications.filter_by_kind(params[:filter])
    elsif Publication::CATEGORIES.include?(params[:filter])
      @publications = @publications.filter_by_category(params[:filter])
    end
  end

  def show
    @publication = Publication.find(params[:id])
  end

  def new
    @publication = Publication.new(kind: params[:kind] || "lost")
  end

  def create
    @publication = Publication.new(publication_params)
    @publication.author_token = cookies.signed[:author_token]

    if params[:security_warning_accepted] != "1"
      @publication.errors.add(:base, t(".accept_security_warning"))
      render :new, status: :unprocessable_entity
      return
    end

    if @publication.save
      redirect_to publication_path(@publication), notice: t(".success")
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def publication_params
    params.require(:publication).permit(:title, :description, :location, :category, :kind, :image, :contact_info, :contact_consent)
  end

  def ensure_author_token
    cookies.permanent.signed[:author_token] ||= SecureRandom.uuid
  end
end
