require "zlib"

module Comment::Nameable
  extend ActiveSupport::Concern

  included do
    before_validation :assign_author_name, on: :create
  end

  private

  NOUNS = [
    "Acarajé", "Moqueca", "Vatapá", "Caruru", "Abará", "Beiju", "Tapioca", "Cocada",
    "Calango", "Capivara", "Mico", "Tatu", "Tamanduá", "Quati", "Sucuri", "Tucano",
    "Arara", "Onça", "Bicho-preguiça", "Lobo-guará", "Jabuti", "Bem-te-vi", "Jacaré"
  ].freeze

  ADJECTIVES = [
    "Retado", "Barril", "Broder", "Massa", "Arretado", "Danado", "Sosso", "Pivete",
    "Furioso", "Calmo", "Elegante", "Curioso", "Atento", "Sagaz", "Ousado", "Valente",
    "Esperto", "Rápido", "Tímido", "Tranquilo", "Animado", "Dorminhoco", "Brincalhão"
  ].freeze

  def assign_author_name
    return if author_name.present? || session_hash.blank? || publication_id.blank?

    seed = Zlib.crc32("#{session_hash}-#{publication_id}")
    rng = Random.new(seed)

    self.author_name = "#{NOUNS.sample(random: rng)} #{ADJECTIVES.sample(random: rng)}"
  end
end
