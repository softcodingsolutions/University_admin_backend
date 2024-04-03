scope :api do
  scope :v1 do
    use_doorkeeper do
      skip_controllers :authorizations, :applications, :authorized_applications
    end
  end
end

namespace :api, defaults: {format: :json} do
  namespace :v1 do
    get "/get_authorization_details", to: "home#get_authorization_details"
    get "/check_login_status", to: "users#check_login_status"

    resources :universities do
      member do
        post :approve_university
        post :reject_university
      end
    end

    resources :users do
      collection do
        get :find_user
      end
    end
  end
end