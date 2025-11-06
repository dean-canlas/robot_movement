# frozen_string_literal: true

require_relative '../lib/robot'

RSpec.describe Robot do
  let(:grid) { Grid.new }
  subject(:robot) { described_class.new(grid) }

  describe '#initialize' do
    it 'starts unplaced' do
      expect(robot.placed?).to be false
    end
  end

  describe '#place' do
    context 'with valid position' do
      it 'places robot at specified position' do
        expect(robot.place(1, 2, :N)).to be true
        expect(robot.x).to eq 1
        expect(robot.y).to eq 2
        expect(robot.orientation.to_sym).to eq :N
      end

      it 'marks robot as placed' do
        robot.place(0, 0, :E)
        expect(robot.placed?).to be true
      end
    end

    context 'with invalid position' do
      it 'rejects negative coordinates' do
        expect(robot.place(-1, 0, :N)).to be false
        expect(robot.placed?).to be false
      end

      it 'rejects coordinates beyond grid' do
        expect(robot.place(6, 6, :N)).to be false
        expect(robot.placed?).to be false
      end
    end

    context 'when replacing robot' do
      it 'allows re-placement' do
        robot.place(0, 0, :N)
        expect(robot.place(3, 3, :E)).to be true
        expect(robot.x).to eq 3
        expect(robot.y).to eq 3
      end
    end
  end

  describe '#move!' do
    context 'when not placed' do
      it 'returns false' do
        expect(robot.move!).to be false
      end
    end

    context 'when placed' do
      before { robot.place(2, 2, :N) }

      it 'moves north correctly' do
        expect(robot.move!).to be true
        expect(robot.y).to eq 3
      end

      it 'moves east correctly' do
        robot.place(2, 2, :E)
        expect(robot.move!).to be true
        expect(robot.x).to eq 3
      end

      it 'moves south correctly' do
        robot.place(2, 2, :S)
        expect(robot.move!).to be true
        expect(robot.y).to eq 1
      end

      it 'moves west correctly' do
        robot.place(2, 2, :W)
        expect(robot.move!).to be true
        expect(robot.x).to eq 1
      end
    end

    context 'at grid boundaries' do
      it 'prevents moving off north edge' do
        robot.place(0, 5, :N)
        expect(robot.move!).to be false
        expect(robot.y).to eq 5
      end

      it 'prevents moving off east edge' do
        robot.place(5, 0, :E)
        expect(robot.move!).to be false
        expect(robot.x).to eq 5
      end

      it 'prevents moving off south edge' do
        robot.place(0, 0, :S)
        expect(robot.move!).to be false
        expect(robot.y).to eq 0
      end

      it 'prevents moving off west edge' do
        robot.place(0, 0, :W)
        expect(robot.move!).to be false
        expect(robot.x).to eq 0
      end
    end
  end

  describe '#left!' do
    context 'when not placed' do
      it 'returns false' do
        expect(robot.left!).to be false
      end
    end

    context 'when placed' do
      before { robot.place(0, 0, :N) }

      it 'turns from North to West' do
        robot.left!
        expect(robot.orientation.to_sym).to eq :W
      end

      it 'turns from West to South' do
        robot.place(0, 0, :W)
        robot.left!
        expect(robot.orientation.to_sym).to eq :S
      end

      it 'completes full rotation' do
        4.times { robot.left! }
        expect(robot.orientation.to_sym).to eq :N
      end
    end
  end

  describe '#right!' do
    context 'when not placed' do
      it 'returns false' do
        expect(robot.right!).to be false
      end
    end

    context 'when placed' do
      before { robot.place(0, 0, :N) }

      it 'turns from North to East' do
        robot.right!
        expect(robot.orientation.to_sym).to eq :E
      end

      it 'turns from East to South' do
        robot.place(0, 0, :E)
        robot.right!
        expect(robot.orientation.to_sym).to eq :S
      end

      it 'completes full rotation' do
        4.times { robot.right! }
        expect(robot.orientation.to_sym).to eq :N
      end
    end
  end

  describe '#report' do
    context 'when not placed' do
      it 'returns nil' do
        expect(robot.report).to be_nil
      end
    end

    context 'when placed' do
      it 'reports current position and orientation' do
        robot.place(1, 2, :E)
        expect(robot.report).to eq '1,2,E'
      end
    end
  end
end
