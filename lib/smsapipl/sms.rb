module Smsapipl
  class Sms
    class << self
      def send(from: Smsapipl.configuration.from, to:, message:, optional_params: {})
        params = Smsapipl.configuration.params.merge({from:, to:, message:})
          .merge(optional_params)
        Client.sms(params:)
      end
    end
  end
end
