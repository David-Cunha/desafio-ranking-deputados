class DeputiesController < ApplicationController
  def index
    @state = params[:state]

    # REQUISITO: Evitar N + 1 nas queries
    # Esta query é otimizada. Ela busca todos os deputados do estado,
    # calcula a soma das despesas e ordena do maior para o menor gasto,
    # tudo em uma única consulta ao banco de dados.
    @deputies = Deputy.where(state: @state)
                       .left_joins(:expenses)
                       .select('deputies.*, SUM(expenses.amount) as total_spent')
                       .group('deputies.id')
                       .order('total_spent DESC')
  end

  def show
    # REQUISITO: Evitar N + 1
    # Usamos .with_attached_... se tivessemos imagens, ou .includes para associações.
    # Aqui, já carregamos o deputado e depois suas despesas.
    @deputy = Deputy.find(params[:id])
    @expenses = @deputy.expenses.order(amount: :desc)

    # REQUISITO: Destacar a maior despesa
    @highest_expense = @expenses.first
  end
end