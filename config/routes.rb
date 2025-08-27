# config/routes.rb
Rails.application.routes.draw do
  # get "posts/index"
  # get "posts/create"
  # トップは毎回ランダム表示（homeで@themeを決め、postsテンプレートを表示）
  root "topics#home"

  resources :topics, only: [] do
    resources :posts, only: [:index, :create]
    collection do
      post :shuffle
    end
  end
  resources :posts, only: [:create]

  get "up" => "rails/health#show", as: :rails_health_check
end
