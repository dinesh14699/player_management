Rails.application.routes.draw do
  root "players#index"

  resources :players, only: [:index, :new, :create, :destroy]
  resources :matches, only: [:new, :create]
  get "up" => "rails/health#show", as: :rails_health_check
end


