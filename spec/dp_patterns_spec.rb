# frozen_string_literal: true

require "spec_helper"

RSpec.describe DpPatterns do
  subject(:dp) { described_class.new }

  # ── 1D DP: Fibonacci ──

  describe "#fibonacci" do
    it "returns 0 for n=0" do
      expect(dp.fibonacci(0)).to eq(0)
    end

    it "returns 1 for n=1" do
      expect(dp.fibonacci(1)).to eq(1)
    end

    it "returns 55 for n=10" do
      expect(dp.fibonacci(10)).to eq(55)
    end

    it "returns 6765 for n=20" do
      expect(dp.fibonacci(20)).to eq(6765)
    end

    it "raises ArgumentError for negative n" do
      expect { dp.fibonacci(-1) }.to raise_error(ArgumentError)
    end
  end

  # ── 1D DP: Climbing Stairs ──

  describe "#climbing_stairs" do
    it "returns 1 for 0 stairs (one way: do nothing)" do
      expect(dp.climbing_stairs(0)).to eq(1)
    end

    it "returns 1 for 1 stair" do
      expect(dp.climbing_stairs(1)).to eq(1)
    end

    it "returns 3 for 3 stairs" do
      expect(dp.climbing_stairs(3)).to eq(3)
    end

    it "returns 8 for 5 stairs" do
      expect(dp.climbing_stairs(5)).to eq(8)
    end

    it "raises ArgumentError for negative n" do
      expect { dp.climbing_stairs(-1) }.to raise_error(ArgumentError)
    end
  end

  # ── 1D DP: Coin Change ──

  describe "#coin_change" do
    it "returns 2 for [1, 5, 10, 25] with amount 30" do
      expect(dp.coin_change([1, 5, 10, 25], 30)).to eq(2)
    end

    it "returns -1 when amount cannot be made" do
      expect(dp.coin_change([2], 3)).to eq(-1)
    end

    it "returns 0 for amount 0" do
      expect(dp.coin_change([1, 5], 0)).to eq(0)
    end

    it "returns 2 for [1, 3, 4] with amount 6 (3+3, not 4+1+1)" do
      expect(dp.coin_change([1, 3, 4], 6)).to eq(2)
    end

    it "raises ArgumentError for negative amount" do
      expect { dp.coin_change([1], -1) }.to raise_error(ArgumentError)
    end

    it "raises ArgumentError for empty coins" do
      expect { dp.coin_change([], 5) }.to raise_error(ArgumentError)
    end
  end

  # ── 1D DP: Longest Increasing Subsequence ──

  describe "#longest_increasing_subsequence" do
    it "returns 4 for [10, 9, 2, 5, 3, 7, 101, 18]" do
      expect(dp.longest_increasing_subsequence([10, 9, 2, 5, 3, 7, 101, 18])).to eq(4)
    end

    it "returns 4 for [0, 1, 0, 3, 2, 3]" do
      expect(dp.longest_increasing_subsequence([0, 1, 0, 3, 2, 3])).to eq(4)
    end

    it "returns 1 for all-equal elements" do
      expect(dp.longest_increasing_subsequence([7, 7, 7, 7])).to eq(1)
    end

    it "returns 0 for empty array" do
      expect(dp.longest_increasing_subsequence([])).to eq(0)
    end

    it "returns n for already sorted array of length n" do
      expect(dp.longest_increasing_subsequence([1, 2, 3, 4, 5])).to eq(5)
    end
  end

  # ── 2D DP: Edit Distance ──

  describe "#edit_distance" do
    it "returns 3 for kitten -> sitting" do
      expect(dp.edit_distance("kitten", "sitting")).to eq(3)
    end

    it "returns 0 for identical strings" do
      expect(dp.edit_distance("abc", "abc")).to eq(0)
    end

    it "returns length of word2 when word1 is empty" do
      expect(dp.edit_distance("", "abc")).to eq(3)
    end

    it "returns length of word1 when word2 is empty" do
      expect(dp.edit_distance("abc", "")).to eq(3)
    end

    it "returns 1 for single character difference" do
      expect(dp.edit_distance("cat", "bat")).to eq(1)
    end
  end

  # ── 2D DP: Longest Common Subsequence ──

  describe "#longest_common_subsequence" do
    it "returns 3 for abcde and ace" do
      expect(dp.longest_common_subsequence("abcde", "ace")).to eq(3)
    end

    it "returns 0 for strings with no common characters" do
      expect(dp.longest_common_subsequence("abc", "def")).to eq(0)
    end

    it "returns 5 for abcba and abcbcba" do
      expect(dp.longest_common_subsequence("abcba", "abcbcba")).to eq(5)
    end

    it "returns 0 when either string is empty" do
      expect(dp.longest_common_subsequence("", "abc")).to eq(0)
    end

    it "returns full length for identical strings" do
      expect(dp.longest_common_subsequence("hello", "hello")).to eq(5)
    end
  end

  # ── 2D DP: Matrix Chain Multiplication ──

  describe "#matrix_chain_multiplication" do
    it "returns 4500 for [10, 30, 5, 60]" do
      expect(dp.matrix_chain_multiplication([10, 30, 5, 60])).to eq(4500)
    end

    it "returns 26000 for [40, 20, 30, 10, 30]" do
      expect(dp.matrix_chain_multiplication([40, 20, 30, 10, 30])).to eq(26000)
    end

    it "returns 0 for a single matrix" do
      expect(dp.matrix_chain_multiplication([10, 20])).to eq(0)
    end

    it "raises ArgumentError for fewer than 2 dimensions" do
      expect { dp.matrix_chain_multiplication([10]) }.to raise_error(ArgumentError)
    end
  end

  # ── 2D DP: Unique Paths ──

  describe "#unique_paths" do
    it "returns 28 for 3x7 grid" do
      expect(dp.unique_paths(3, 7)).to eq(28)
    end

    it "returns 3 for 3x2 grid" do
      expect(dp.unique_paths(3, 2)).to eq(3)
    end

    it "returns 1 for 1x1 grid" do
      expect(dp.unique_paths(1, 1)).to eq(1)
    end

    it "returns 1 for single row" do
      expect(dp.unique_paths(1, 10)).to eq(1)
    end

    it "raises ArgumentError for non-positive dimensions" do
      expect { dp.unique_paths(0, 5) }.to raise_error(ArgumentError)
    end
  end

  # ── Knapsack: 0/1 ──

  describe "#knapsack_01" do
    it "returns optimal selection for basic case" do
      result = dp.knapsack_01([1, 3, 4, 5], [1, 4, 5, 7], 7)
      expect(result[:max_value]).to eq(9)
      # Items 1 (w=3,v=4) and 2 (w=4,v=5) -> total weight 7, value 9
      expect(result[:items_taken].sort).to eq([1, 2])
    end

    it "returns 0 for zero capacity" do
      result = dp.knapsack_01([1, 2, 3], [10, 20, 30], 0)
      expect(result[:max_value]).to eq(0)
      expect(result[:items_taken]).to be_empty
    end

    it "takes all items if capacity allows" do
      result = dp.knapsack_01([1, 2, 3], [10, 20, 30], 100)
      expect(result[:max_value]).to eq(60)
      expect(result[:items_taken].sort).to eq([0, 1, 2])
    end

    it "raises ArgumentError for mismatched array lengths" do
      expect { dp.knapsack_01([1, 2], [10], 5) }.to raise_error(ArgumentError)
    end

    it "raises ArgumentError for negative capacity" do
      expect { dp.knapsack_01([1], [10], -1) }.to raise_error(ArgumentError)
    end
  end

  # ── Knapsack: Unbounded ──

  describe "#unbounded_knapsack" do
    it "maximizes value with repeated items" do
      result = dp.unbounded_knapsack([2, 3, 4], [3, 4, 5], 7)
      expect(result[:max_value]).to eq(10)
      # Optimal: item 0 (w=2,v=3) x2 + item 1 (w=3,v=4) x1 = w=7, v=10
      total_weight = result[:item_counts].sum { |idx, count| [2, 3, 4][idx] * count }
      expect(total_weight).to be <= 7
    end

    it "returns 0 for zero capacity" do
      result = dp.unbounded_knapsack([1, 2], [5, 10], 0)
      expect(result[:max_value]).to eq(0)
    end

    it "uses single item repeatedly when optimal" do
      result = dp.unbounded_knapsack([3, 5], [10, 15], 15)
      expect(result[:max_value]).to eq(50)
      # Item 0 (w=3,v=10) x5 = w=15, v=50 beats item 1 (w=5,v=15) x3 = w=15, v=45
    end

    it "raises ArgumentError for mismatched array lengths" do
      expect { dp.unbounded_knapsack([1], [10, 20], 5) }.to raise_error(ArgumentError)
    end
  end

  # ── Knapsack: Subset Sum ──

  describe "#subset_sum" do
    it "returns true when a subset sums to target" do
      expect(dp.subset_sum([3, 34, 4, 12, 5, 2], 9)).to be true
    end

    it "returns false when no subset sums to target" do
      expect(dp.subset_sum([3, 34, 4, 12, 5, 2], 30)).to be false
    end

    it "returns true for target 0 (empty subset)" do
      expect(dp.subset_sum([], 0)).to be true
    end

    it "returns false for empty array with positive target" do
      expect(dp.subset_sum([], 1)).to be false
    end

    it "returns true when single element equals target" do
      expect(dp.subset_sum([7], 7)).to be true
    end
  end

  # ── Knapsack: Partition Equal Subset ──

  describe "#partition_equal_subset" do
    it "returns true for [1, 5, 11, 5]" do
      expect(dp.partition_equal_subset([1, 5, 11, 5])).to be true
    end

    it "returns false for [1, 2, 3, 5]" do
      expect(dp.partition_equal_subset([1, 2, 3, 5])).to be false
    end

    it "returns true for [1, 1]" do
      expect(dp.partition_equal_subset([1, 1])).to be true
    end

    it "returns false for odd total sum" do
      expect(dp.partition_equal_subset([1, 2, 4])).to be false
    end

    it "returns true for empty array (both subsets empty)" do
      expect(dp.partition_equal_subset([])).to be true
    end
  end
end
