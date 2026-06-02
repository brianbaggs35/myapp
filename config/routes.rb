Rails.application.routes.draw do
  get 'dashboard/index'
  root 'dashboard#index'
# Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
namespace :api do
  post '/login', to: 'auth#login'
  post '/logout', to: 'auth#logout'
  get '/me', to: 'auth#me'
end
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  get '*path', to: 'dashboard#index', constraints: ->(req) do
  !req.xhr? && req.format.html?
   # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
   # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
   # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
 end
  # Defines the root path route ("/")
  # root "posts#index"
end
