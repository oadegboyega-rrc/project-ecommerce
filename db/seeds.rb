# Seed About and Contact pages
Page.find_or_create_by!(slug: 'about') do |page|
	page.title = 'About'
	page.content = 'Welcome to DavidHub! We are dedicated to providing the best products and customer experience. Our mission is to connect you with quality items and outstanding service.'
end
Page.find_or_create_by!(slug: 'contact') do |page|
	page.title = 'Contact'
	page.content = "Have questions or need support? Reach out to us!\n\nEmail: support@davidhub.com\nPhone: 1-800-123-4567\nAddress: 123 Main Street, City, Country"
end
# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create admin user for development
unless AdminUser.exists?(email: 'admin@example.com')
	AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password')
end

# Seed categories
categories = [
	{ name: 'Electronics', description: 'Gadgets and devices.' },
	{ name: 'Books', description: 'Fiction and non-fiction books.' },
	{ name: 'Clothing', description: 'Men and women clothing.' },
	{ name: 'Home', description: 'Home appliances and decor.' }
]

categories.each do |cat|
	Category.find_or_create_by!(name: cat[:name]) do |c|
		c.description = cat[:description]
	end
end


require 'faker'
require 'open-uri'

# Seed 100 products, attach images to the first 20 only
image_path = Rails.root.join('app/assets/images/placeholder.png')
100.times do |i|
	category = Category.order('RANDOM()').first
	product = Product.create!(
		name: Faker::Commerce.product_name,
		description: Faker::Lorem.paragraph(sentence_count: 2),
		price: Faker::Commerce.price(range: 10.0..500.0),
		category: category
	)
	# Attach a local placeholder image to the first 20 products
	if i < 20 && File.exist?(image_path)
		product.image.attach(
			io: File.open(image_path),
			filename: "product_#{i+1}.png",
			content_type: 'image/png'
		)
	end
end