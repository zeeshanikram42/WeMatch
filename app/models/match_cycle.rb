class MatchCycle < ApplicationRecord
  has_many :availability_submissions
  has_many :matches

  validates :starts_at, presence: true
  validates :ends_at, presence: true
end