require "test_helper"

class SourceTest < ActiveSupport::TestCase
  test "should be valid with a name" do
    source = Source.new(name: "Sólides")

    assert source.valid?
  end

  test "should require a name" do
    source = Source.new(name: nil)

    assert_not source.valid?
  end

  test "should be active by default" do
    source = Source.new(name: "Sólides")

    assert_equal true, source.active
  end
end
