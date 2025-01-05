# frozen_string_literal: true

module Smsapipl
  class Configuration
    attr_accessor :api, :token, :from, :params

    def initialize(api: nil, token: '', from: '', params: {})
      @api = api || default_api
      @token = token
      @from = from
      @params = default_params.merge(params)
    end

    private

    def default_api
      {
        uri: 'api.smsapi.pl',
        port: 443,
        profile_path: '/profile',
        sms_path: '/sms.do'
      }
    end

    def default_params
      {
        test: '0',
        encoding: 'utf-8',
        format: 'json'
      }
    end
  end
end
