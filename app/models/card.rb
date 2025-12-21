class Card < ApplicationRecord
  belongs_to :board

  validates :content, presence: true
  validates :visible, inclusion: { in: [ true, false ] }
  validates :order, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
