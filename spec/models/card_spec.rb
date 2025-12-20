require 'rails_helper'

RSpec.describe Card, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:content) }
    it { should validate_inclusion_of(:visible).in_array([ true, false ]) }
    it { should validate_presence_of(:order) }
    it { should belong_to(:board) }
    it { should validate_numericality_of(:order).only_integer.is_greater_than_or_equal_to(0) }
  end
end
