require 'spec_helper'
require 'ronin/cli/commands/encrypt'
require_relative 'man_page_example'

describe Ronin::CLI::Commands::Encrypt do
  include_examples "man_page"

  describe "#cipher" do
    let(:password) { 'test-password' }

    before { subject.options[:password] = password }

    context "when the --auth-tag option is given" do
      let(:auth_tag) { 'abcdef0123456789' }

      before { subject.options[:auth_tag] = auth_tag }

      it "must pass the auth_tag to Ronin::Support::Crypto::Cipher.new" do
        expect(Ronin::Support::Crypto::Cipher).to receive(:new).with(
          subject.options[:cipher],
          hash_including(auth_tag: auth_tag)
        )

        subject.cipher
      end
    end
  end
end
