class Mention < ApplicationRecord
  belongs_to :skill
  belongs_to :transcript

  validates :sentiment, inclusion: { in: %w[positive negative] }
  validates :excerpt, :reasoning, presence: true
end
