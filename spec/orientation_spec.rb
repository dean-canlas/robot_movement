# frozen_string_literal: true

require_relative '../lib/orientation'

RSpec.describe Orientation do
  describe '.create' do
    it 'creates North orientation' do
      orientation = described_class.create(:N)
      expect(orientation).to be_a(North)
    end

    it 'creates East orientation' do
      orientation = described_class.create(:E)
      expect(orientation).to be_a(East)
    end

    it 'creates South orientation' do
      orientation = described_class.create(:S)
      expect(orientation).to be_a(South)
    end

    it 'creates West orientation' do
      orientation = described_class.create(:W)
      expect(orientation).to be_a(West)
    end

    it 'raises error for invalid direction' do
      expect { described_class.create(:X) }.to raise_error(ArgumentError)
    end
  end
end

RSpec.describe North do
  subject(:north) { described_class.new }

  describe '#delta' do
    it 'returns movement delta for north' do
      expect(north.delta).to eq([0, 1])
    end
  end

  describe '#turn_left' do
    it 'returns West orientation' do
      expect(north.turn_left).to be_a(West)
    end
  end

  describe '#turn_right' do
    it 'returns East orientation' do
      expect(north.turn_right).to be_a(East)
    end
  end

  describe '#to_sym' do
    it 'returns :N' do
      expect(north.to_sym).to eq(:N)
    end
  end
end

RSpec.describe East do
  subject(:east) { described_class.new }

  describe '#delta' do
    it 'returns movement delta for east' do
      expect(east.delta).to eq([1, 0])
    end
  end

  describe '#turn_left' do
    it 'returns North orientation' do
      expect(east.turn_left).to be_a(North)
    end
  end

  describe '#turn_right' do
    it 'returns South orientation' do
      expect(east.turn_right).to be_a(South)
    end
  end

  describe '#to_sym' do
    it 'returns :E' do
      expect(east.to_sym).to eq(:E)
    end
  end
end

RSpec.describe South do
  subject(:south) { described_class.new }

  describe '#delta' do
    it 'returns movement delta for south' do
      expect(south.delta).to eq([0, -1])
    end
  end

  describe '#turn_left' do
    it 'returns East orientation' do
      expect(south.turn_left).to be_a(East)
    end
  end

  describe '#turn_right' do
    it 'returns West orientation' do
      expect(south.turn_right).to be_a(West)
    end
  end

  describe '#to_sym' do
    it 'returns :S' do
      expect(south.to_sym).to eq(:S)
    end
  end
end

RSpec.describe West do
  subject(:west) { described_class.new }

  describe '#delta' do
    it 'returns movement delta for west' do
      expect(west.delta).to eq([-1, 0])
    end
  end

  describe '#turn_left' do
    it 'returns South orientation' do
      expect(west.turn_left).to be_a(South)
    end
  end

  describe '#turn_right' do
    it 'returns North orientation' do
      expect(west.turn_right).to be_a(North)
    end
  end

  describe '#to_sym' do
    it 'returns :W' do
      expect(west.to_sym).to eq(:W)
    end
  end
end
