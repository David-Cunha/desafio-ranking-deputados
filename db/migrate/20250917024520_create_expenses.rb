class CreateExpenses < ActiveRecord::Migration[8.0]
  def change
    create_table :expenses do |t|
      t.references :deputy, null: false, foreign_key: true
      t.string :supplier
      t.string :description
      t.decimal :valorLiquido, precision: 10, scale: 2
      t.date :issued_at
      t.string :document_url

      t.timestamps
    end
  end
end
