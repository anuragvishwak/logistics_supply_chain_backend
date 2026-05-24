class FleetsController < ApplicationController
  def index
    fleets = Fleet.where(organization_id: current_user.organization_id)
    render json: fleets
  end
  def create
    return render json: { error: "User not found" }, status: :unauthorized unless current_user
    fleet =  Fleet.new(fleet_params)
    fleet.organization_id = current_user.organization_id

    if fleet.save
      render json: { message: "Fleet Created successfully", fleet: fleet }, status: :created
    else
      render json: { errors: fleet.errors.full_messages }, Status: :unprocessable_entity
    end
  end

  def update
    fleet = Fleet.find(params[:id])
    if fleet = fleet.update(update_fleet_params)
      render json: { message: "Driver Assigned", fleet: fleet }, status: :ok
    else
      render json: { errors: fleet.errors.full_messages }, Status: :unprocessable_entity
    end
end

  private
  def fleet_params
    params.require(:fleet).permit(:license_plate_number,
    :operational_role,
    :pollution_under_control,
    :insurance_expiry_date,
    :vehicle_model,
    :vehicle_type,
    :warehouse_hub,
    :weight_capacity)
  end

  def update_fleet_params
    params.permit(:assigned_driver)
  end
end
