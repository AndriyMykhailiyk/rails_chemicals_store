Rails.application.routes.draw do
  get 'pages/about'
  get 'carts/show'
  get  '/login',  to: 'sessions#new'
  post '/login',  to: 'sessions#create'
  delete "/logout", to: "sessions#destroy", as: "logout"
  get '/cart', to: 'carts#show', as: 'cart'
  post '/cart/add', to: 'carts#add', as: 'add_to_cart'
  delete '/cart/remove', to: 'carts#remove', as: 'remove_from_cart'
  get '/about', to: 'pages#about'
  get "/delivery", to: "pages#delivery", as: :delivery


  patch "cart/increase", to: "carts#increase"
  patch "cart/decrease", to: "carts#decrease"

  get "/favorites", to: "favorites#index"
  post "/favorites/toggle", to: "favorites#toggle"

  post "/register", to: "registrations#create"
  resources :products
  root 'sessions#new'
  end
