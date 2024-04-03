module Api
  module V1
    class UsersController < ApiController
      skip_before_action :doorkeeper_authorize!
      def find_user
        found_user = User.find_by(id: doorkeeper_token[:resource_owner_id])
        return render json: { message: 'Not found' }, status: :ok unless found_user.present?

        render json: {
          message: 'User found',
          user: found_user,
          roles: found_user.roles.pluck(:name)
        }, status: :ok
      end

      def check_login_status
        return render json: { message: 'Not authorized', login: false }, status: :ok unless doorkeeper_token

        if doorkeeper_token.expired? || doorkeeper_token.revoked_at.present?
          render json: { login: false }, status: :ok
        else
          render json: { login: true }, status: :ok
        end
      end
    end
  end
end
