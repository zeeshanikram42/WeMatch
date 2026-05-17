class Member < ApplicationRecord
  has_many :group_memberships, dependent: :destroy
  has_many :groups, through: :group_memberships

  has_many :availability_submissions, dependent: :destroy
  
  has_many :matches_as_one, class_name: 'Match', foreign_key: 'member_one_id', dependent: :destroy
  has_many :matches_as_two, class_name: 'Match', foreign_key: 'member_two_id', dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end


