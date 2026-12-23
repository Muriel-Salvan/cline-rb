module Cline
  # Trusted workspaces configuration stored in settings/trusted-workspaces.json
  class TrustedWorkspaces < Schema
    # @!group Public API

    Serializable::ClineData.include_for(self, 'settings/trusted-workspaces.json')

    # @return [Array<String>] List of trusted workspace directories
    attribute :trusted_workspaces, Utils::Schema.collection(:string)
  end
end
