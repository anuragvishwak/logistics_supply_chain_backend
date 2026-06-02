class OrdersController < ApplicationController
  def index
    orders = Order.where(organization_id: current_user.organization_id)
    render json: orders
  end

  def create
    return render json: { error: "User not found" }, status: :unauthorized unless current_user
    order = Order.new(order_params)
    order.organization_id = current_user.organization_id

    if order.save
      render json: { message: "Order created successfully", order: order }, status: :created
    else
      render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def order_params
    params.require(:order).permit(
      :client_name,
      :order_date,
      :priority,
      :product_category,
      :quantity,
      :total_weight,
      :item_description,
      :pickup_address,
      :delivery_address,
      :pickup_city,
      :pickup_state,
      :pickup_country,
      :pickup_pincode,
      :delivery_city,
      :delivery_state,
      :delivery_country,
      :delivery_pincode,
      :distance,
      :service_type,
      :order_value,
      :payment_term
    )
  end
end
