class User < ApplicationRecord
  include Clearance::User

  has_many :players
  has_many :boards, through: :players
  validates :username, presence: true, uniqueness: true
end
