describe Cline::TrustedWorkspaces, '#==' do
  it 'returns true when 2 trusted workspaces from different data directories have the same content' do
    trusted_workspaces_hash = {
      trustedWorkspaces: [
        '/workspaces/dev',
        '/workspaces/another-workspace'
      ]
    }
    with_trusted_workspaces(trusted_workspaces: trusted_workspaces_hash) do |trusted_workspaces1|
      with_trusted_workspaces(trusted_workspaces: trusted_workspaces_hash) do |trusted_workspaces2|
        # Trusted workspaces are from different data directories but have identical content
        expect(trusted_workspaces1).not_to equal(trusted_workspaces2) # Different instances
        expect(trusted_workspaces1).to eq(trusted_workspaces2)
      end
    end
  end

  it 'returns false when 2 trusted workspaces have different trusted workspaces' do
    with_trusted_workspaces(trusted_workspaces: { trustedWorkspaces: ['/workspaces/my-workspace'] }) do |trusted_workspaces1|
      with_trusted_workspaces(trusted_workspaces: { trustedWorkspaces: ['/workspaces/other'] }) do |trusted_workspaces2|
        expect(trusted_workspaces1).not_to eq(trusted_workspaces2)
      end
    end
  end

  it 'returns false when 2 trusted workspaces have different unknown attributes' do
    with_trusted_workspaces(trusted_workspaces: { unknownAttribute: 1 }) do |trusted_workspaces1|
      with_trusted_workspaces(trusted_workspaces: { unknownAttribute: 2 }) do |trusted_workspaces2|
        expect(trusted_workspaces1).not_to eq(trusted_workspaces2)
      end
    end
  end
end
