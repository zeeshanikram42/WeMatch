class SubmissionTopic < ApplicationRecord
  belongs_to :availability_submission
  belongs_to :topic
end