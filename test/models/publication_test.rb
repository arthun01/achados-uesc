require "test_helper"

class PublicationTest < ActiveSupport::TestCase
  test "validates presence of title and author_token" do
    publication = Publication.new
    assert_not publication.valid?
    assert_includes publication.errors[:title], "não pode ficar em branco"
    assert_includes publication.errors[:author_token], "não pode ficar em branco"
  end

  test "image is optional for lost items" do
    publication = Publication.new(title: "Lost Wallet", author_token: "token123", kind: :lost)
    assert publication.valid?
  end

  test "image is required for found items" do
    publication = Publication.new(title: "Found Wallet", author_token: "token123", kind: :found)
    assert_not publication.valid?
    assert_includes publication.errors[:image], "não pode ficar em branco"
  end

  test "validates image size limit under 6MB" do
    publication = Publication.new(title: "Found Wallet", author_token: "token123", kind: :found)
    publication.image.attach(io: StringIO.new("fake image"), filename: "test.jpg", content_type: "image/jpeg")

    assert publication.valid?
  end

  test "invalidates image size over 6MB" do
    publication = Publication.new(title: "Found Wallet", author_token: "token123", kind: :found)
    publication.image.attach(io: StringIO.new("a" * 7.megabytes), filename: "test.jpg", content_type: "image/jpeg")

    assert_not publication.valid?
    assert_includes publication.errors[:image], "deve ter no máximo 6MB"
  end

  test "search_by_query filters by title or description" do
    assert_includes Publication.search_by_query("Caderno"), publications(:one)
    assert_not_includes Publication.search_by_query("Caderno"), publications(:two)

    assert_includes Publication.search_by_query("pavilhão"), publications(:two)
    assert_not_includes Publication.search_by_query("pavilhão"), publications(:one)
  end

  test "filter_by_kind filters correctly" do
    assert_includes Publication.filter_by_kind("lost"), publications(:one)
    assert_not_includes Publication.filter_by_kind("lost"), publications(:two)
  end

  test "filter_by_category filters correctly" do
    assert_includes Publication.filter_by_category("Eletrônicos"), publications(:two)
    assert_not_includes Publication.filter_by_category("Eletrônicos"), publications(:one)
  end

  test "invalidates if category is not in the list" do
    publication = Publication.new(title: "Lost Item", author_token: "token", kind: :lost, category: "Fantasma")
    assert_not publication.valid?
    assert_includes publication.errors[:category], "não está incluído na lista"
  end

  test "accepts valid contact_info with consent" do
    publication = Publication.new(title: "Lost Item", author_token: "token", kind: :lost, contact_info: "73999999999", contact_consent: "1")
    assert publication.valid?
  end

  test "invalidates contact_info without consent" do
    publication = Publication.new(title: "Lost Item", author_token: "token", kind: :lost, contact_info: "73999999999")
    assert_not publication.valid?
    assert_includes publication.errors[:contact_consent], "deve ser aceito para disponibilizar o contato"
  end

  test "invalidates badly formatted contact_info" do
    publication = Publication.new(title: "Lost Item", author_token: "token", kind: :lost, contact_info: "123", contact_consent: "1")
    assert_not publication.valid?
    assert_includes publication.errors[:contact_info], "deve conter 10 ou 11 dígitos numéricos (DDD + número)"
  end
end
