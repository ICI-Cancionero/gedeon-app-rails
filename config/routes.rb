Rails.application.routes.draw do
  mount Ckeditor::Engine => '/ckeditor'
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  # Start the session on the tenant host so the CSRF cookie stays on that host.
  if Rails.env.development? && ENV['LOCAL_ADMIN_SUBDOMAIN'].present?
    constraints(->(request) { %w[localhost 127.0.0.1].include?(request.host) }) do
      get 'admin/login', to: redirect(status: 302) { |_params, request|
        "http://#{ENV.fetch('LOCAL_ADMIN_SUBDOMAIN')}.localhost:#{request.port}/admin/login"
      }
    end
  end

  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  root to: 'home#show'
  get :app, to: 'home#app'
  get 'songs/:id/chords_modal', to: 'songs#chords_modal', as: :song_chords_modal
  get 'songs/:id/video_modal', to: 'songs#video_modal', as: :song_video_modal
  get 'playlists/:id', to: 'home#show_playlist', as: :show_playlist
  # PWA manifest per subdomain, scoped to /app/
  get '/app/manifest.webmanifest', to: 'manifests#show'

  api_version(module: 'api/v1', path: { value: 'api/v1' }, defaults: { format: :json }) do
    resources :songs, only: %i[show index]
    resources :playlists, only: %i[show index]
    get 'audio_songs', to: 'songs#audio_songs'
  end
end
