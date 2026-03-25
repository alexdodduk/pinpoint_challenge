class Skill < ApplicationRecord
  belongs_to :role

  validates :description, presence: true
end
