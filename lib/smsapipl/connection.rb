# frozen_string_literal: true

require 'net/http'
require 'openssl'

module Smsapipl
  class Connection
    attr_reader :uri, :port

    def initialize(uri, port)
      @uri = uri
      @port = port
    end

    def connection
      connection = Net::HTTP.new(uri, port)
      connection.use_ssl = true
      connection.verify_mode = OpenSSL::SSL::VERIFY_PEER

      connection
    end
  end
end
