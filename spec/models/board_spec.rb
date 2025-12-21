require 'rails_helper'

RSpec.describe Board, type: :model do
  describe "validations" do
    subject { FactoryBot.build(:board) }
    it { should belong_to(:game) }
    it { should have_many(:players).dependent(:destroy) }
    it { should have_many(:users).through(:players) }
    it { should have_many(:cards).dependent(:destroy) }
    it { should validate_presence_of(:name) }
    it { should validate_uniqueness_of(:name) }
  end
end
