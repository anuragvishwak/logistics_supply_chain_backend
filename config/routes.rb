Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :organizations, only: [ :index, :create ]
  resources :users, only: [ :index, :create, :update ]
  resources :orders, only: [ :index, :create ]
  resources :fleets, only: [ :index, :create, :update ]
  resources :assets, only: [ :index, :create ]
  resources :shipments, only: [ :index, :create ]
  post "/login", to: "auth#login"

  # optional future routes
  # delete "/logout", to: "auth#logout"
  # get "/me", to: "auth#me"
end
