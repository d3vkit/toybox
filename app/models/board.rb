class Board < ApplicationRecord
  has_many :players, dependent: :destroy
  has_many :users, through: :players
  has_many :cards, dependent: :destroy

  validates :name, presence: true, uniqueness: true
end
