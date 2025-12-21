class Game < ApplicationRecord
  has_many :boards, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :published, inclusion: { in: [ true, false ] }
end
