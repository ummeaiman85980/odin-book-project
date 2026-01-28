class PostsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :destroy]

  def index
    @posts = Post.includes(:user, :comments, :likes).order(created_at: :desc)
    @post = Post.new
  end

  def create
    @post = current_user.posts.new(post_params)
    if @post.save
      redirect_to root_path, notice: "Post created!"
    else
      redirect_to root_path, alert: "Failed to create post."
    end
  end

  def destroy
    @post = Post.find(params[:id])
    if @post.user == current_user
      @post.destroy
      redirect_to root_path, notice: "Post deleted."
    else
      redirect_to root_path, alert: "Not authorized."
    end
  end

  private

  def post_params
    params.require(:post).permit(:content)
  end
end
 