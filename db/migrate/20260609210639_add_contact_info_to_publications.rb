class AddContactInfoToPublications < ActiveRecord::Migration[8.1]
  def change
    add_column :publications, :contact_info, :string
  end
end
