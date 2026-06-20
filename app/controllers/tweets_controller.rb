class TweetsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tweet, only: [:show, :edit, :update, :destroy]

  def index
    @mode = params[:mode].presence || "goals"
    @goal_tags = Tag.where(state: "goal")
    @status_tags = Tag.where(state: "status")

    # 目標一覧は「自分の投稿だけ」
    @tweets = current_user.tweets

    case @mode
    when "past"
      @tweets = @tweets.where("deadline < ?", Date.today)
    when "reflections"
      @tweets = @tweets.where.not(action: [nil, ""])
    end

    @tweets = search_tweets(@tweets)
    @tweets = filter_by_tags(@tweets)
    @tweets = @tweets.order(created_at: :desc)
  end

 def mypage
  @user = current_user

  # 自分の目標
  @tweets = current_user.tweets.order(created_at: :desc).limit(5)

  # 既存の「最近の振り返り」用
  # あとで消すけど、今のエラー回避のために一旦残す
  @reflections = current_user.tweets
                             .where.not(action: [nil, ""])
                             .order(updated_at: :desc)
                             .limit(5)

  # 今週の範囲
  @week_start = Date.current.beginning_of_week
  @week_end = Date.current.end_of_week

  @weekly_tweets = current_user.tweets.where(
    created_at: @week_start.beginning_of_day..@week_end.end_of_day
  )

  # 今週の進捗
  @in_progress_count = current_user.tweets.where("deadline >= ?", Date.current).count

  @completed_count = @weekly_tweets.where.not(action: [nil, ""]).count

  @today_task_count = current_user.tweets.where(deadline: Date.current).count

  @weekly_total_count = @weekly_tweets.count

  @weekly_progress_rate =
    if @weekly_total_count > 0
      ((@completed_count.to_f / @weekly_total_count) * 100).round
    else
      0
    end
end

  def share
    @goal_tags = Tag.where(state: "goal")
    @status_tags = Tag.where(state: "status")

    # 目標共有は「自分 + 他のユーザー」の投稿を表示
    @tweets = Tweet.includes(:user).all

    @tweets = search_tweets(@tweets)
    @tweets = filter_by_tags(@tweets)
    @tweets = @tweets.order(created_at: :desc)
  end

  def calendar
    @tweets = current_user.tweets.order(deadline: :asc)
  end

  def new
    @tweet = Tweet.new
    @goal_tags = Tag.where(state: "goal")
    @status_tags = Tag.where(state: "status")
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)

    if @tweet.save
      redirect_to tweets_path, notice: "目標を投稿しました"
    else
      @goal_tags = Tag.where(state: "goal")
      @status_tags = Tag.where(state: "status")
      render :new, status: :unprocessable_entity
    end
  end

  def show
   @comments = @tweet.comments
   @comment = Comment.new
   @goal_tags = @tweet.tags.where(state: "goal")
   @status_tags = @tweet.tags.where(state: "status")
  end

  def edit
    @goal_tags = Tag.where(state: "goal")
    @status_tags = Tag.where(state: "status")
  end

  def update
    if @tweet.update(tweet_params)
      redirect_to tweet_path(@tweet), notice: "目標を更新しました"
    else
      @goal_tags = Tag.where(state: "goal")
      @status_tags = Tag.where(state: "status")
      render :edit, status: :unprocessable_entity
    end
  end
  def update_profile
   current_user.update(user_params)
   redirect_to mypage_tweets_path
 
  end

def profile
end

 def user_params
  params.require(:user).permit(:position, :status, :email)
 end
  

  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: "目標を削除しました"
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:goal, :action, :deadline, tag_ids: [])
  end

  def search_tweets(tweets)
    return tweets if params[:q].blank?

    keyword = "%#{params[:q]}%"
    tweets.where("goal LIKE ? OR action LIKE ?", keyword, keyword)
  end

  def filter_by_tags(tweets)
    return tweets if params[:tag_ids].blank?

    selected_tag_names = params[:tag_ids].select { |name, value| value == "1" }.keys
    return tweets if selected_tag_names.blank?

    tag_ids = Tag.where(name: selected_tag_names).pluck(:id)
    tweets.joins(:tags).where(tags: { id: tag_ids }).distinct
  end
end