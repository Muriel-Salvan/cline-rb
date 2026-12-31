describe Cline::Configuration, '#logger' do
  subject(:configuration) { described_class.new }

  let(:custom_logger) { ClineTest::CapturingLogger.new }

  it 'defaults to a standard Logger' do
    expect(configuration.logger).to be_a(Logger)
  end

  it 'can be overwritten with a logger' do
    configuration.logger = custom_logger
    expect(configuration.logger).to be custom_logger
  end

  it 'is used by Cline.configure' do
    Cline.configure { |config| config.logger = custom_logger }
    expect(Cline.config.logger).to be custom_logger
  end

  it 'sets the level of a logger configured before debug' do
    configuration.logger = custom_logger
    configuration.debug = true
    expect(custom_logger.level).to eq Logger::DEBUG
    configuration.debug = false
    expect(custom_logger.level).to eq Logger::INFO
  end

  it 'sets the level of the default logger to DEBUG when debug is activated' do
    configuration.debug = true
    expect(configuration.logger.level).to eq Logger::DEBUG
  end

  it 'sets the level of the default logger to INFO when debug is not activated' do
    configuration.debug = false
    expect(configuration.logger.level).to eq Logger::INFO
  end

  it 'logs debug messages on stdout when debug is activated' do
    expect do
      configuration.debug = true
      configuration.logger.debug('My message')
    end.to output(/DEBUG -- : My message\n/).to_stdout
  end

  it 'logs debug messages given lazily by a block when debug is activated' do
    expect do
      configuration.debug = true
      configuration.logger.debug { 'My message' }
    end.to output(/DEBUG -- : My message\n/).to_stdout
  end

  it 'does not log debug messages when debug is not activated' do
    configuration.debug = false
    expect { configuration.logger.debug('My message') }.not_to output.to_stdout
  end

  it 'does not evaluate lazy debug messages when debug is not activated' do
    configuration.debug = false
    evaluated = false
    configuration.logger.debug do
      evaluated = true
      'My message'
    end
    expect(evaluated).to be false
  end

  it 'writes raw messages on stdout without any formatting' do
    expect { configuration.logger << 'Raw message' }.to output('Raw message').to_stdout
  end
end
