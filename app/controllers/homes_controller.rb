class HomesController < ApplicationController
 def top
    redirect_to mypage_tweets_path if user_signed_in?
  end    
end
