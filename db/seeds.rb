# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

if User.where(is_admin: true).empty?
  user = User.create!(email: 'jigna@softcodingsolutions.com', password: 'password', is_admin: true)
  user.add_role(:admin)
end

if Doorkeeper::Application.count == 0
  Doorkeeper::Application.create(name: 'Doorkeeper Client', redirect_uri: '', scopes: '', confidential: false)
end
