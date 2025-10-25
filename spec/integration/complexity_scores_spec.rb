# frozen_string_literal: true

require 'swagger_helper'

RSpec.describe 'POST /api/v1/complexity-score', type: :request do
  path '/api/v1/complexity-score' do
    post 'Create a complexity score job' do
      tags 'ComplexityScores'
      consumes 'application/json'
      parameter name: :words, in: :body, schema: {
        type: :array,
        items: { type: :string }
      }

      response '202', 'job created' do
        schema type: :object, properties: {
          job_id: { type: :string }
        }, required: ['job_id']

        let(:words) { %w[happy sad] }
        run_test!
      end
    end
  end
end

RSpec.describe 'GET /api/v1/complexity-score/:id', type: :request do
  path '/api/v1/complexity-score/{id}' do
    get 'Retrieve job status and result' do
      tags 'ComplexityScores'
      produces 'application/json'
      parameter name: :id, in: :path, type: :string

      response '200', 'job found' do
        schema type: :object, properties: {
          status: { type: :string },
          result: { type: :object, additionalProperties: { type: :object } }
        }

        let(:id) { 'some-job-id' }
        run_test!
      end

      response '404', 'job not found' do
        let(:id) { 'nonexistent-id' }
        run_test!
      end
    end
  end
end
