class ApplicationCommandBus
    def call(command)
      command.call
    end
  end
  