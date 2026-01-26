# frozen_string_literal: true

# Preview environment configuration
#
# When running in a preview environment (e.g., Roo Code Cloud), the ROO_WEB_HOST
# environment variable is injected with the public HTTPS URL for this service.
#
# This initializer configures Action Cable to accept WebSocket connections
# from the preview environment's dynamic domain.
#
# See: https://docs.roo.codes/preview-environments

if ENV['ROO_WEB_HOST'].present?
  Rails.application.configure do
    # Allow requests from the preview environment host
    preview_host = URI.parse(ENV['ROO_WEB_HOST']).host
    config.hosts << preview_host

    # Allow WebSocket connections from the preview environment host
    config.action_cable.allowed_request_origins = [ENV['ROO_WEB_HOST']]
  end
end
