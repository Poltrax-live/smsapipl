module Smsapipl
  class SmsTemplate
    class << self
      def send(from: Smsapipl.configuration.from, to:, template:, template_params: {}, optional_params:{})
        raise 'Template params keys not in paramX format (X -> 1,2,3,4)' if invalid_template_params?(template_params) 
        params = Smsapipl.configuration.params.merge({from:, to:, template:})
          .merge(optional_params).merge(template_params)

        Client.sms(params:)
      end

      private


      def invalid_template_params?(params)
        params.values.any?(&:nil?) || 
          params.keys.any?{|k| !%i(param1 param2 param3 param4).include?(k)}
      end
    end
  end
end
