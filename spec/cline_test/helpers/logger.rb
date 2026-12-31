module ClineTest
  module Helpers
    # Gives access to the logger that captures the messages logged during a test
    module Logger
      # @return [ClineTest::CapturingLogger] The logger that captures all messages logged during this test
      attr_reader :captured_logger
    end
  end
end
