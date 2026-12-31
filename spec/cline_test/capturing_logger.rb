require 'logger'

module ClineTest
  # Logger that captures the messages it receives, for test purposes.
  # This is a standard ::Logger whose log device stores messages in an array: levels, lazy blocks and all
  # severities are handled by ::Logger itself.
  class CapturingLogger < ::Logger
    # Log device storing the messages written to it in an array
    class Device
      # @return [Array<String>] The messages that have been written
      attr_reader :messages

      # Constructor
      def initialize
        @messages = []
      end

      # Write a message
      #
      # @param msg [String] Message to write
      # @return [Integer] Number of bytes written
      def write(msg)
        @messages << msg
        msg.bytesize
      end

      # Close the device
      #
      # @return [void]
      def close; end
    end

    # @return [Array<String>] The messages that have been logged or written
    attr_reader :messages

    # Constructor
    def initialize
      device = Device.new
      # Keep the messages as they are logged, without any formatting
      super(device, level: ::Logger::DEBUG, formatter: proc { |_severity, _datetime, _progname, msg| msg.to_s })
      @messages = device.messages
    end
  end
end
