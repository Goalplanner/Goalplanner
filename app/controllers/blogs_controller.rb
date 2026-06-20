class BlogsController < ApplicationController
  before_action :authenticate_user!, only: [:index]
  def index
  # 左側カレンダー用：期限がある自分の目標だけ
  @tweets = current_user.tweets
                        .includes(:tags)
                        .where.not(deadline: nil)
                        .order(deadline: :asc)

  # 右側一覧用：これまで作った自分の目標
  @goal_history = current_user.tweets
                              .includes(:tags)
                              .order(created_at: :desc)
end

  def new
    @blog = Blog.new
  end

  def show
    @blog = Blog.find(params[:id])
  end

  def create
    Blog.create(blog_parameter)
    redirect_to blogs_path
  end

  def destroy
    @blog = Blog.find(params[:id])
    @blog.destroy
    redirect_to blogs_path, notice:"削除しました"
  end

  def edit
    @blog = Blog.find(params[:id])
  end

  def update
    @blog = Blog.find(params[:id])
    if @blog.update(blog_parameter)
      redirect_to blogs_path, notice: "編集しました"
    else
      render 'edit'
    end
  end

  private

  def blog_parameter
    params.require(:blog).permit(:title, :content, :start_time)
  end
end
