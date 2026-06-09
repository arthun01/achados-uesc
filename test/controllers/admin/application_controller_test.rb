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
        root "admin/application_controller_test/dummy#index"
        get "dummy_admin", to: "admin/application_controller_test/dummy#index"
        get "session/new", to: "sessions#new", as: :new_session
        post "session", to: "sessions#create", as: :session
      end
    end

    teardown do
      Rails.application.reload_routes!
    end

    test "rejeita acesso sem autenticacao" do
      get "/dummy_admin"
      assert_redirected_to new_session_path
    end

    test "permite acesso com autenticacao" do
      post session_path, params: { email_address: users(:one).email_address, password: "password" }
      get "/dummy_admin"
      assert_response :success
      assert_equal "ok", response.body
    end
  end
end
