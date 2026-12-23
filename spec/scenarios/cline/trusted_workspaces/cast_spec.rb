describe Cline::TrustedWorkspaces, '#cast' do
  # @return [Cline::TrustedWorkspaces] A trusted workspaces instance to be tested
  attr_reader :trusted_workspaces

  around do |example|
    with_trusted_workspaces(create: true) do |trusted_workspaces|
      @trusted_workspaces = trusted_workspaces
      example.run
    end
  end

  it 'initializes trusted_workspaces collection from Array' do
    trusted_workspaces.trusted_workspaces = [
      '/workspaces/my-workspace',
      '/workspaces/cline-rb'
    ]
    expect(trusted_workspaces.trusted_workspaces.to_a).to eq [
      '/workspaces/my-workspace',
      '/workspaces/cline-rb'
    ]
  end

  it 'appends to trusted_workspaces collection using <<' do
    trusted_workspaces.trusted_workspaces = ['/workspaces/my-workspace']
    trusted_workspaces.trusted_workspaces << '/workspaces/cline-rb'
    expect(trusted_workspaces.trusted_workspaces.to_a).to eq [
      '/workspaces/my-workspace',
      '/workspaces/cline-rb'
    ]
  end
end
