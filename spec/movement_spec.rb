# frozen_string_literal: true

require_relative '../lib/movement'

RSpec.describe Movement do
  subject(:movement) { described_class.new }

  describe '#execute' do
    context 'with PLACE command' do
      it 'places robot at valid position' do
        movement.execute('PLACE 0,0,N')
        expect(movement.execute('REPORT')).to eq '0,0,N'
      end

      it 'handles spaces in PLACE command' do
        movement.execute('PLACE 1, 2, E')
        expect(movement.execute('REPORT')).to eq '1,2,E'
      end

      it 'ignores invalid PLACE commands' do
        movement.execute('PLACE 10,10,N')
        expect(movement.execute('REPORT')).to be_nil
      end
    end

    context 'with MOVE command' do
      it 'moves robot forward' do
        movement.execute('PLACE 0,0,E')
        movement.execute('MOVE')
        expect(movement.execute('REPORT')).to eq '1,0,E'
      end

      it 'ignores MOVE before placement' do
        movement.execute('MOVE')
        expect(movement.execute('REPORT')).to be_nil
      end
    end

    context 'with LEFT command' do
      it 'turns robot left' do
        movement.execute('PLACE 0,0,N')
        movement.execute('LEFT')
        expect(movement.execute('REPORT')).to eq '0,0,W'
      end
    end

    context 'with RIGHT command' do
      it 'turns robot right' do
        movement.execute('PLACE 0,0,N')
        movement.execute('RIGHT')
        expect(movement.execute('REPORT')).to eq '0,0,E'
      end
    end

    context 'with REPORT command' do
      it 'returns current position when placed' do
        movement.execute('PLACE 3,4,S')
        expect(movement.execute('REPORT')).to eq '3,4,S'
      end

      it 'returns nil when not placed' do
        expect(movement.execute('REPORT')).to be_nil
      end
    end

    context 'with invalid commands' do
      it 'ignores malformed commands' do
        movement.execute('INVALID')
        movement.execute('PLACE 0,0,N')
        expect(movement.execute('REPORT')).to eq '0,0,N'
      end

      it 'ignores commands before first valid PLACE' do
        movement.execute('MOVE')
        movement.execute('LEFT')
        movement.execute('RIGHT')
        expect(movement.execute('REPORT')).to be_nil
      end
    end

    context 'with case insensitivity' do
      it 'handles lowercase commands' do
        movement.execute('place 1,1,n')
        movement.execute('move')
        expect(movement.execute('report')).to eq '1,2,N'
      end
    end
  end

  describe '#process_commands' do
    it 'processes example 1 correctly' do
      commands = ['PLACE 0,0,E', 'MOVE', 'REPORT']
      outputs = movement.process_commands(commands)
      expect(outputs).to eq ['1,0,E']
    end

    it 'processes example 2 correctly' do
      commands = ['PLACE 0,0,N', 'MOVE', 'MOVE', 'RIGHT', 'MOVE', 'REPORT']
      outputs = movement.process_commands(commands)
      expect(outputs).to eq ['1,2,E']
    end

    it 'handles multiple REPORT commands' do
      commands = ['PLACE 0,0,N', 'REPORT', 'MOVE', 'REPORT']
      outputs = movement.process_commands(commands)
      expect(outputs).to eq ['0,0,N', '0,1,N']
    end
  end

  describe 'edge cases' do
    it 'prevents falling off north edge' do
      movement.execute('PLACE 0,5,N')
      movement.execute('MOVE')
      expect(movement.execute('REPORT')).to eq '0,5,N'
    end

    it 'prevents falling off east edge' do
      movement.execute('PLACE 5,0,E')
      movement.execute('MOVE')
      expect(movement.execute('REPORT')).to eq '5,0,E'
    end

    it 'allows re-placement' do
      movement.execute('PLACE 0,0,N')
      movement.execute('PLACE 3,3,E')
      expect(movement.execute('REPORT')).to eq '3,3,E'
    end

    it 'handles complex movement sequence' do
      movement.execute('PLACE 1,2,E')
      movement.execute('MOVE')
      movement.execute('MOVE')
      movement.execute('LEFT')
      movement.execute('MOVE')
      expect(movement.execute('REPORT')).to eq '3,3,N'
    end
  end
end
