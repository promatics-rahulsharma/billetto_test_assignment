module Command
    module Executable
      def self.included(base)
        base.extend(ClassMethods)
      end
  
      module ClassMethods
        def attribute(name, type, default: nil)
          attr_accessor name
  
          define_method(:initialize) do |attrs = {}|
            attrs = attrs.transform_keys(&:to_sym)
  
            value = attrs.key?(name) ? attrs[name] : default
            instance_variable_set("@#{name}", value)
          end
        end
  
        def validates(*args)
        end
      end
    end
  end
  