require 'strings/ansi'

module Cline
  # Various internal utilities and helpers.
  module Utils
    # Mixin adding logging capabilities.
    #
    # A logger is any object responding to the standard Ruby ::Logger interface (Ruby's ::Logger,
    # loggers built on it like Rails' one...).
    #
    # The logger to use is resolved this way:
    # 1. The object's own logger, when it has one (its `@logger` instance variable).
    # 2. The cline-rb global logger (see {Cline::Configuration#logger}), which is a standard ::Logger
    #    outputting on $stdout by default.
    #
    # Loggers are not validated: it is the responsibility of the users to provide a valid logger.
    # A logger must be thread-safe and should not raise exceptions.
    module Logger
      class << self
        # Sanitize some PTY output:
        # - Remove ANSI escape codes.
        # - Remove CSI escape codes.
        # - Remove OSC escape codes.
        #
        # @param pty_output [String] PTY output string
        # @param colored [Boolean] Do we keep colored output?
        # @return [String] Resulting sanitized string
        def sanitize_pty_output(pty_output, colored: false)
          pty_output = Strings::ANSI.sanitize(pty_output) unless colored
          pty_output.gsub(/\e\][^\a]*\a/, '')
        end
      end

      # Get the logger to use to log messages of this object.
      #
      # @return [#debug, #warn, #<<, #level=] The object's own logger if it has one, the cline-rb global logger otherwise
      def logger
        @logger || Cline.config.logger
      end
    end
  end
end
