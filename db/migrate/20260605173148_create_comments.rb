class CreateComments < ActiveRecord::Migration[8.1]
  def change
    create_table :comments do |t|
      t.references :publication, null: false, foreign_key: true
      t.string :content
      t.string :author_name
      t.string :session_hash

      t.timestamps
    end
  end
end
