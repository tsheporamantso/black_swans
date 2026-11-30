Rails.application.routes.draw do
  devise_for :students, skip: [:registrations]
  devise_for :admin_users, controllers: {
    sessions: "admin_users/sessions",
    registrations: "admin_users/registrations",
    passwords: "admin_users/passwords"
  }
  resources :projects
  resources :courses
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root "welcome#index"
    
  resources :students do
    member do
      get :personal_details
    end

    collection do
      get :active_students
    end
  end
  
  namespace :admin do
    resources :students
    resources :courses
  end

  # resources :students, only: [:index, :show, :edit, :new, :create, :update, :destroy]

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
