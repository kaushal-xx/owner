Rails.application.routes.draw do
  resource :registration, only: [ :new, :create ]
  resource :session
  resources :passwords, param: :token

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#index"
end
