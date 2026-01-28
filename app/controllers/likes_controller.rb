class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])
    @like = @post.likes.new(user: current_user)
    @like.save
    redirect_to root_path
  end

  def destroy
    @post = Post.find(params[:post_id])
    @like = @post.likes.find(params[:id])
    @like.destroy if @like.user == current_user
    redirect_to root_path
  end
end
 