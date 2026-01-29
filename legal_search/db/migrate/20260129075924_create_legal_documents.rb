class CreateLegalDocuments < ActiveRecord::Migration[7.2]
  def change
    create_table :legal_documents do |t|
      t.string :title
      t.text :content
      t.string :section
      t.string :category

      t.timestamps
    end
  end
end
