Rails.application.routes.draw do
  resources :posts

  # Optional: delete all posts
  delete '/posts', to: 'posts#destroy_all'
end
