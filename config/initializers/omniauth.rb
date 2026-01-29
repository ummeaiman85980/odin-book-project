OmniAuth.config.allowed_request_methods = [:post, :get]
OmniAuth.config.silence_get_warning = true

# OmniAuth providers configuration
# You'll need to set these environment variables or replace with actual values
# For development, you can set them in config/application.yml or directly here

Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2, ENV.fetch('GOOGLE_CLIENT_ID', 'your_google_client_id'),
                         ENV.fetch('GOOGLE_CLIENT_SECRET', 'your_google_client_secret'),
                         scope: 'email,profile'

  provider :github, ENV.fetch('GITHUB_CLIENT_ID', 'your_github_client_id'),
                    ENV.fetch('GITHUB_CLIENT_SECRET', 'your_github_client_secret'),
                    scope: 'user:email'
end