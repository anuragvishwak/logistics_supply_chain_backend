class OrganizationsController < ApplicationController
  def index
    organizations = Organization.all
    render json: organizations
  end

  def create
    organization = Organization.new(organization_params)

    if organization.save
      admin_user = organization.users.create(
        name: params[:admin_name],
        email: params[:admin_email],
        password: params[:admin_password],
        role: "admin",
        system_status: "approved"
      )

      render json: {
        organization: organization,
        admin: admin_user
      }, status: :created
    else
      render json: { errors: organization.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def organization_params
    params.require(:organization).permit(:entity_name, :tax_identification, :location)
  end
end
