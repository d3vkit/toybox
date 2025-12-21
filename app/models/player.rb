class Player < ApplicationRecord
  belongs_to :board
  belongs_to :user

  validates :host, inclusion: { in: [ true, false ] }
end
