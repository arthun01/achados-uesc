require "test_helper"

module Admin
  class PublicationsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @publication = publications(:one)
    end

    test "should get index with auth" do
      post session_path, params: { email_address: users(:one).email_address, password: "password" }
      get admin_publications_url
      assert_response :success
    end

    test "should not get index without auth" do
      get admin_publications_url
      assert_redirected_to new_session_path
    end

    test "should destroy publication with auth" do
      post session_path, params: { email_address: users(:one).email_address, password: "password" }
      assert_difference("Publication.count", -1) do
        delete admin_publication_url(@publication)
      end
      assert_redirected_to admin_publications_path
      assert_equal "Publicação excluída com sucesso.", flash[:notice]
    end

    test "should not destroy publication without auth" do
      assert_no_difference("Publication.count") do
        delete admin_publication_url(@publication)
      end
      assert_redirected_to new_session_path
    end
  end
end
