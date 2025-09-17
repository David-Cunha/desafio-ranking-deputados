require "test_helper"

class UploadsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get uploads_new_url
    assert_response :success
  end

  test "should create deputies and expenses from uploaded file" do
    # Usamos o helper 'fixture_file_upload' para simular o upload do nosso arquivo de teste
    csv_file = fixture_file_upload("test_data.csv", "text/csv")

    # Verificamos que o banco de dados aumenta em 1 para cada model
    assert_difference ["Deputy.count", "Expense.count"], 1 do
      post uploads_url, params: { csv_file: csv_file, state: "SP" }
    end

    assert_redirected_to deputies_url(state: "SP")
    assert_equal "Dados importados com sucesso!", flash[:notice]

    # Verifica se os dados foram criados corretamente
    deputy = Deputy.find_by(ideCadastro: 987)
    assert_not_nil deputy
    assert_equal "Deputado Fixture", deputy.name
    assert_equal 1, deputy.expenses.count
    assert_equal 99.99, deputy.expenses.first.amount
  end
end