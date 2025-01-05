# frozen_string_literal: true

require 'smsapipl/version'
require 'smsapipl/connection'
require 'smsapipl/client'
require 'smsapipl/configuration'
require 'smsapipl/profile'
require 'smsapipl/sms'
require 'smsapipl/sms_template'

module Smsapipl
  ERROR_MESSAGES = {
    '101' => 'Bad Credentials',
    '1001' => 'Bad Request Format'
  }.freeze

  class << self
    def configuration
      @configuration ||= Configuration.new
    end

    def configure
      yield(configuration)
    end
  end
end
