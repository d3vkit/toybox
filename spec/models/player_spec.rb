require 'rails_helper'

RSpec.describe Player, type: :model do
  describe "validations" do
    subject { FactoryBot.build(:player) }
    it { should belong_to(:board) }
    it { should belong_to(:user) }
  end
end
