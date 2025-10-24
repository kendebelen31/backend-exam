class PostsController < ApplicationController
  before_action :set_post, only: [:show, :update, :destroy]

  # GET /posts
  def index
    posts = Post.all
      render json: { message: 'Resource fetched all successfully!', data: posts}, status: :ok
  end

  # GET /posts/:id
  def show
    render json: { message: 'Resource fetched successfully!', data: @post}, status: :ok
  end

  # POST /posts
  def create
    post = Post.new(post_params)
    if post.save 
        render json: { message: 'Resource created successfully!', data: post}, status: :ok
    else
      render json: post.errors, status: :unprocessable_entity
    end
  end

  # PATCH /posts/:id
  # PUT /posts/:id
  def update
  Rails.logger.info "Raw JSON body: #{request.raw_post}"
  if @post.update_attributes(post_params)
        render json: { message: 'Resource updated successfully!', data: post }, status: :ok
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    @post.destroy
    render json: { message: 'Resource deleted successfully!', }, status: :ok
  end

  # DELETE /posts (delete all posts)
  def destroy_all
    Post.destroy_all
    head :no_content
    render json: { message: 'Resource deleted successfully!', }, status: :ok
  end

  private

  def set_post
    @post = Post.find(params[:id])
  rescue Mongoid::Errors::DocumentNotFound
    render json: { error: "Post not found" }, status: :not_found
  end

  def post_params
    params.permit(:title, :content, :author)
  end

end
