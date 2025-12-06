module ProductsHelper
  def formatted_description(product)
    "#{product['brand']} #{product['type']} (#{product['weight']}, #{product['country']})"
  end
end
