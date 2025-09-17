class UploadsController < ApplicationController
  def new
  end

  def create
    puts "-------------------------------------------"
    puts "CHEGUEI NA ACTION CREATE! PARÂMETROS:"
    puts params.inspect
    puts "-------------------------------------------"

    file = params[:csv_file]
    state = params[:state].upcase
    
    file = params[:csv_file]
    state = params[:state].upcase

    # Validação simples
    if file.nil? || state.blank?
      flash[:alert] = "Por favor, envie um arquivo e informe a sigla do estado."
      redirect_to new_upload_path
      return
    end

    # Limpa os dados antigos antes de importar novos
    Deputy.where(state: state).destroy_all

    # Chama nosso serviço
    success = CsvImporterService.new(file, state).call

    if success
      flash[:notice] = "Dados importados com sucesso!"
      redirect_to deputies_path(state: state) # Redireciona para a listagem
    else
      flash[:alert] = "Ocorreu um erro ao importar o arquivo CSV."
      redirect_to new_upload_path
    end
  end
end