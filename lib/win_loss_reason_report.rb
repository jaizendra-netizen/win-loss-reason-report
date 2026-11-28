# frozen_string_literal: true

require 'csv'

# Count why deals were won or lost and show the share of each reason.
module WinLossReasonReport
  Line = Struct.new(:reason, :count, :share, :amount, keyword_init: true)
  Result = Struct.new(:won, :lost, :win_rate, :lost_reasons, :won_reasons, keyword_init: true)

  def self.tally(rows)
    total = rows.size
    rows.group_by { |r| r[:reason] }.map do |reason, rs|
      Line.new(reason: reason, count: rs.size, share: total.zero? ? 0.0 : rs.size.fdiv(total), amount: rs.sum { |r| r[:amount] })
    end.sort_by { |l| [-l.count, l.reason] }
  end

  def self.from_csv(text)
    rows = CSV.parse(text, headers: true).map do |r|
      outcome = r['outcome'].to_s.strip.downcase
      raise ArgumentError, "outcome must be won or lost, got #{outcome.inspect}" unless %w[won lost].include?(outcome)

      amt = Float(r['amount'].to_s.strip.empty? ? '0' : r['amount'].to_s.strip)
      { outcome: outcome, reason: r['reason'].to_s.strip.then { |x| x.empty? ? '(no reason logged)' : x }, amount: amt }
    end
    won = rows.select { |r| r[:outcome] == 'won' }
    lost = rows.select { |r| r[:outcome] == 'lost' }
    closed = rows.size
    Result.new(won: won.size, lost: lost.size, win_rate: closed.zero? ? 0.0 : won.size.fdiv(closed),
               lost_reasons: tally(lost), won_reasons: tally(won))
  end

  def self.render(res)
    out = +format("closed deals: %d won, %d lost, win rate %.1f%%\n", res.won, res.lost, res.win_rate * 100)
    { 'why we lost' => res.lost_reasons, 'why we won' => res.won_reasons }.each do |title, lines|
      out << "\n#{title}\n"
      out << "  (none)\n" if lines.empty?
      lines.each { |l| out << format("  %-26s %3d  %5.1f%%  %10.0f\n", l.reason, l.count, l.share * 100, l.amount) }
    end
    out
  end
end
