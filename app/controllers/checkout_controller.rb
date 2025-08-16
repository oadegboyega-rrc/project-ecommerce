class CheckoutController < ApplicationController
  before_action :initialize_cart

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.total = 0
    @order.status = 'pending'
    @order.user = current_user if defined?(current_user) && current_user

    @cart_items = @cart.map do |product_id, quantity|
      product = Product.find_by(id: product_id)
      { product: product, quantity: quantity } if product
    end.compact

    if @cart_items.empty?
      redirect_to cart_show_path, alert: 'Your cart is empty.' and return
    end

    subtotal = 0
    @cart_items.each do |item|
      subtotal += item[:product].price * item[:quantity]
    end

    # Tax rates by province (Canada example)
    tax_rates = {
      'ON' => { hst: 0.13 },
      'QC' => { gst: 0.05, qst: 0.09975 },
      'BC' => { gst: 0.05, pst: 0.07 },
      'AB' => { gst: 0.05 },
      'MB' => { gst: 0.05, rst: 0.07 },
      'NB' => { hst: 0.15 },
      'NL' => { hst: 0.15 },
      'NS' => { hst: 0.15 },
      'PE' => { hst: 0.15 },
      'SK' => { gst: 0.05, pst: 0.06 },
      'NT' => { gst: 0.05 },
      'NU' => { gst: 0.05 },
      'YT' => { gst: 0.05 }
    }
    prov = @order.province&.upcase
    rates = tax_rates[prov] || { gst: 0.05 }
    gst = (rates[:gst] || 0) * subtotal
    hst = (rates[:hst] || 0) * subtotal
    pst = (rates[:pst] || 0) * subtotal
    qst = (rates[:qst] || 0) * subtotal
    rst = (rates[:rst] || 0) * subtotal
    tax = gst + hst + pst + qst + rst
    @order.total = subtotal + tax
    @order.save

    @cart_items.each do |item|
      @order.order_items.create!(product: item[:product], quantity: item[:quantity], price: item[:product].price)
    end

    # Stripe payment processing
    if params[:stripe_token].present?
      begin
        charge = Stripe::Charge.create(
          amount: (@order.total * 100).to_i, # amount in cents
          currency: 'usd',
          source: params[:stripe_token],
          description: "Order ##{@order.id}"
        )
        @order.update(status: 'paid')
      rescue Stripe::CardError => e
        @order.update(status: 'payment_failed')
        flash[:alert] = "Payment failed: #{e.message}"
        render :new and return
      end
    end

    session[:cart] = {}
    redirect_to checkout_success_path(order_id: @order.id)
    # # else
    #   render :new
    # # end
  end

  def success
    @order = Order.find_by(id: params[:order_id])
  end

  private

  def order_params
    params.require(:order).permit(:address, :city, :province, :postal_code)
  end

  def initialize_cart
    session[:cart] ||= {}
    @cart = session[:cart]
  end
end
