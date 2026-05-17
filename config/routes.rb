Rails.application.routes.draw do
  resources :topics
  resources :members
  
  resources :groups do
    get :members, on: :member, defaults: { format: :json }
    member do
      get :add_member
      post :add_member_to_group
      delete :remove_member
    end
  end
  
  resources :match_cycles do
    member do
      post :run_matching
    end
  end

  resources :availability_submissions

  root 'match_cycles#index'

  get "up" => "rails/health#show", as: :rails_health_check

  require 'sidekiq/web'
  mount Sidekiq::Web => '/sidekiq'
end