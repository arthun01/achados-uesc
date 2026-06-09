require "application_system_test_case"

class PublicationsTest < ApplicationSystemTestCase
  include ActiveJob::TestHelper

  test "reporting a lost item" do
    visit new_publication_url(kind: "lost")

    assert_selector "h1", text: "Alerta de Perdido"

    fill_in "publication_title", with: "Garrafa azul"
    fill_in "publication_description", with: "Garrafa com adesivo do Batman"
    fill_in "publication_location", with: "Centro de Vivência"
    select "Outros", from: "publication_category"

    # Try to submit without checking security warning
    click_on "Publicar"
    assert_text "Você deve aceitar o aviso de segurança para continuar."

    # Check security warning and submit
    check "security_warning_accepted"
    click_on "Publicar"

    assert_text "Publicação criada com sucesso!"
  end

  test "reporting a found item" do
    visit new_publication_url(kind: "found")

    assert_selector "h1", text: "Reportar Achado"

    # Attach image (requires active storage test setup)
    attach_file "publication_image", Rails.root.join("test/fixtures/files/valid_image.jpg"), make_visible: true
    fill_in "publication_title", with: "Chaveiro"
    fill_in "publication_location", with: "Biblioteca"
    select "Acessórios", from: "publication_category"

    check "security_warning_accepted"
    click_on "Publicar"

    assert_text "Publicação criada com sucesso!"
  end

  test "real-time broadcast of new publications" do
    visit root_url
    assert_text "Achados UESC"
    assert_no_text "Item Mágico do Turbo"

    # Create a publication in the background
    perform_enqueued_jobs do
      Publication.create!(
        title: "Item Mágico do Turbo",
        kind: "lost",
        location: "Outros",
        category: "Outros",
        author_token: SecureRandom.uuid
      )
    end

    # The browser should receive the broadcast and update the DOM
    assert_text "Item Mágico do Turbo", wait: 5
  end
end
