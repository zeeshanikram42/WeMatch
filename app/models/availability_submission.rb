# app/models/availability_submission.rb
class AvailabilitySubmission < ApplicationRecord
  belongs_to :member
  belongs_to :group
  belongs_to :match_cycle

  has_many :submission_topics, dependent: :destroy
  has_many :topics, through: :submission_topics

  validates :available_from, :available_until, presence: true
  validate :available_from_before_available_until

  private

  def available_from_before_available_until
    return if available_from.blank? || available_until.blank?
    if available_from >= available_until
      errors.add(:available_from, "must be before available until")
    end
  end
end