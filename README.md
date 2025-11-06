# Robot Movement

Simulate a robot moving on a 6x6 grid. The robot can be placed, moved, and rotated while being prevented from falling off the grid.

## Requirements

- Ruby 3.4.7
- You can use any version manager of your choice

## Installation

1. Clone the repository or extract the files
2. Navigate to the project directory
3. Install dependencies:

```bash
bundle install
```

## Running the Application

### Interactive Mode

Run the Robot Movement interactively:
```bash
ruby robot_movement.rb
```

Then enter commands one at a time:
```
PLACE 0,0,E
MOVE
REPORT
Output: 1,0,E
```

## Running Tests

Execute the full test suite:
```bash
bundle exec rspec
```

Run with coverage and detailed output:
```bash
bundle exec rspec --format documentation
```

Run specific test file:
```bash
bundle exec rspec spec/robot_spec.rb
```

## Code Style Check

```bash
bundle exec rubocop
```

## Notes

1. Commands before the first valid PLACE are ignored
2. Commands that would move the robot off the grid are ignored
3. The robot can be re-placed at any time with another PLACE command
4. The grid origin (0,0) is at the south-west corner
