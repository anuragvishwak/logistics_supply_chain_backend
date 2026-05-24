class ShipmentsController < ApplicationController
  def index
    shipments = Shipment.where(organization_id: current_user.organization_id)
    render json: shipments
  end

  def create
    shipment = Shipment.new(shipment_params)
    shipment.organization_id = current_user.organization_id

    if shipment.save
      render json: { message: "shipment created successfully", shipment: shipment }, status: :created

    else
      render json: { errors: shipment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def shipment_params
    params.require(:shipment).permit(
      :total_loaded_weight,
      :shipment_type,
      :order_id,
      :organization_id,
      :fleet_id,
      checkpoints: [ :checkpoint_name ]
    )
  end
end
