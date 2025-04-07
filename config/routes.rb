Rails.application.routes.draw do
  if Rails.env.development? || Rails.env.test?
    mount Rswag::Ui::Engine => "/api-docs"
    mount Rswag::Api::Engine => "/api-docs"
  end
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :ingredients, only: [ :index, :create, :update, :destroy, :show ] do
        member do
          get :check_availability
          post :reduce_stock
        end
      end
    end
  end
end
