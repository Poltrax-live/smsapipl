module Smsapipl
  class Client
    class << self
      def profile
        api_get(path: api[:profile_path])
      end

      def sms(params:)
        api_post(path: api[:sms_path], params:)
      end

      private

      def api_get(path:, params: {})
        get(path:, params:).body
      end

      def api_post(path:, params: {})
        post(path:, params:).body
      end

      def api
        Smsapipl.configuration.api
      end

      def token
        Smsapipl.configuration.token
      end

      def connection
        @connection ||= Smsapipl::Connection.new(api[:uri], api[:port]).connection
      end

      def get(path:, params:)
        request = Net::HTTP::Get.new(path)
        request['Authorization'] = "Bearer #{token}"

        connection.request(request)
      end


      def post(path:, params:)
        request = Net::HTTP::Post.new(path)
        request.set_form_data(params) if params.keys.any?
        request['Authorization'] = "Bearer #{token}"

        connection.request(request)
      end
    end
  end
end
