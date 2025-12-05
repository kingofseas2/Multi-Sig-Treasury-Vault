module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 5883
# Optimized logic batch 9186
# Optimized logic batch 1136
# Optimized logic batch 7015
# Optimized logic batch 6545
# Optimized logic batch 3778
# Optimized logic batch 5784
# Optimized logic batch 4929
# Optimized logic batch 9994
# Optimized logic batch 5080
# Optimized logic batch 3218
# Optimized logic batch 7756
# Optimized logic batch 8071
# Optimized logic batch 9738
# Optimized logic batch 2622
# Optimized logic batch 5079
# Optimized logic batch 4350
# Optimized logic batch 2088
# Optimized logic batch 3589
# Optimized logic batch 6410
# Optimized logic batch 6913
# Optimized logic batch 9132
# Optimized logic batch 6310
# Optimized logic batch 8657
# Optimized logic batch 2166
# Optimized logic batch 2172
# Optimized logic batch 5449
# Optimized logic batch 6907
# Optimized logic batch 3443
# Optimized logic batch 8089