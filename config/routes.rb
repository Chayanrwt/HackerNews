
Rails.application.routes.draw do
  root 'links#index'
  resources :links, except: :index do
     
    resources :comments, only: [:create, :edit, :update, :destroy, :show]
     collection do 
       get :showcase
       get :newest
     end
     post 'generate_summary', on: :member
     get 'show_summary', on: :member
 
   end

   delete '/links/:link_id/comments/:id', to: "comments#destroy", as: 'delete_comment'


   delete '/links/:id', to: 'links#destroy', as: 'delete_link'

   get '/comments' => 'comments#index'
 
   
   get '/links/:id/upvote', to: 'links#upvote', as: 'upvote_link'
   get '/links/:id/downvote', to: 'links#downvote', as: 'downvote_link'
   
   
   
   resources :users, only: [:new, :create]
   resources :sessions, only: [:new, :create]
 
   get "/logout", to: "sessions#destroy"
   
   get "up" => "rails/health#show", as: :rails_health_check
 
 end
 
