require "test_helper"

class MatchCyclesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @match_cycle = match_cycles(:one)
  end

  test "should get index" do
    get match_cycles_url
    assert_response :success
  end

  test "should get new" do
    get new_match_cycle_url
    assert_response :success
  end

  test "should create match_cycle" do
    assert_difference("MatchCycle.count") do
      post match_cycles_url, params: { match_cycle: {} }
    end

    assert_redirected_to match_cycle_url(MatchCycle.last)
  end

  test "should show match_cycle" do
    get match_cycle_url(@match_cycle)
    assert_response :success
  end

  test "should get edit" do
    get edit_match_cycle_url(@match_cycle)
    assert_response :success
  end

  test "should update match_cycle" do
    patch match_cycle_url(@match_cycle), params: { match_cycle: {} }
    assert_redirected_to match_cycle_url(@match_cycle)
  end

  test "should destroy match_cycle" do
    assert_difference("MatchCycle.count", -1) do
      delete match_cycle_url(@match_cycle)
    end

    assert_redirected_to match_cycles_url
  end
end
