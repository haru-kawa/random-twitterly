class PostsController < ApplicationController
  before_action :set_theme

  def index
    @posts = @theme.posts.order(created_at: :desc)
    @post = Post.new
  end

  def create
    @post = @theme.posts.build(post_params)
    if @post.save
      flash[:success] = "登録しました"
      redirect_to topic_posts_path(@theme)

    else
      @posts = @theme.posts.order(created_at: :desc)
      flash[:danger] = "登録に失敗しました"
      render :index, status: :unprocessable_entity
    end
  end

  private

  def set_theme
    @theme = Theme.find(params[:topic_id])
  end

  def post_params
    params.require(:post).permit(:content)
  end
end