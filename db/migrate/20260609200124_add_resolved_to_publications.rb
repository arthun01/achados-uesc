class AddResolvedToPublications < ActiveRecord::Migration[8.1]
  def change
    add_column :publications, :resolved, :boolean, default: false, null: false
  end
end
