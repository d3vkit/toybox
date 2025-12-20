require 'rails_helper'

RSpec.describe Player, type: :model do
  it { should belong_to(:board) }
  it { should belong_to(:user) }

  it { should validate_inclusion_of(:host).in_array([ true, false ]) }
end
