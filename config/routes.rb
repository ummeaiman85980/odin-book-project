Rails.application.routes.draw do
  # Devise authentication
  devise_for :users

  # Root path
  root 'posts#index'

  # Posts with nested comments and likes
  resources :posts do
    resources :comments, only: [:create, :destroy]
    resources :likes, only: [:create, :destroy]
  end

  # Friendships
  resources :friendships, only: [:create, :update, :destroy]

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
 