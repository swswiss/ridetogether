Rails.application.routes.draw do
  mount MissionControl::Jobs::Engine, at: "/jobs"
  get "profiles/show"
  get "profiles/edit"
  # get "group_settings/show"
  # get "group_chats/show"
  # get "group_membership_requests/index"
  # get "group_members/index"
  # get "group_events/index"
  # get "groups/index"
  # get "groups/new"
  # get "registrations/new"
  # get "dashboard/index"
  # get "home/index"
  resource :session
  resources :passwords, param: :token
  resource :registration, only: [:new, :create]

  resources :groups, only: [:index, :new, :create, :show] do
    resource :membership, only: [:create, :destroy]

    get "events", to: "group_events#index"
    get "events/new", to: "group_events#new", as: :new_event
    get "events/:id/all_participants",
      to: "group_events#all_participants",
      as: :all_participants
    post "events", to: "group_events#create"
    get "events/archive", to: "group_events#archive", as: :events_archive
    get  "events/:id", to: "group_events#show", as: :event
    get "events/:id/edit",
      to: "group_events#edit",
      as: :edit_event
    patch "events/:id",
      to: "group_events#update",
      as: :update_event
    delete "events/:id",
       to: "group_events#destroy",
       as: :destroy_event

    post "events/:event_id/posts",
       to: "posts#create",
       as: :event_posts
    delete "events/:event_id/posts/:id",
       to: "posts#destroy",
       as: :event_post

    post "events/:event_id/posts/:post_id/replies",
      to: "post_replies#create",
      as: :event_post_replies
    delete "events/:event_id/posts/:post_id/replies/:id",
      to: "post_replies#destroy",
      as: :event_post_reply
    get "events/:event_id/posts/:post_id/replies",
      to: "post_replies#index",
      as: :event_post_replies_ajax

    post "events/:event_id/posts/:post_id/likes",
      to: "post_likes#create",
      as: :event_post_likes

    post "events/:event_id/participation",
       to: "event_participations#create",
       as: :event_participation

    get "members", to: "group_members#index"
    patch "members/:id/promote",
        to: "group_members#promote",
        as: :promote_member
    delete "members/:id",
          to: "group_members#destroy",
          as: :remove_member

    get "chat", to: "group_chats#show"

    get "settings",
        to: "group_settings#show"
    patch "settings",
        to: "group_settings#update"
    delete "settings",
        to: "group_settings#destroy"

    get "calendars",
        to: "group_calendars#show"

    get "membership_requests",
          to: "group_membership_requests#index"
    patch "membership_requests/:id/approve",
          to: "group_membership_requests#approve",
          as: :approve_membership_request
    patch "membership_requests/:id/reject",
          to: "group_membership_requests#reject",
          as: :reject_membership_request

    get "events/:event_id/gallery",
      to: "event_galleries#index",
      as: :event_gallery

    get "events/:event_id/gallery/signature",
      to: "event_galleries#signature",
      as: :event_gallery_signature

    post "events/:event_id/gallery",
      to: "event_galleries#create",
      as: :event_gallery_photos

    delete "events/:event_id/gallery/:id",
      to: "event_galleries#destroy",
      as: :event_gallery_photo

    delete "events/:event_id/gallery",
      to: "event_galleries#destroy_all",
      as: :event_gallery_destroy_all

  end

  get    "wahoo",            to: "wahoo#show",       as: :wahoo
  get    "wahoo/connect",    to: "wahoo#connect",    as: :wahoo_connect
  get    "wahoo/callback",   to: "wahoo#callback",   as: :wahoo_callback
  delete "wahoo/disconnect", to: "wahoo#disconnect", as: :wahoo_disconnect
  patch  "wahoo/profile",    to: "wahoo#update",     as: :wahoo_profile

  get "my_groups", to: "groups#my_groups"
  resources :routes, only: [:index, :new, :create, :destroy]
  resource :profile, only: [:show, :edit, :update]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"

  get "dashboard", to: "dashboard#index"
end
