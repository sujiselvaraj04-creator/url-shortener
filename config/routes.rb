Rails.application.routes.draw do
  get 'redirects/show'
  devise_for :users

  root "short_urls#index"

  resources :short_urls, only: [:index, :new, :create]

  get '/s/:short_code', to: 'redirects#show', as: :short
end
