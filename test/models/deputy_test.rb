require "test_helper"

class DeputyTest < ActiveSupport::TestCase
  test "should have many expenses" do
    deputy = Deputy.new(name: "Test Deputy", ideCadastro: 123, state: "CE")
    assert_respond_to deputy, :expenses
  end
end