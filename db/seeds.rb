# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require "faker"

# Clear existing data (be careful in production!)
Review.delete_all
Order.delete_all
Book.delete_all
Author.delete_all
Supplier.delete_all
Customer.delete_all

# --- Suppliers ---
suppliers = 20.times.map do
  Supplier.create!(
    name: Faker::Book.publisher
  )
end

# --- Authors ---
authors = 20.times.map do
  Author.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    title:      Faker::Job.title
  )
end

# --- Customers ---
customers = 20.times.map do
  Customer.create!(
    first_name:   Faker::Name.first_name,
    last_name:    Faker::Name.last_name,
    title:        Faker::Job.title,
    email:        Faker::Internet.unique.email,
    visits:       rand(1..100),
    order_count:  rand(0..50),
    lock_version: 0
  )
end

# --- Books ---
books = 20.times.map do
  Book.create!(
    title:          Faker::Book.title,
    year_published: rand(1900..2025),
    isbn:           Faker::Number.number(digits: 13).to_s,
    price:          rand(100..1000),
    out_of_print:   [true, false].sample,
    views:          rand(0..1000),
    author:         authors.sample,
    supplier:       suppliers.sample
  )
end

# --- Orders ---
orders = 20.times.map do
  Order.create!(
    date_submitted: Faker::Time.backward(days: 100, period: :evening),
    status:         Order.statuses.keys.sample, # enum
    subtotal:       rand(100..500),
    shipping:       rand(10..50),
    tax:            rand(5..30),
    total:          rand(200..600),
    customer:       customers.sample
  )
end

# --- HABTM Orders <-> Books ---
orders.each do |order|
  order.books << books.sample(rand(1..5)) # each order has 1-5 random books
end

# --- Reviews ---
20.times do
  Review.create!(
    title:    Faker::Lorem.sentence,
    body:     Faker::Lorem.paragraph,
    rating:   rand(1..5),
    state:    Review.states.keys.sample, # enum
    book:     books.sample,
    customer: customers.sample
  )
end

puts "✅ Seed data created successfully!"
