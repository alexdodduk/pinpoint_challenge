class Transcript < ApplicationRecord
  belongs_to :interview

  validates :body, presence: true
end
