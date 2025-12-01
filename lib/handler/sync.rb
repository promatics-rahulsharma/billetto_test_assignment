module Handler
    module Sync
      def self.included(base)
        base.extend ClassMethods
      end
  
      module ClassMethods
        def subscriptions
          @subscriptions ||= {}
        end
  
        def on(event_class)
          subscriptions[event_class] = [self]
        end
      end
    end
  end
  