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
    # Allow WebSocket connections from the preview environment host
    # (Action Cable uses same-origin /cable path by default, which works fine)
    config.action_cable.allowed_request_origins = [ENV['ROO_WEB_HOST']]
  end
end
