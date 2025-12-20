class Game < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :published, inclusion: { in: [ true, false ] }
end
