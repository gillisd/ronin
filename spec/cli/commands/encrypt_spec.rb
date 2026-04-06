require 'spec_helper'
require 'ronin/cli/commands/encrypt'
require_relative 'man_page_example'

describe Ronin::CLI::Commands::Encrypt do
  include_examples "man_page"

  describe "#cipher" do
    let(:password) { 'test-password' }

    before { subject.options[:password] = password }

    context "when the --iv option is given" do
      let(:iv) { '0123456789abcdef' }

      before { subject.options[:iv] = iv }

      it "must pass the iv to Ronin::Support::Crypto::Cipher.new" do
        expect(Ronin::Support::Crypto::Cipher).to receive(:new).with(
          subject.options[:cipher],
          hash_including(iv: iv)
        ).and_call_original

        subject.cipher
      end
    end

    context "when the --padding option is given" do
      let(:padding) { 0 }

      before { subject.options[:padding] = padding }

      it "must pass the padding to Ronin::Support::Crypto::Cipher.new" do
        expect(Ronin::Support::Crypto::Cipher).to receive(:new).with(
          subject.options[:cipher],
          hash_including(padding: padding)
        ).and_call_original

        subject.cipher
      end
    end
  end
end
