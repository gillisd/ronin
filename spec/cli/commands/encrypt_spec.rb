require 'spec_helper'
require 'ronin/cli/commands/encrypt'
require_relative 'man_page_example'

require 'stringio'

describe Ronin::CLI::Commands::Encrypt do
  include_examples "man_page"

  describe "#process_input" do
    let(:password)  { 'test-password' }
    let(:plaintext) { 'hello world' }
    let(:input)     { StringIO.new(plaintext) }

    before do
      subject.options[:password] = password
    end

    it "must encrypt the input and write to stdout" do
      encrypted = StringIO.new(String.new, 'w+b')

      allow(subject).to receive(:stdout).and_return(encrypted)

      subject.process_input(input)

      encrypted.rewind
      expect(encrypted.string).to_not be_empty
      expect(encrypted.string).to_not eq(plaintext)
    end

    it "must pass options[:block_size] to cipher.stream" do
      cipher = double('cipher')
      expect(cipher).to receive(:stream).with(
        input,
        block_size: subject.options[:block_size],
        output:     anything
      )
      allow(subject).to receive(:cipher).and_return(cipher)

      subject.process_input(input)
    end
  end
end
