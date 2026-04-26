Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  get "manifest" => "pwa#manifest", as: :pwa_manifest, defaults: { format: :json }

  root "recipes#index"

  resources :recipes do
    member do
      patch :toggle_favorite
    end
  end

  resource :shopping_list, only: [:show, :create]

  get "favorites", to: "favorites#index"
end
