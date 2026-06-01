require "test_helper"

class Publications::ResolutionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @publication = publications(:one)
  end

  test "should recover management authority via token" do
    get manage_publication_url(token: @publication.author_token)

    assert_redirected_to publication_url(@publication)
    # in integration tests, we can't read signed cookies easily, but we can verify it works by trying to destroy
  end

  test "should not destroy without valid cookie" do
    assert_no_difference("Publication.count") do
      delete publication_resolution_url(@publication)
    end

    assert_redirected_to root_url
    assert_equal I18n.t("publications.resolutions.unauthorized"), flash[:alert]
  end



  test "should destroy with valid cookie" do
    get manage_publication_url(token: @publication.author_token)

    assert_difference("Publication.count", -1) do
      delete publication_resolution_url(@publication)
    end

    assert_redirected_to root_url
    assert_equal I18n.t("publications.resolutions.destroyed"), flash[:notice]
  end

  test "should mark as resolved with valid cookie" do
    get manage_publication_url(token: @publication.author_token)

    patch publication_resolution_url(@publication)

    assert @publication.reload.resolved?
    assert_redirected_to root_url
    assert_equal I18n.t("publications.resolutions.resolved"), flash[:notice]
  end
end
