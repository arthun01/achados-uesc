class AddArchivedToPublications < ActiveRecord::Migration[8.1]
  def change
    add_column :publications, :archived, :boolean, default: false, null: false
  end
end
