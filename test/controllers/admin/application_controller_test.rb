require "test_helper"

module Admin
  class ApplicationControllerTest < ActionDispatch::IntegrationTest
    class DummyController < Admin::ApplicationController
      def index
        render plain: "ok"
      end
    end

    setup do
      Rails.application.routes.draw do
        get "dummy_admin", to: "admin/application_controller_test/dummy#index"
      end
    end

    teardown do
      Rails.application.reload_routes!
    end

    test "rejeita acesso sem autenticação" do
      get "/dummy_admin"
      assert_response :unauthorized
    end

    test "rejeita acesso com credenciais incorretas" do
      auth = ActionController::HttpAuthentication::Basic.encode_credentials("admin", "senha_errada")
      get "/dummy_admin", headers: { "Authorization" => auth }
      assert_response :unauthorized
    end

    test "permite acesso com credenciais corretas" do
      # Em teste, o ENV ou credentials falhará para admin/secret por fallback no controller
      auth = ActionController::HttpAuthentication::Basic.encode_credentials("admin", "secret")
      get "/dummy_admin", headers: { "Authorization" => auth }
      assert_response :success
      assert_equal "ok", response.body
    end
  end
end
