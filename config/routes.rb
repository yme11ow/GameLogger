Rails.application.routes.draw do
  get "games/index"
  get "games/show"
  get "home/index"
  devise_for :users, controllers: { confirmations: "users/confirmations", registrations: "users/registrations" }
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  root to: "home#index"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  get "/settings", to: "settings#show", as: :settings_show
  patch "/settings", to: "settings#update", as: :settings_update

  post "/sync/steam", to: "syncs#steam", as: :sync_steam

  resources :games, only: [ :index, :show, :update ]

  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?
end
