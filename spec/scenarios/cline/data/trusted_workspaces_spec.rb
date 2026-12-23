describe Cline::Data, '#trusted_workspaces' do
  it 'returns nil when no trusted workspaces file exists in data directory' do
    with_data(trusted_workspaces: nil) do |data|
      expect(data.trusted_workspaces).to be_nil
    end
  end

  it 'initializes trusted_workspaces when data is initialized with create option' do
    with_data(trusted_workspaces: nil, create: true) do |data|
      expect(data.trusted_workspaces).not_to be_nil
      expect(File.exist?(File.join(data.dir, 'settings/trusted-workspaces.json'))).to be true
    end
  end

  it 'initializes trusted_workspaces when create option is given' do
    with_data(trusted_workspaces: nil) do |data|
      expect(data.trusted_workspaces(create: true)).not_to be_nil
      expect(File.exist?(File.join(data.dir, 'settings/trusted-workspaces.json'))).to be true
    end
  end

  it 'ignores extra unknown parameters from trusted workspaces file' do
    with_data(
      trusted_workspaces: {
        trustedWorkspaces: ['/workspaces/my-workspace'],
        thisIsAnUnknownParameter: 'should be ignored',
        anotherExtraField: 12_345
      }
    ) do |data|
      trusted_workspaces = data.trusted_workspaces
      # Verify valid attributes are still correctly loaded
      expect(trusted_workspaces.trusted_workspaces.to_a).to eq ['/workspaces/my-workspace']
      # Verify unknown parameters are not present on the object
      expect(trusted_workspaces).not_to respond_to(:this_is_an_unknown_parameter)
      expect(trusted_workspaces).not_to respond_to(:thisIsAnUnknownParameter)
      expect(trusted_workspaces).not_to respond_to(:another_extra_field)
      expect(trusted_workspaces).not_to respond_to(:anotherExtraField)
    end
  end

  it 'loads all trusted workspaces attributes' do
    with_data(
      trusted_workspaces: {
        trustedWorkspaces: [
          '/workspaces/dev',
          '/workspaces/my-workspace',
          '/workspaces/another-workspace'
        ]
      }
    ) do |data|
      expect(data.trusted_workspaces.trusted_workspaces.to_a).to eq [
        '/workspaces/dev',
        '/workspaces/my-workspace',
        '/workspaces/another-workspace'
      ]
    end
  end
end
