# frozen_string_literal: true

module Api
  module V1
    # Controller for handling complexity score jobs
    # POST /api/v1/complexity-score - create a new job
    # GET /api/v1/complexity-score/:id - retrieve job status and results
    class ComplexityScoresController < ApplicationController
      # POST /api/v1/complexity-score
      # Accepts a JSON array of words and creates an asynchronous job
      # Request example:
      # ["happy", "sad", "angry"]
      # Response example:
      # { "job_id": "abc123" }
      def create
        words = params[:_json] || []
        job_id = SecureRandom.uuid

        JobStatusService.set_status(job_id, 'pending')

        ComplexityScoreJob.perform_later(words, job_id)

        render json: { job_id: job_id }, status: :accepted
      end

      # GET /api/v1/complexity-score/:id
      # Returns the status and result of the job
      # Example response (in progress):
      # { "status": "in_progress" }
      # Example response (completed):
      # { "status": "completed", "result": { "happy": 3.5, "sad": 2.8, "angry": "3.2" } }
      def show
        job_id = params[:id]
        data = JobStatusService.get_status(job_id)

        if data.nil?
          render json: { error: 'Job not found' }, status: :not_found
        else
          render json: data
        end
      end
    end
  end
end
