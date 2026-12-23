describe Cline::TrustedWorkspaces, '#save' do
  it 'persists modified attributes to the trusted-workspaces.json file' do
    with_trusted_workspaces(
      trusted_workspaces: {
        trustedWorkspaces: [
          '/workspaces/my-workspace',
          '/workspaces/another-workspace'
        ]
      }
    ) do |trusted_workspaces|
      trusted_workspaces.trusted_workspaces << '/new-workspace'
      trusted_workspaces.save
      expect(JSON.parse(File.read(File.join(trusted_workspaces.dir, 'settings/trusted-workspaces.json')))).to eq(
        'trustedWorkspaces' => [
          '/workspaces/my-workspace',
          '/workspaces/another-workspace',
          '/new-workspace'
        ]
      )
    end
  end

  it 'persists unknown attributes to the trusted-workspaces.json file' do
    with_trusted_workspaces(
      trusted_workspaces: {
        trustedWorkspaces: ['/workspaces/my-workspace'],
        unknownAttribute: 'Unknown value'
      }
    ) do |trusted_workspaces|
      trusted_workspaces.trusted_workspaces = ['/workspaces/other']
      trusted_workspaces.save
      expect(JSON.parse(File.read(File.join(trusted_workspaces.dir, 'settings/trusted-workspaces.json')))).to eq(
        'trustedWorkspaces' => ['/workspaces/other'],
        'unknownAttribute' => 'Unknown value'
      )
    end
  end

  it 'persists a newly instantiated trusted workspaces file' do
    with_trusted_workspaces(trusted_workspaces: nil, create: true) do |trusted_workspaces|
      trusted_workspaces.trusted_workspaces = [
        '/workspaces/my-workspace',
        '/workspaces/another-workspace'
      ]
      trusted_workspaces.save
      expect(JSON.parse(File.read(File.join(trusted_workspaces.dir, 'settings/trusted-workspaces.json')))).to eq(
        'trustedWorkspaces' => [
          '/workspaces/my-workspace',
          '/workspaces/another-workspace'
        ]
      )
    end
  end
end
