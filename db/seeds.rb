User.create!(
  login: "admin",
  password: "admin123",
  role: 1
)

User.create!(
  login: "user",
  password: "user123",
  role: 0
)
require "json"

file_path = Rails.root.join("db", "products.json")
products = JSON.parse(File.read(file_path))

products.each do |p|
  Product.create!(
    name: p["name"],
    price: p["price"],
    image_url: p["image_url"],
    description: p["description"]
  )
end

puts "Products imported successfully!"
