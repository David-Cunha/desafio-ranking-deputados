class FixAmountColumnInExpenses < ActiveRecord::Migration[8.0]
  def change
    # Adiciona a coluna 'amount' que faltou.
    # O tipo decimal é o correto para dinheiro.
    # 'precision' é o total de dígitos e 'scale' são as casas decimais.
    add_column :expenses, :amount, :decimal, precision: 10, scale: 2

    # Remove a coluna 'iss' que foi criada por engano.
    remove_column :expenses, :iss, :string
  end
end