# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Book.create!(title: "Slow Productivity", publication_date: Date.new(2024,12,5))
Book.create!(title: "Isadora Moon", publication_date: Date.new(2010, 12, 22))
Book.create!(title: "Principito", publication_date: Date.new(1950, 4, 4))
