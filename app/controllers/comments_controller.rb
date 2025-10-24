class CommentsController < ApplicationController
  # GET /comments
  def index
    comments = Comment.all
    render json: comments
  end

  # POST /posts/:post_id/comments
  def create
    post = Post.find(params[:post_id])
    comment = post.comments.build(comment_params)

    if comment.save
      render json: comment, status: :created
    else
      render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:author, :content)
  end
end
