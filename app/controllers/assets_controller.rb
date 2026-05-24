class AssetsController < ApplicationController
  def index
    assets = Asset.where(organization_id: current_user.organization_id)
    render json: assets
  end
  def create
    asset = Asset.new(asset_params)
    asset.organization_id = current_user.organization_id

    if asset.save
      render json: { message: "Asset created successfully", asset: asset }, status: :created
    else
      render json: { errors: asset.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def asset_params
    params.require(:asset).permit(
      :category,
      :sub_category,
      :asset_name,
      :asset_code
    )
  end
end
