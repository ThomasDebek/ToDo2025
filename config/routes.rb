Rails.application.routes.draw do
  get "todos/index"
  get "todos/show"
  get "todos/new"
  get "todos/edit"
  root "todos#index"
  resources :todos do
    post :toggle, on: :member
  end
end
