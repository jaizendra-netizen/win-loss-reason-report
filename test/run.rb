# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/win_loss_reason_report'

class WinLossReasonReportTest < Minitest::Test
  TEXT = "outcome,reason,amount\nlost,price,100\nlost,price,50\nlost,timing,10\nwon,fit,200\n"

  def test_counts_and_win_rate
    r = WinLossReasonReport.from_csv(TEXT)
    assert_equal [1, 3], [r.won, r.lost]
    assert_in_delta 0.25, r.win_rate
  end

  def test_lost_reason_order_and_amount
    l = WinLossReasonReport.from_csv(TEXT).lost_reasons
    assert_equal %w[price timing], l.map(&:reason)
    assert_equal 150.0, l.first.amount
    assert_in_delta 2 / 3.0, l.first.share
  end

  def test_blank_reason
    r = WinLossReasonReport.from_csv("outcome,reason,amount\nlost,,5\n")
    assert_equal '(no reason logged)', r.lost_reasons.first.reason
  end

  def test_bad_outcome
    assert_raises(ArgumentError) { WinLossReasonReport.from_csv("outcome,reason,amount\nopen,x,1\n") }
  end
end
