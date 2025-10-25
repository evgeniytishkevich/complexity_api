# frozen_string_literal: true

# Job to calculate complexity scores for a list of words asynchronously
class ComplexityScoreJob < ApplicationJob
  queue_as :default

  # Perform the job sequentially
  # Saves results and updates job status in Redis
  def perform(words, job_id)
    JobStatusService.set_status(job_id, 'in_progress')

    results = words.index_with do |word|
      process_word(word)
    end

    JobStatusService.set_status(job_id, 'completed', results)
  rescue StandardError => e
    Rails.logger.error("Job #{job_id} failed: #{e.message}")
    JobStatusService.set_status(job_id, 'failed', error: e.message)
  end

  private

  # Process a single word and return its complexity score
  # Returns 'error' if processing fails
  def process_word(word)
    WordComplexityCalculator.new(word).call
  rescue StandardError => e
    Rails.logger.error("Error processing '#{word}': #{e.message}")
    'error'
  end
end
