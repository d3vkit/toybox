require 'rails_helper'

RSpec.describe Game, type: :model do
  describe "validations" do
    subject { build(:game) }

    it { should have_many(:boards).dependent(:destroy) }
    it { should validate_presence_of(:name) }
    it { should validate_uniqueness_of(:name) }
    it { should validate_presence_of(:description) }
  end
end
