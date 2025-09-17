require "test_helper"

class DeputiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    # Criar um deputado de teste para a listagem
    @deputy = Deputy.create!(name: "Deputado de Teste", ideCadastro: 999, state: "CE")
  end

  test "should get index" do
    get deputies_url, params: { state: 'CE' }
    assert_response :success
    assert_select "h1", "Ranking de Gastos dos Deputados de CE"
  end

  test "should show deputy" do
    get deputy_url(@deputy)
    assert_response :success
    assert_select "h1", "Gastos de #{@deputy.name}"
  end
end