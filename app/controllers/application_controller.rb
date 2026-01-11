class ApplicationController < ActionController::Base
  before_action :redirect_legacy_subdomains

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  private

  def redirect_legacy_subdomains
    # Add any custom subdomain redirect logic here if needed
  end
end
