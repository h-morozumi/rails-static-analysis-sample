#!/bin/bash
# Script to run all static analysis tools

echo "======================================"
echo "Running Static Analysis Tools"
echo "======================================"
echo ""

# Set PATH
export PATH=$PATH:/home/runner/.local/share/gem/ruby/3.2.0/bin

# Change to project directory
cd "$(dirname "$0")"

echo "1. Running Brakeman (Security Scanner)..."
echo "--------------------------------------"
bundle exec brakeman -q
echo ""

echo "2. Running RuboCop (Style Checker)..."
echo "--------------------------------------"
bundle exec rubocop app/ --format simple
echo ""

echo "3. Running Reek (Code Smell Detector)..."
echo "--------------------------------------"
bundle exec reek app/
echo ""

echo "4. Running Rails Best Practices..."
echo "--------------------------------------"
bundle exec rails_best_practices .
echo ""

echo "5. Running RubyCritic (Code Quality)..."
echo "--------------------------------------"
bundle exec rubycritic app/services/ app/models/ app/controllers/ app/helpers/ --no-browser --format console
echo ""

echo "======================================"
echo "All Static Analysis Tools Completed"
echo "======================================"
