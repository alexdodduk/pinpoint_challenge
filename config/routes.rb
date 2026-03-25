Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "roles#index"

  resources :roles do
    resources :skills,     module: :roles
    resources :interviews, module: :roles
  end

  resources :candidates

  resources :transcripts, only: [] do
    resource :analysis, only: [:create], module: :transcripts
  end
end
