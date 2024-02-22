module Api
  module V1
    class UniversitiesController < ApiController

      def index
        @universities = University.all
      end

      def create
        @university = University.new(university_params)

        if @university.save
          render json: { university: @university, message: "University has been registered." }, status: :created
        else
          render json: { message: @university.errors.full_messages.join(', ') }, status: :unprocessable_entity
        end
      end

      private

      def university_params
        params.require(:university).permit(:name, :abbreviation, :founded_at, :website, :country, :state, :city, :email, :phone, :admin_email, :description)
      end
    end
  end
end