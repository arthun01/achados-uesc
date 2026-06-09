require "test_helper"

class PublicationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @original_cache_store = ActionController::Base.cache_store
    ActionController::Base.cache_store = ActiveSupport::Cache::MemoryStore.new
  end

  teardown do
    ActionController::Base.cache_store = @original_cache_store
  end
  test "should get new" do
    get new_publication_url
    assert_response :success
    assert_not_nil cookies[:author_token]
  end

  test "should not create publication without accepting security warning" do
    assert_no_difference("Publication.count") do
      post publications_url, params: {
        publication: {
          title: "Test",
          kind: "lost",
          location: "Outros",
          category: "Outros"
        },
        security_warning_accepted: "0"
      }
    end

    assert_response :unprocessable_entity
    assert_select "div.bg-red-50 ul li", "Você deve aceitar o aviso de segurança para continuar."
  end

  test "should create publication when security warning is accepted" do
    assert_difference("Publication.count", 1) do
      post publications_url, params: {
        publication: {
          title: "Test Found",
          kind: "lost",
          location: "Outros",
          category: "Eletrônicos"
        },
        security_warning_accepted: "1"
      }
    end

    assert_redirected_to publication_url(Publication.last)
    assert_not_nil Publication.last.author_token
  end

  test "should get show as visitor without banner" do
    publication = publications(:one)
    get publication_url(publication)

    assert_response :success
    assert_select "div", text: /Você pode excluir esta publicação/, count: 0
  end

  test "should get show as author with banner" do
    post publications_url, params: {
      publication: {
        title: "Test",
        kind: "lost",
        location: "Outros",
        category: "Outros"
      },
      security_warning_accepted: "1"
    }

    publication = Publication.last
    get publication_url(publication)

    assert_response :success
    assert_select "div", text: /Você pode excluir esta publicação/
  end

  test "index with query param should render only matched publications" do
    get publications_url, params: { query: "Caderno" }

    assert_response :success
    assert_select "h3.font-bold", text: publications(:one).title, count: 1
    assert_select "h3.font-bold", text: publications(:two).title, count: 0
  end

  test "index with kind filter should render only matching kind" do
    get publications_url, params: { filter: "found" }

    assert_response :success
    assert_select "h3.font-bold", text: publications(:two).title, count: 1
    assert_select "h3.font-bold", text: publications(:one).title, count: 0
  end

  test "index with category filter should render only matching category" do
    get publications_url, params: { filter: "Eletrônicos" }

    assert_response :success
    assert_select "h3.font-bold", text: publications(:two).title, count: 1
    assert_select "h3.font-bold", text: publications(:one).title, count: 0
  end

  test "should enforce rate limit on create" do
    5.times do
      post publications_url, params: {
        publication: { title: "Test", kind: "lost", location: "Outros", category: "Outros" },
        security_warning_accepted: "1"
      }
      assert_response :redirect
    end

    post publications_url, params: {
      publication: { title: "Test", kind: "lost", location: "Outros", category: "Outros" },
      security_warning_accepted: "1"
    }
    assert_response :too_many_requests
    assert_select "h1", text: "Muitas Requisições"
  end
end
