Rails.application.routes.draw do
  get "deputies/index"
  get "deputies/show"
  get "uploads/new"
  get "uploads/create"
  # A página inicial será a de upload
  root 'uploads#new'

  # Rota para o upload do arquivo
  resources :uploads, only: [:new, :create]

  # Rotas para listar os deputados e ver os detalhes de cada um
  resources :deputies, only: [:index, :show]
end