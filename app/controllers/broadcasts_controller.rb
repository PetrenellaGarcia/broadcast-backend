class BroadcastsController < ApplicationController
  before_action :set_user

  def index
    render json: @user.broadcasts
  end

  def create
    broadcast = @user.broadcasts.new(broadcast_params)
    if broadcast.save
      render json: broadcast, status: :created
    else
      render json: { errors: broadcast.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.first # for now, just use first user
  end

  def broadcast_params
    params.require(:broadcast).permit(:message)
  end
end
