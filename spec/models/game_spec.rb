require 'rails_helper'

RSpec.describe Game, type: :model do
  it { should validate_presence_of(:name) }
  # TODO: Fix uniqueness validation test
  # it { should validate_uniqueness_of(:name) }
  it { should validate_presence_of(:description) }
  it { should validate_inclusion_of(:published).in_array([ true, false ]) }
end
