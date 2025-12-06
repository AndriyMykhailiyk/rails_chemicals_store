class ProductsController < ApplicationController
  before_action :require_login
  before_action :require_admin, only: [:edit, :update]

  def index
    @products = Product.all

    # 🔍 Фільтрація по бренду (НЕ ламає існуюче)
    @products = @products.where(brand: params[:brand]) if params[:brand].present?

    # 🔽 Існуюче сортування
    @products = @products.order(price: :asc) if params[:sort] == "price_asc"
    @products = @products.order(price: :desc) if params[:sort] == "price_desc"

    # 🔽 Додаю нові види сортування
    @products = @products.order(name: :asc) if params[:sort] == "name_asc"
    @products = @products.order(name: :desc) if params[:sort] == "name_desc"
    @products = @products.order(created_at: :desc) if params[:sort] == "newest"
    @products = @products.order(created_at: :asc) if params[:sort] == "oldest"
  end

  def edit
    @product = Product.find(params[:id])
  end

  def update
    @product = Product.find(params[:id])
    @product.update(product_params)
    redirect_to products_path
  end

  private

  def require_login
    redirect_to login_path unless current_user
  end

  def require_admin
    redirect_to products_path unless current_user.admin?
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def product_params
    params.require(:product).permit(:name, :price, :image_url, :description, :brand)
  end


  
end
