class Group < ApplicationRecord
  has_many :group_memberships
  has_many :members, through: :group_memberships

  has_many :availability_submissions
  has_many :matches

  validates :name, presence: true
end