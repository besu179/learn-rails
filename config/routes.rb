Rails.application.routes.draw do
  get "microposts/create"
  get "microposts/destroy"
  get "password_resets/new"
  get "password_resets/edit"
  get "/login",  to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
  resources :users do
    member do
      get :following, :followers
    end
  end


  root "static_pages#home"
  get "/signup", to: "users#new"
  get "static_pages/home"
  get "/help", to: "static_pages#help"
  get "/about", to: "static_pages#about"
  get "/contact", to: "static_pages#contact"
  resources :account_activations, only: [ :edit ]

  get "up" => "rails/health#show", as: :rails_health_check
  resources :password_resets, only: [ :new, :create, :edit, :update ]

  resources :users
  resources :microposts

  resources :relationships, only: [ :create, :destroy ]

  get "/microposts", to: "static_pages#home"
end
