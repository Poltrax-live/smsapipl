# frozen_string_literal: true

module Smsapipl
  class Profile
    class << self
      def check
        Client.profile
      end

      def points
        require 'json'
        JSON.parse(Client.profile)['points']
      end
    end
  end
end
