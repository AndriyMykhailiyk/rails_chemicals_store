class CartsController < ApplicationController
  # Сторінка кошика
  def show
    session[:cart] ||= []
    cart_products = Product.where(id: session[:cart])

    respond_to do |format|
      format.html # стандартне show
      format.json { render json: cart_products.as_json(only: [:id, :name, :price, :image_url]) }
    end
  end

  # Додавання товару у кошик
  def add
    session[:cart] ||= []
    product_id = params[:product_id].to_i
    session[:cart] << product_id unless session[:cart].include?(product_id)

    products = session[:cart].any? ? Product.where(id: session[:cart]) : []
    render json: {
      success: true,
      cart_count: session[:cart].size,
      products: products.as_json(only: [:id, :name, :price, :image_url])
    }
  end

  # Видалення товару з кошика
  def remove
    session[:cart] ||= []
    session[:cart].delete(params[:product_id].to_i)

    cart_products = Product.where(id: session[:cart])
    render json: cart_products.as_json(only: [:id, :name, :price, :image_url])
  end

  def increase
    session[:cart_items] ||= {}
    product_id = params[:product_id].to_i
    
    # Ініціалізуємо кількість, якщо товару ще немає
    session[:cart_items][product_id] ||= 0
    session[:cart_items][product_id] += 1

    render json: { 
      success: true, 
      quantity: session[:cart_items][product_id],
      cart_items: session[:cart_items]
    }
  end

  def decrease
    session[:cart_items] ||= {}
    product_id = params[:product_id].to_i
    
    if session[:cart_items][product_id] && session[:cart_items][product_id] > 1
      session[:cart_items][product_id] -= 1
    end

    render json: { 
      success: true, 
      quantity: session[:cart_items][product_id] || 0,
      cart_items: session[:cart_items]
    }
  end
end