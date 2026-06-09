Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :publications, only: %i[index new create show] do
    resources :comments, only: %i[create destroy]
    scope module: :publications do
      resource :resolution, only: [ :destroy ]
    end
  end

  get "/manage/:token", to: "publications/resolutions#edit", as: :manage_publication

  namespace :admin do
    root to: "dashboards#show"
    resource :dashboard, only: %i[show]
    resources :publications, only: %i[index destroy]
  end

  root "publications#index"
end
