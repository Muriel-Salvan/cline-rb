require 'logger'

module Cline
  # Object storing a cline-rb Rubgem configuration
  class Configuration
    # @!group Public API

    # @return [Boolean] Debug mode.
    #   Defaults to `true` if `CLINE_DEBUG` environment variable is set to 1.
    attr_reader :debug

    # @return [String] Temporary directories root for debug. Defaults to `.cline-rb/tmp`
    #   This is used only if debug is `true`.
    attr_accessor :temp_dir_root

    # @return [Object] The logger used to log messages.
    #   Defaults to a standard Ruby ::Logger outputting on $stdout,
    #   with its level set from {#debug}.
    #   The logger must implement the standard ::Logger interface.
    attr_accessor :logger

    # Set the debug mode.
    # Also sets the level of the configured logger: DEBUG when true, INFO when false.
    #
    # @param debug [Boolean] Debug mode
    # @return [Boolean] Debug mode
    def debug=(debug)
      @debug = debug
      @logger.level = logger_level
    end

    # @!group Internal

    # Constructor
    def initialize
      # Default values are set here
      @debug = (ENV['CLINE_DEBUG'] == '1')
      @temp_dir_root = '.cline-rb/tmp'
      @logger = ::Logger.new($stdout).tap { |logger| logger.level = logger_level }
    end

    private

    # @return [Integer] The level to apply to the logger
    def logger_level
      @debug ? ::Logger::DEBUG : ::Logger::INFO
    end
  end
end
