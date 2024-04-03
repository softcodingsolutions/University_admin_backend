module Api
  module V1
    class HomeController < ApiController
      skip_before_action :doorkeeper_authorize!

      def get_authorization_details
        doorkeeper_client = Doorkeeper::Application.first
    
        render json: {
          doorkeeper: {
            name: doorkeeper_client.name,
            client_id: doorkeeper_client.uid,
            client_secret: doorkeeper_client.secret
          }, status: :ok
        }
      end
    end
  end
end