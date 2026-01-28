class FriendshipsController < ApplicationController
  def create
    current_user.sent_requests.create(friend_id: params[:friend_id], status: :pending)
    redirect_back fallback_location: posts_path
  end

  def update
    Friendship.find(params[:id]).update(status: params[:status])
    redirect_back fallback_location: posts_path
  end

  def destroy
    Friendship.find(params[:id]).destroy
    redirect_back fallback_location: posts_path
  end
end
 