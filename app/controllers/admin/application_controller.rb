module Admin
  class ApplicationController < ::ApplicationController
    before_action :authenticate

    private

    def authenticate
      authenticate_or_request_with_http_basic("Administração") do |username, password|
        ActiveSupport::SecurityUtils.secure_compare(username, admin_username) &
          ActiveSupport::SecurityUtils.secure_compare(password, admin_password)
      end
    end

    def admin_username
      ENV.fetch("ADMIN_USERNAME") { Rails.application.credentials.admin_username || "admin" }
    end

    def admin_password
      ENV.fetch("ADMIN_PASSWORD") { Rails.application.credentials.admin_password || "secret" }
    end
  end
end
