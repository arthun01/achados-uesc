require "test_helper"

module Admin
  class PublicationsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @auth = ActionController::HttpAuthentication::Basic.encode_credentials("admin", "secret")
      @publication = publications(:one)
    end

    test "should get index with auth" do
      get admin_publications_url, headers: { "Authorization" => @auth }
      assert_response :success
    end

    test "should not get index without auth" do
      get admin_publications_url
      assert_response :unauthorized
    end

    test "should destroy publication with auth" do
      assert_difference("Publication.count", -1) do
        delete admin_publication_url(@publication), headers: { "Authorization" => @auth }
      end
      assert_redirected_to admin_publications_path
      assert_equal "Publicação excluída com sucesso.", flash[:notice]
    end

    test "should not destroy publication without auth" do
      assert_no_difference("Publication.count") do
        delete admin_publication_url(@publication)
      end
      assert_response :unauthorized
    end
  end
end
