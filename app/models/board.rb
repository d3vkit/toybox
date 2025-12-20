class Board < ApplicationRecord
  has_many :players, dependent: :destroy
  has_many :users, through: :players

  validates :name, presence: true, uniqueness: true
end
