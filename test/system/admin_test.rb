require "application_system_test_case"

class AdminTest < ApplicationSystemTestCase
  setup do
    @publication = publications(:one)
  end

  test "visiting the admin index and deleting a publication" do
    visit new_session_path
    fill_in "email_address", with: "one@example.com"
    fill_in "password", with: "password"
    click_on "Sign in"

    # Wait for login to complete and redirect to root (or wherever after_authentication_url goes)
    assert_current_path root_path

    visit admin_publications_path

    assert_selector "h2", text: "Publicações Ativas"
    assert_text @publication.title

    accept_confirm do
      click_on "Excluir", match: :first
    end

    assert_text "Publicação excluída com sucesso."
  end
end
