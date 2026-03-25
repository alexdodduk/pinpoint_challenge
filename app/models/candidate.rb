class Candidate < ApplicationRecord
  has_many :interviews

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
