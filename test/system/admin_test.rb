require "application_system_test_case"

class AdminTest < ApplicationSystemTestCase
  setup do
    @publication = publications(:one)
  end

  test "visiting the admin index and deleting a publication" do
    # Forçar URL com HTTP Basic Auth embutido
    url = "http://admin:secret@#{Capybara.current_session.server.host}:#{Capybara.current_session.server.port}#{admin_publications_path}"
    visit url

    assert_selector "h1", text: "Painel de Moderação"
    assert_text @publication.title

    # Em navegadores Chromium, o basic auth via URL suprime dialogs JS como window.confirm
    # Portanto, vamos interceptar a função confirm diretamente na página
    page.execute_script("window.confirm = function() { return true; }")
    click_on "Excluir", match: :first

    assert_text "Publicação excluída com sucesso."
  end
end
