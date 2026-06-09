require "csv"

module Admin
  class DashboardsController < ApplicationController
    def show
      @total_active = Publication.active.count
      @total_archived = Publication.where(archived: true).count

      @top_categories = Publication.active.group(:category).order("count_all DESC").limit(5).count
      @top_locations = Publication.active.group(:location).order("count_all DESC").limit(5).count

      respond_to do |format|
        format.html
        format.csv { send_data generate_csv, filename: "relatorio-achados-uesc-#{Date.today}.csv" }
      end
    end

    private

    def generate_csv
      publications = Publication.where("created_at >= ?", 1.year.ago).order(created_at: :desc)

      CSV.generate(headers: true) do |csv|
        csv << [ "ID", "Título", "Tipo", "Categoria", "Localização", "Contato", "Criado em", "Arquivado" ]

        publications.each do |pub|
          csv << [
            pub.id,
            pub.title,
            pub.kind,
            pub.category,
            pub.location,
            pub.contact_info,
            pub.created_at.strftime("%d/%m/%Y %H:%M"),
            pub.archived? ? "Sim" : "Não"
          ]
        end
      end
    end
  end
end
