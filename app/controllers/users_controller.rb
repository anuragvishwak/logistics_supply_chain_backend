class UsersController < ApplicationController
  # before_action :authorize_request, except: [ :create ]

  def index
    users = User.where(organization_id: current_user.organization_id)
    render json: users
  end

  def create
    user = User.new(user_params)

    if user.save
      render json: {
        message: "User created",
        user: {
          id: user.id,
          name: user.name,
          role: user.role,
          email: user.email
        }
      }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
  user = User.find(params[:id])

  if user.update(system_status: params[:system_status])
    render json: { message: "Status updated successfully!", user: user }, status: :ok
  else
    render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
  end
end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :role, :organization_id)
  end
end
