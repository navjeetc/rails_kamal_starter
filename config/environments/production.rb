# frozen_string_literal: true

require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Performance / boot
  config.enable_reloading = false
  config.eager_load = true

  # Errors / logging
  config.consider_all_requests_local = false
  config.log_tags = [ :request_id ]
  config.logger   = ActiveSupport::TaggedLogging.logger(STDOUT)
  config.log_level = ENV.fetch("RAILS_LOG_LEVEL", "info")
  config.active_support.report_deprecations = false

  # Caching / assets
  config.action_controller.perform_caching = true
  config.public_file_server.headers = { "cache-control" => "public, max-age=#{1.year.to_i}" }

  # Storage / jobs / cache
  config.active_storage.service = :local
  config.cache_store = :solid_cache_store
  config.active_job.queue_adapter = :solid_queue
  config.solid_queue.connects_to = { database: { writing: :queue } }

  # I18n / Active Record
  config.i18n.fallbacks = true
  config.active_record.dump_schema_after_migration = false
  config.active_record.attributes_for_inspect = [ :id ]

  # Health check noise reduction
  config.silence_healthcheck_path = "/up"

  # ---- Canonical HTTPS + Host policy ----
  # Rails sits behind an SSL-terminating proxy
  config.assume_ssl = true
  # Enforce HTTPS and set HSTS
  config.force_ssl  = true
  config.ssl_options = {
    redirect: { exclude: ->(req) { req.path == "/up" } },
    hsts: { subdomains: true, preload: true, expires: 1.year }
  }

  # Canonical URLs for helpers, mailers, canonicals, and sitemap
  config.action_controller.default_url_options = { host: "anakhsoft.com", protocol: "https" }
  config.action_mailer.default_url_options     = { host: "anakhsoft.com", protocol: "https" }

  # Email delivery via Postmark
  config.action_mailer.raise_delivery_errors = true
  config.action_mailer.delivery_method = :postmark
  config.action_mailer.postmark_settings = {
    api_token: Rails.application.credentials.postmark_api_token
  }
  config.action_mailer.default_options = {
    from: "noreply@anakhsoft.com"
  }

  # Permit apex + www (www is redirected to apex in routes)
  # Also allow health checks from Docker containers
  config.hosts = [ "anakhsoft.com", "www.anakhsoft.com", "projects.anakhsoft.com" ]
  config.host_authorization = { exclude: ->(req) { req.path == "/up" } }
end
