Rails.application.routes.draw do
  get "protected_resources/show"
  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check

  # Resources for tasks (CRUD operations)
  resources :tasks

  # Users routes: only create for registration and login
  resources :users, only: [:create]

  # Login route for users
  post 'users/login', to: 'users#login'

  # Protected resource route
  get 'protected_resource', to: 'protected_resources#show'

  # Defines the root path route ("/")
  # root "posts#index"
end