# frozen_string_literal: true

require 'net/http'
require 'json'

module Api
  module V1
    # Universities Controller
    class UniversitiesController < ApiController
      def index
        status = params[:status]

        @universities = University.send(status) if status

        if @universities.any?
          render json: { message: 'Universities found', data: { universities: @universities } }, status: :ok
        else
          render json: { message: 'Universities not found' }, status: :ok
        end
      end

      def approve_university
        @university = University.find_by_id(params[:id])
        # if @university.update(status: :accepted)
        # url = URI('http://localhost:4000/api/v1/users/create_super_admin')

        url = URI("#{@university.aws_url}/api/v1/users/create_super_admin")
        params = {
          user: {
            email: @university.admin_email,
            password: 'password',
            first_name: 'Super',
            last_name: 'Admin',
            mobile_number: @university.phone
          },
          university_name: @university.name,
          university_url: @university.website
        }

        headers = { 'Content-Type' => 'application/json' }

        http = Net::HTTP.new(url.host, url.port)
        http.use_ssl = (url.scheme == "https")  # 👈 enable SSL if needed
        request = Net::HTTP::Post.new(url.path, headers)
        request.body = params.to_json

        response = http.request(request)

        response = JSON.parse(response.body)

        if response['success']
          if @university.update(status: :accepted)
            render json: { message: "Successfully approved #{@university.name}" }, status: :ok
          else
            render json: { message: @university.errors.full_message.join(', ') }, status: :ok
          end
        else
          render json: { message: response['error'] }, status: :ok
        end
      end

      def reject_university
        @university = University.find_by_id(params[:id])
        if @university.update(status: :rejected)
          render json: { message: "Successfully rejected #{@university.name}" }, status: :ok
        else
          render json: { message: @university.errors.full_message.join(', ') }, status: :ok
        end
      end

      def create
        @university = University.new(university_params)
        return render json: { message: 'Aws url is empty' }, status: :unprocessable_entity if @university.aws_url.nil?

        if @university.save
          render json: { university: @university, message: 'University has been registered.' }, status: :created
        else
          render json: { message: @university.errors.full_messages.join(', ') }, status: :unprocessable_entity
        end
      end

      private

      def fetch_universities(status)
        case status
        when 'accepted', 'rejected'
          University.send(status)
        else
          University.pending
        end
      end

      def university_params
        params.require(:university).permit(:name, :abbreviation, :founded_at, :website, :country, :state, :city,
                                           :email, :phone, :admin_email, :description, :domain, :aws_url)
      end
    end
  end
end
