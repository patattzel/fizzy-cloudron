# frozen_string_literal: true

require "fileutils"

# Cloudron captures STDOUT. Enable a second log file only when requested.
Rails.application.configure do
  if ActiveModel::Type::Boolean.new.cast(ENV["SHOW_ERRORS"])
    config.consider_all_requests_local = true
    config.action_dispatch.show_exceptions = :all
  end

  if log_file = ENV["LOG_FILE"].presence || ENV["LOG_DIR"].presence&.then { |dir| File.join(dir, "#{Rails.env}.log") }

    begin
      FileUtils.mkdir_p(File.dirname(log_file))
      file_logger = ActiveSupport::Logger.new(log_file)
      file_logger.level = Rails.logger.level
      Rails.logger.broadcast_to(file_logger)
    rescue StandardError => error
      Rails.logger.warn "Cloudron log setup failed: #{error.class}: #{error.message}"
    end
  end
end
