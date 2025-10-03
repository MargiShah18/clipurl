# frozen_string_literal: true

abstract_api_key = ENV['ABSTRACT_API_KEY'].presence ||
                   Rails.application.credentials.dig(:abstract, :api_key)

Geocoder.configure(
  timeout: 3,
  lookup: :abstract_api,
  ip_lookup: :abstract_api,
  language: :en,
  use_https: true,
  api_key: abstract_api_key || 'not_configured',
  cache: Rails.cache,
  cache_prefix: 'geocoder:'
  # Exceptions that should not be rescued by default
  # (if you want to implement custom error handling);
  # supports SocketError and Timeout::Error
  # always_raise: [],

  # Calculation options
  # units: :mi,                 # :km for kilometers or :mi for miles
  # distances: :linear          # :spherical or :linear

  # Cache configuration
  # cache_options: {
  #   expiration: 2.days,
  #   prefix: 'geocoder:'
  # }
)
