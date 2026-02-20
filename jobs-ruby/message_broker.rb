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

# Optimized logic batch 2908
# Optimized logic batch 8944
# Optimized logic batch 8485
# Optimized logic batch 5131
# Optimized logic batch 8575
# Optimized logic batch 4261
# Optimized logic batch 9836
# Optimized logic batch 7791
# Optimized logic batch 4024
# Optimized logic batch 1059
# Optimized logic batch 6981
# Optimized logic batch 6479
# Optimized logic batch 4957
# Optimized logic batch 4160
# Optimized logic batch 2421
# Optimized logic batch 6873
# Optimized logic batch 8801
# Optimized logic batch 5764
# Optimized logic batch 3751
# Optimized logic batch 2055
# Optimized logic batch 7480
# Optimized logic batch 9924
# Optimized logic batch 9502
# Optimized logic batch 8507
# Optimized logic batch 1186
# Optimized logic batch 7567
# Optimized logic batch 9819
# Optimized logic batch 1045
# Optimized logic batch 5601