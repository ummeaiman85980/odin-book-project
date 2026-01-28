class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.new(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to root_path, notice: "Comment added!"
    else
      redirect_to root_path, alert: "Failed to add comment."
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    if @comment.user == current_user
      @comment.destroy
      redirect_to root_path, notice: "Comment deleted."
    else
      redirect_to root_path, alert: "Not authorized."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
 