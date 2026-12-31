module Cline
  # Accesses all configuration of a Cline directory.
  # Wraps for example the content of ~/.cline.
  # The following properties can be used while opening a Config directory:
  # - include_project_config [Boolean] Do we include the project-specific objects as well in this
  #     configuration? Defaults to `true`.
  class Config
    # @!group Public API

    # Get the main Cline config.
    # The main Cline config is the global config, enriched with also project-specific objects (skills...)
    #
    # @return [Config] The main config for the current user
    def self.main
      @main ||= Config.open("#{Utils::Os.user_home_dir}/.cline", include_project_config: true)
    end

    # Get the global Cline config
    #
    # @return [Config] The global config for the current user
    def self.global
      @global ||= Config.open("#{Utils::Os.user_home_dir}/.cline", include_project_config: false)
    end

    # Get the project Cline config
    #
    # @return [Config] The project config for the current repository
    def self.project
      @project ||= Config.open('.cline')
    end

    include Serializable::Dir

    # Give access to the data getters.
    # Getters are nil-safe: they return nil when the data directory does not exist yet (instead of raising),
    # so that callers can wait for the data directory to appear (see the session monitor thread in Cline::Cli#task).
    %i[global_settings global_state logs mcp_settings providers sessions tasks trusted_workspaces workspaces].each do |data_getter|
      define_method(data_getter) do |*args, **kwargs, &block|
        data&.public_send(data_getter, *args, **kwargs, &block)
      end
    end

    # Get skills from this config
    #
    # @param create [Boolean] Should the data be created if it does not exist?
    # @return [OverlayHash, nil] Set of skills, including global ones and project ones if needed, or nil if non existent (see Skills).
    def skills(create: self.create)
      @skills ||= begin
        skills_layers = ([Skills.open(subpath('skills'), create:)] + [project_config&.skills]).compact
        skills_layers.empty? ? nil : OverlayHash.new(*skills_layers)
      end
    end

    # Get the data directory from this config
    #
    # @param create [Boolean] Should the data be created if it does not exist?
    # @return [Data] The Cline data directory content
    def data(create: self.create)
      @data ||= Data.open(subpath('data'), create:)
    end

    # Equality check
    #
    # @param other [Object] The other to check equality with
    # @return [Boolean] True if objects are equal
    def ==(other)
      other.is_a?(Config) &&
        other.skills == skills &&
        other.data == data
    end

    # Return a Cli instance that uses this config
    #
    # @param kwargs [Hash{Symbol => Object}] Cli options: global options (see Cline::Cli.COMMANDS[:global])
    #   as well as the Cli constructor options (`stdout_echo`, `logger`...)
    # @return [Cli] Cli instance that is running using this config
    def cli(**kwargs)
      Cli.new(config: dir, **kwargs)
    end

    # Refresh caches to reload data from disk.
    def refresh!
      @skills = nil
      @data = nil
    end

    # @!group Internal

    # Constructor
    #
    # @param include_project_config [Boolean] Do we include the project configuration in the objects read?
    def initialize(include_project_config: true)
      @include_project_config = include_project_config
    end

    private

    # @return [Config, nil] The additional project config if needed, or nil if none.
    def project_config
      @include_project_config && dir != Config.project&.dir ? Config.project : nil
    end
  end
end
