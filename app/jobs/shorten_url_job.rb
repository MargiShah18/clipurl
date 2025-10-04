# frozen_string_literal: true

# Background job for shortening URLs using SideKiq
class ShortenUrlJob < ApplicationJob
  queue_as :default

  def perform(original_url, user_id = nil)
    url_shortener = UrlShortenerService.new(original_url, user_id)
    url_shortener.shorten
  rescue StandardError => e
    Rails.logger.error "URL Shortening failed: #{e.message}"
  end
end
