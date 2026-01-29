Rails.application.routes.draw do
  # Devise authentication
  devise_for :users, controllers: {
    omniauth_callbacks: 'users/omniauth_callbacks',
    registrations: 'users/registrations'
  }

  # Handle GET requests to sign_out path (for bookmarks/manual access)
  get 'users/sign_out', to: redirect('/')

  # Root path
  root 'posts#index'

  # Posts with nested comments and likes
  resources :posts do
    resources :comments, only: [:create, :destroy]
    resources :likes, only: [:create, :destroy]
  end

  resources :friendships, only: [:create, :update, :destroy]

  # User routes - exclude paths that conflict with Devise
  resources :users, only: [:index, :show], constraints: { id: /\d+/ }

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
 