describe Cline::Cli, '#logger' do
  it 'defaults to the logger of the cline-rb configuration' do
    expect(described_class.new.logger).to be captured_logger
  end

  it 'uses the logger given as parameter in priority' do
    logger = ClineTest::CapturingLogger.new
    expect(described_class.new(logger:).logger).to be logger
  end

  it 'keeps the logger captured at construction when the configuration changes' do
    cli = described_class.new
    Cline.config.logger = ClineTest::CapturingLogger.new
    expect(cli.logger).to be captured_logger
  end

  it 'logs debug messages to the configured logger instead of stdout' do
    mock_commands
    Cline.config.debug = true
    expect { described_class.new.auth(provider: 'openai-native', apikey: 'test-api-key') }
      .not_to output(/Launch CLI/).to_stdout
    expect(captured_logger.messages).to include(a_string_starting_with('Launch CLI'))
  end

  it 'writes the CLI stdout raw output to the configured logger when stdout_echo is activated' do
    mock_commands(['auth'] => { stdout: "Executing Cline CLI\n" })
    Cline.config.debug = false
    expect { described_class.new(stdout_echo: true).auth }.not_to output(/Executing Cline CLI/).to_stdout
    expect(captured_logger.messages.join).to include('Executing Cline CLI')
  end

  it 'writes raw CLI output on stdout when using the default logger and stdout_echo is activated' do
    mock_commands(['auth'] => { stdout: "Executing Cline CLI\n" })
    expect do
      described_class.new(stdout_echo: true, logger: Logger.new($stdout)).auth
    end.to output(/Executing Cline CLI/).to_stdout
  end
end
