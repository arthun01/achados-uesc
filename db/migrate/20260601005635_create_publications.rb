class CreatePublications < ActiveRecord::Migration[8.1]
  def change
    create_table :publications do |t|
      t.string :title, null: false
      t.text :description
      t.string :location
      t.integer :kind, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.string :category
      t.string :author_token, null: false

      t.timestamps
    end

    add_index :publications, [ :status, :created_at ]
    add_index :publications, :author_token
  end
end
