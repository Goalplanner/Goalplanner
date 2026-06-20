Rails.application.routes.draw do
  devise_for :users

  root "tweets#mypage"
  resources :blogs 
  resources :tweets do
    collection do
      get :mypage
      get :share
      get :calendar
      get :profile
      patch :update_profile
    end

    resources :comments, only: [:create]
  end
end
