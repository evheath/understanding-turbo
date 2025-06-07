class CommentsController < ApplicationController
  before_action :set_post

  def create
    @comment = @post.comments.build(comment_params)
    @comment.user = Current.user

    if @comment.save
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("comments", partial: "comments/comments", locals: { post: @post }) }
        format.html { redirect_to @post, notice: "Comment was successfully added." }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("comments", partial: "comments/comments", locals: { post: @post }) }
        format.html { redirect_to @post, alert: "Error adding comment." }
      end
    end
  end

  def destroy
    @comment = @post.comments.find(params[:id])

    if @comment.user == Current.user
      @comment.destroy
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("comments", partial: "comments/comments", locals: { post: @post }) }
        format.html { redirect_to @post, notice: "Comment was deleted." }
      end
    else
      respond_to do |format|
        format.turbo_stream { head :forbidden }
        format.html { redirect_to @post, alert: "Not authorized to delete this comment." }
      end
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def comment_params
    params.require(:comment).permit(:message)
  end
end
