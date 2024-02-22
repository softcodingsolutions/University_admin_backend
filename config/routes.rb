Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  draw :api_routes

  root to: proc { [200, {}, ['UNIVERSITY ADMIN API APP']] }
  # Defines the root path route ("/")
  # root "articles#index"
end
