class Skill < ApplicationRecord
  belongs_to :role
  has_many :mentions, dependent: :destroy

  validates :description, presence: true
end
