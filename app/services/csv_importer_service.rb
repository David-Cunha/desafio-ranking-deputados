require 'csv'

class CsvImporterService
  def initialize(file, state)
    @file = file
    @state = state
  end

  def call
    # Usamos uma transação para garantir que, se algo der errado,
    # nada seja salvo no banco de dados.
    ActiveRecord::Base.transaction do
      CSV.foreach(@file.path, headers: true, col_sep: ';', encoding: 'ISO-8859-1:UTF-8') do |row|
        # 1. Ignorar linhas que não são do estado desejado
        next unless row['sgUF'] == @state

        # 2. Encontrar ou criar o deputado
        # Usamos find_or_create_by para evitar duplicatas
        deputy = Deputy.find_or_create_by!(ideCadastro: row['ideCadastro']) do |d|
          d.name = row['txNomeParlamentar']
          d.state = row['sgUF']
        end

        # 3. Criar a despesa associada ao deputado
        Expense.create!(
          deputy: deputy,
          supplier: row['txtFornecedor'],
          amount: row['vlrLiquido'].tr(',', '.').to_f, # O valor vem com vírgula
          issued_at: Date.parse(row['datEmissao']),
          document_url: row['urlDocumento']
        )
      end
    end
    true # Retorna true se tudo correu bem
  rescue => e
    # Em ambiente de desenvolvimento, vamos forçar o erro a aparecer na tela
    raise e if Rails.env.development?

    # Se ocorrer um erro, a transação será revertida
    Rails.logger.error "Erro ao importar CSV: #{e.message}"
    false # Retorna false em caso de erro
  end
end