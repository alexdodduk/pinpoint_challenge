class Transcript < ApplicationRecord
  belongs_to :interview
  has_many :mentions, dependent: :destroy

  validates :body, presence: true
end
