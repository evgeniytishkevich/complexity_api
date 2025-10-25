# frozen_string_literal: true

Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  namespace :api do
    namespace :v1 do
      post '/complexity-score', to: 'complexity_scores#create'
      get '/complexity-score/:id', to: 'complexity_scores#show'
    end
  end
end
