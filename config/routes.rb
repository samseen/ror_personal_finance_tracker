Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post 'auth/login', to: 'authentication#login'
      post 'auth/register', to: 'authentication#register'
      get 'auth/me', to: 'authentication#me'
      
      resources :categories, only: [:index, :create, :update, :destroy]
      resources :transactions, only: [:index, :create, :update, :destroy, :show]
      get 'dashboard/stats', to: 'dashboard#stats'
    end
  end
end


