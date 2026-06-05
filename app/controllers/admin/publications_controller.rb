module Admin
  class PublicationsController < Admin::ApplicationController
    def index
      @publications = Publication.all.order(created_at: :desc)
    end

    def destroy
      @publication = Publication.find(params[:id])
      @publication.destroy
      redirect_to admin_publications_path, notice: "Publicação excluída com sucesso."
    end
  end
end
