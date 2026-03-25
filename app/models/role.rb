class Role < ApplicationRecord
  has_many :skills, dependent: :destroy
  has_many :interviews, dependent: :destroy

  validates :name, :location, :department, presence: true
end
