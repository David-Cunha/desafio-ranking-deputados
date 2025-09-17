class CreateDeputies < ActiveRecord::Migration[8.0]
  def change
    create_table :deputies do |t|
      t.string :name
      t.integer :ideCadastro
      t.string :state

      t.timestamps
    end
  end
end
