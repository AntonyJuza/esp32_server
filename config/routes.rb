Rails.application.routes.draw do
  root "monitor#index"
  get "monitor/index"
  # other routes
  #get "test/index"
  #root "dashboard#index"  # 👈 MUST BE AT THE TOP
  #root "monitor#index"	
  #get "dashboard/index"   # (optional, for direct access)
 
  resources :sensor_data, only: [:create, :index]

  # You can leave action_mailbox & active_storage routes as-is.
end
