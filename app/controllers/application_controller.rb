class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :ensure_commenter_token
  helper_method :current_session_hash

  private

  def ensure_commenter_token
    session[:commenter_token] ||= SecureRandom.uuid
  end

  def current_session_hash
    Digest::SHA256.hexdigest(session[:commenter_token].to_s)
  end
end
