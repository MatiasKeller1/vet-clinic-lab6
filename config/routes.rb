Rails.application.routes.draw do
  resources :owners
  resources :pets
  resources :vets

  resources :appointments do
    resources :treatments, only: [:new, :create, :edit, :update, :destroy]
  end
  get "up" => "rails/health#show", as: :rails_health_check

  root "owners#index"
end
