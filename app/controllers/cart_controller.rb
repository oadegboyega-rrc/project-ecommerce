class CartController < ApplicationController
  before_action :initialize_cart

  def show
    @cart_items = @cart.map do |product_id, quantity|
      product = Product.find_by(id: product_id)
      { product: product, quantity: quantity } if product
    end.compact
  end

  def add_item
    product_id = params[:product_id].to_s
    @cart[product_id] ||= 0
    @cart[product_id] += 1
    session[:cart] = @cart
    redirect_to cart_show_path, notice: 'Product added to cart.'
  end

  def remove_item
    product_id = params[:product_id].to_s
    @cart.delete(product_id)
    session[:cart] = @cart
    redirect_to cart_show_path, notice: 'Product removed from cart.'
  end

  def update_item
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i
    if quantity > 0
      @cart[product_id] = quantity
    else
      @cart.delete(product_id)
    end
    session[:cart] = @cart
    redirect_to cart_show_path, notice: 'Cart updated.'
  end

  private

  def initialize_cart
    session[:cart] ||= {}
    @cart = session[:cart]
  end
end
