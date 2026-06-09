class Publications::ResolutionsController < ApplicationController
  allow_unauthenticated_access
  before_action :set_publication, only: %i[destroy]
  before_action :authorize_author!, only: %i[destroy]

  def edit
    publication = Publication.find_by!(author_token: params[:token])
    cookies.permanent.signed[:author_token] = publication.author_token
    redirect_to publication_path(publication), notice: t("publications.resolutions.restored")
  end

  def destroy
    @publication.destroy
    redirect_to root_path, notice: t("publications.resolutions.destroyed")
  end

  private

  def set_publication
    @publication = Publication.find(params[:publication_id])
  end

  def authorize_author!
    return if cookies.signed[:author_token] == @publication.author_token

    redirect_to root_path, alert: t("publications.resolutions.unauthorized")
  end
end
