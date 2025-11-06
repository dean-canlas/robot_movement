# frozen_string_literal: true

require_relative '../lib/grid'

RSpec.describe Grid do
  subject(:grid) { described_class.new }

  describe '#valid_position?' do
    context 'with valid positions' do
      it 'returns true for origin (0,0)' do
        expect(grid.valid_position?(0, 0)).to be true
      end

      it 'returns true for max position (5,5)' do
        expect(grid.valid_position?(5, 5)).to be true
      end

      it 'returns true for middle positions' do
        expect(grid.valid_position?(3, 3)).to be true
      end
    end

    context 'with invalid positions' do
      it 'returns false for negative x' do
        expect(grid.valid_position?(-1, 0)).to be false
      end

      it 'returns false for negative y' do
        expect(grid.valid_position?(0, -1)).to be false
      end

      it 'returns false for x beyond grid' do
        expect(grid.valid_position?(6, 0)).to be false
      end

      it 'returns false for y beyond grid' do
        expect(grid.valid_position?(0, 6)).to be false
      end

      it 'returns false for both coordinates beyond grid' do
        expect(grid.valid_position?(10, 10)).to be false
      end
    end
  end

  describe '#initialize' do
    it 'creates a 6x6 grid by default' do
      expect(grid.width).to eq 6
      expect(grid.height).to eq 6
    end

    it 'allows custom grid size' do
      custom_grid = described_class.new(width: 10, height: 8)
      expect(custom_grid.width).to eq 10
      expect(custom_grid.height).to eq 8
    end
  end
end
