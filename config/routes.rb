Rails.application.routes.draw do
  resources :tratamientos
  resources :proveedores
  resources :citas
  resources :medicos
  resources :pacientes
  get "usuario_empresas/new"
  get "usuario_empresas/create"
  
resources :usuario_empresas, only: [:new, :create]

  get "reportes/rep1"
  get "/menu/menu", to: 'menu#menu'
  get "menu2", to: 'menu#menu2'
  get '/empresas/index1', to: 'empresas#index1'

  resource :password, only: [:edit, :update]
  #get "passwords/edit"
  #get "passwords/update"
  #get "sessions/new"
  #get "sessions/create"
  #get "sessions/destroy"
  resources :usuarios
  resources :empresas 
  

  get "/facturas/indexy", to: "facturas#indexy"
  get "/facturas/pendientesy", to: "facturas#pendientesy"
  

  resources :facturas do
    collection do
      get 'pendientes'
    end
    resources :pagos, only: [:new, :create]
   end

  resources :pagos

  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  #post '/menu/opcion', to: 'menu#opcion'
  get '/menu/opcion', to: 'menu#opcion'
  

  

  root 'sessions#new'
  # resources :companies, only: [:index]
end
