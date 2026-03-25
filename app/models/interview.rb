class Interview < ApplicationRecord
  belongs_to :role
  belongs_to :candidate
  has_one :transcript, dependent: :destroy
  accepts_nested_attributes_for :transcript

  validates :date, presence: true
end
