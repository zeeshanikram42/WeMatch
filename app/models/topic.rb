class Topic < ApplicationRecord
  has_many :submission_topics

  has_many :availability_submissions,
           through: :submission_topics

  validates :name, presence: true
end