module ClineTest
  module Helpers
    module TrustedWorkspaces
      # Provide a test trusted workspaces instance
      #
      # @param trusted_workspaces [Hash, nil] The trusted workspaces attributes to create, or nil if none
      # @param create [Boolean] Should the trusted workspaces be instantiated with the create option?
      # @yield [trusted_workspaces] Block called with the test trusted workspaces ready
      # @yieldparam [Cline::TrustedWorkspaces] The test trusted workspaces
      def with_trusted_workspaces(trusted_workspaces: nil, create: false)
        with_data(
          trusted_workspaces:,
          create:
        ) do |data|
          yield data.trusted_workspaces(create:)
        end
      end
    end
  end
end
