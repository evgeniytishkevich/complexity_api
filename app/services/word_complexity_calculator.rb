# frozen_string_literal: true

# Service for calculating complexity score of a single word
class WordComplexityCalculator
  include HTTParty

  BASE_URL = ENV.fetch('DICTIONARY_API_URL')

  def initialize(word)
    @word = word
  end

  # Calculate the complexity score of the word
  # Returns 0 if definitions are missing
  # Returns 'error' if word cannot be processed
  def call
    data = fetch_word_data
    return 'error' unless data

    definitions = extract_definitions(data)
    return 0 if definitions.empty?

    calculate_score(definitions, data['meanings'])
  end

  private

  def fetch_word_data
    response = HTTParty.get("#{BASE_URL}/#{@word}", timeout: 5)
    return nil unless response.code == 200

    JSON.parse(response.body).first
  rescue JSON::ParserError => e
    Rails.logger.error("JSON parsing failed for '#{@word}': #{e.message}")
    nil
  end

  def extract_definitions(data)
    meanings = data['meanings'] || []
    meanings.flat_map { |m| m['definitions'] }.compact
  end

  def collect_terms(collection, key)
    collection.flat_map { |item| item[key] || [] }
  end

  def calculate_score(definitions, meanings)
    synonyms_count = collect_terms(meanings, 'synonyms') + collect_terms(definitions, 'synonyms')
    antonyms_count = collect_terms(meanings, 'antonyms') + collect_terms(definitions, 'antonyms')

    ((synonyms_count.uniq.size + antonyms_count.uniq.size).to_f / definitions.size).round(2)
  end
end
