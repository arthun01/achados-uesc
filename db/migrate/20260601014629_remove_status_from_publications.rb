class RemoveStatusFromPublications < ActiveRecord::Migration[8.1]
  def change
    remove_column :publications, :status, :integer
  end
end
