module TweetsHelper
     def tag_options
    ["スキルアップ", "戦術", "フィジカル", "メンタル", "チームワーク", "練習", "試合"]
  end

  def tweet_tags(tweet)
    if tweet.respond_to?(:tag_list) && tweet.tag_list.present?
      tweet.tag_list
    elsif tweet.respond_to?(:tags)
      tweet.tags.map { |tag| tag.respond_to?(:name) ? tag.name : tag.to_s }
    else
      []
    end
  end

  def tweet_status(tweet)
    if tweet.respond_to?(:status) && tweet.status.present?
      tweet.status
    elsif tweet.deadline.present? && tweet.deadline < Date.today
      "完了"
    else
      "取り組み中"
    end
  end

  def status_class(status)
    case status
    when "完了", "達成"
      "status-done"
    when "未着手"
      "status-not-started"
    else
      "status-working"
    end
  end
end

module TweetsHelper
  def tag_options
    ["スキルアップ", "戦術", "フィジカル", "メンタル", "チームワーク", "練習", "試合"]
  end

  def tweet_tags(tweet)
    if tweet.respond_to?(:tag_list) && tweet.tag_list.present?
      tweet.tag_list
    elsif tweet.respond_to?(:tags)
      tweet.tags.map { |tag| tag.respond_to?(:name) ? tag.name : tag.to_s }
    else
      []
    end
  end

  def tweet_status(tweet)
    if tweet.respond_to?(:status) && tweet.status.present?
      tweet.status
    elsif tweet.deadline.present? && tweet.deadline < Date.today
      "完了"
    else
      "取り組み中"
    end
  end

  def status_class(status)
    case status
    when "完了", "達成"
      "status-done"
    when "未着手"
      "status-not-started"
    else
      "status-working"
    end
  end

  # タグごとのアイコン
  def tag_icon(tag_name)
    case tag_name
    when "スキルアップ"
      "↗"
    when "戦術"
      "▦"
    when "フィジカル"
      "🏋"
    when "メンタル"
      "♡"
    when "チームワーク"
      "👥"
    when "練習"
      "●"
    when "試合"
      "🏆"
    else
      "●"
    end
  end

  # タグごとの色クラス
  def tag_color_class(tag_name)
    case tag_name
    when "スキルアップ"
      "tag-blue"
    when "戦術"
      "tag-green"
    when "フィジカル"
      "tag-purple"
    when "メンタル"
      "tag-pink"
    when "チームワーク"
      "tag-orange"
    when "練習"
      "tag-cyan"
    when "試合"
      "tag-sky"
    else
      "tag-gray"
    end
  end
end