require "application_system_test_case"

class CharacterCounterTest < ApplicationSystemTestCase
  setup do
    @publication = publications(:one)
  end

  test "character counter disables submit button when exceeding 280 chars" do
    visit publication_url(@publication)

    assert_text "0/280"
    assert_no_selector "button[disabled]", text: "Enviar"

    long_text = "a" * 281
    fill_in "comment[content]", with: long_text

    assert_text "281/280"
    assert_selector "button[disabled]", text: "Enviar"

    fill_in "comment[content]", with: "short text"

    assert_no_selector "button[disabled]", text: "Enviar"
    assert_text "10/280"
  end
end
