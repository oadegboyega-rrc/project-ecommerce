Rails.application.routes.draw do
  get '/pages/:slug', to: 'pages#show', as: :page
  # get '/:slug', to: 'pages#show', as: :page
  get "orders/index"
  get "orders/show"
  get "checkout/new", to: "checkout#new", as: :checkout_new
  post "checkout/create", to: "checkout#create", as: :checkout_create
  get "checkout/success", to: "checkout#success", as: :checkout_success
  get "cart/show"
  get "cart/add_item"
  get "cart/remove_item"
  get "cart/update_item"
    resources :cart, only: [:show, :create, :update, :destroy] do
      member do
        post 'add_item'
        delete 'remove_item'
      end
    end
  resources :products, only: [:index, :show]
  resources :orders, only: [:index, :show]
  root to: "products#index"
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
