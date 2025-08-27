class TopicsController < ApplicationController
  def home
    theme = Theme.random_one
    if theme
      redirect_to topic_posts_path(theme)
    else
      redirect_to rails_health_check_path
    end
  end
  
  def shuffle
    id = Theme.ids.sample
    id ? redirect_to(topic_posts_path(id)) : redirect_to(root_path)
  end
end
