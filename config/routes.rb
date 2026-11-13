
Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  resource :profile, only: %i[show update]
  get "sign_up", to: "registrations#new", as: :sign_up
  post "sign_up", to: "registrations#create"
  root "tasks#index"
  resources :tasks
end