Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      get "/tasks" => "tasks#index"
      post "/tasks" => "tasks#create"
      get "/tasks/:id" => "tasks#show"
      put "/tasks/:id" => "tasks#update"
      patch "/tasks/:id" => "tasks#update"
      delete "/tasks/:id" => "tasks#destroy"

      post "/users" => "users#create"
      post "/login" => "sessions#create"
      get "/me" => "users#me"
    end
  end
end
