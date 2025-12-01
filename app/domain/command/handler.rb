module Command
    module Handler
      def self.included(base)
        base.extend(ClassMethods)
      end
  
      module ClassMethods
        def handle(command)
          new.call(command)
        end
      end
    end
  end
  