# app/controllers/friendships_controller.rb
class FriendshipsController < ApplicationController
  before_action :authenticate_user!

  def create
    friend = User.find(params[:friend_id])
    if current_user.can_send_request_to?(friend)
      current_user.sent_requests.create(friend: friend, status: :pending)
      redirect_to users_path, notice: "Friend request sent to #{friend.email}"
    else
      redirect_to users_path, alert: "Cannot send request"
    end
  end

  def update
    friendship = Friendship.find(params[:id])
    if friendship.friend == current_user
      friendship.accepted!
      redirect_to users_path, notice: "Friend request accepted"
    else
      redirect_to users_path, alert: "Not authorized"
    end
  end

  def destroy
    friendship = Friendship.find(params[:id])
    if friendship.user == current_user || friendship.friend == current_user
      friendship.destroy
      redirect_to users_path, notice: "Friend request removed"
    else
      redirect_to users_path, alert: "Not authorized"
    end
  end
end
 