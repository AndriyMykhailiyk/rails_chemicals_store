class FavoritesController < ApplicationController
  before_action :initialize_favorites

  def index
    @products = Product.where(id: session[:favorites])
  end

  def toggle
    product_id = params[:product_id].to_i

    if session[:favorites].include?(product_id)
      session[:favorites].delete(product_id)
      status = "removed"
    else
      session[:favorites] << product_id
      status = "added"
    end

    render json: { success: true, status: status, count: session[:favorites].size }
  end

  private

  def initialize_favorites
    session[:favorites] ||= []
  end
end
