Rails.application.routes.draw do
  root "messages#index"
  
  resources :messages, only: [:index, :show] do
    member do
      patch :toggle_read
    end
  end
end






