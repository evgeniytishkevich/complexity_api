# frozen_string_literal: true

# Service for storing and retrieving job status
class JobStatusService
  # Set job status in Redis
  # @param job_id [String] unique job identifier
  # @param status [String] job status (pending, in_progress, completed, failed)
  # @param result [Hash, nil] optional result hash
  def self.set_status(job_id, status, result = nil)
    payload = { status: status }
    payload[:result] = result if result
    redis.set("job:#{job_id}", payload.to_json)
  rescue Redis::BaseError => e
    Rails.logger.error("Redis error while setting status for #{job_id}: #{e.message}")
  end

  # Get job status from Redis
  # @param job_id [String]
  # @return [Hash, nil] job payload or nil if not found
  def self.get_status(job_id)
    raw = redis.get("job:#{job_id}")
    raw ? JSON.parse(raw) : nil
  rescue Redis::BaseError => e
    Rails.logger.error("Redis error while getting status for #{job_id}: #{e.message}")
    nil
  end

  def self.redis
    @redis ||= Redis.new(url: ENV.fetch('REDIS_URL'))
  end
end
