# frozen_string_literal: true

# DP Pattern Catalog
#
# Solve 12 dynamic programming problems across 3 patterns:
#   - 1D DP: fibonacci, climbing_stairs, coin_change, longest_increasing_subsequence
#   - 2D DP: edit_distance, longest_common_subsequence, matrix_chain_multiplication, unique_paths
#   - Knapsack: knapsack_01, unbounded_knapsack, subset_sum, partition_equal_subset
#
# Each method uses bottom-up tabulation. Implement in the order listed above.
#
# Hint: Start with fibonacci (simplest 1D), then climbing_stairs, then coin_change.
# Move to 2D after all 1D problems are done. Save knapsack for last.

class DpPatterns
  # ── 1D DP ──

  # Compute the nth Fibonacci number (0-indexed).
  # F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2)
  #
  # @param n [Integer] non-negative index
  # @return [Integer] the nth Fibonacci number
  # @raise [ArgumentError] if n is negative
  #
  # Examples:
  #   fibonacci(0)  => 0
  #   fibonacci(10) => 55
  #   fibonacci(20) => 6765
  def fibonacci(n)
    raise NotImplementedError, "Implement fibonacci"
  end

  # Count the number of ways to climb n stairs, taking 1 or 2 steps at a time.
  #
  # @param n [Integer] number of stairs (non-negative)
  # @return [Integer] number of distinct ways
  # @raise [ArgumentError] if n is negative
  #
  # Examples:
  #   climbing_stairs(0) => 1
  #   climbing_stairs(3) => 3  (1+1+1, 1+2, 2+1)
  #   climbing_stairs(5) => 8
  def climbing_stairs(n)
    raise NotImplementedError, "Implement climbing_stairs"
  end

  # Find the minimum number of coins needed to make the given amount.
  # Return -1 if the amount cannot be made with the given denominations.
  #
  # @param coins [Array<Integer>] available denominations (positive)
  # @param amount [Integer] target amount (non-negative)
  # @return [Integer] minimum coins needed, or -1 if impossible
  # @raise [ArgumentError] if amount is negative or coins is empty
  #
  # Examples:
  #   coin_change([1, 5, 10, 25], 30) => 2  (25 + 5)
  #   coin_change([2], 3)              => -1
  #   coin_change([1, 3, 4], 6)        => 2  (3 + 3)
  def coin_change(coins, amount)
    raise NotImplementedError, "Implement coin_change"
  end

  # Find the length of the longest strictly increasing subsequence.
  #
  # @param nums [Array<Integer>] input array
  # @return [Integer] length of LIS
  #
  # Examples:
  #   longest_increasing_subsequence([10, 9, 2, 5, 3, 7, 101, 18]) => 4  (2,5,7,101 or 2,3,7,101)
  #   longest_increasing_subsequence([0, 1, 0, 3, 2, 3])            => 4
  #   longest_increasing_subsequence([7, 7, 7, 7])                   => 1
  def longest_increasing_subsequence(nums)
    raise NotImplementedError, "Implement longest_increasing_subsequence"
  end

  # ── 2D DP ──

  # Compute the minimum edit distance (Levenshtein distance) between two strings.
  # Operations: insert, delete, replace — each costs 1.
  #
  # @param word1 [String]
  # @param word2 [String]
  # @return [Integer] minimum number of operations
  #
  # Examples:
  #   edit_distance("kitten", "sitting") => 3
  #   edit_distance("", "abc")           => 3
  #   edit_distance("abc", "abc")        => 0
  def edit_distance(word1, word2)
    raise NotImplementedError, "Implement edit_distance"
  end

  # Find the length of the longest common subsequence of two strings.
  #
  # @param text1 [String]
  # @param text2 [String]
  # @return [Integer] length of LCS
  #
  # Examples:
  #   longest_common_subsequence("abcde", "ace")   => 3  ("ace")
  #   longest_common_subsequence("abc", "def")     => 0
  #   longest_common_subsequence("abcba", "abcbcba") => 5
  def longest_common_subsequence(text1, text2)
    raise NotImplementedError, "Implement longest_common_subsequence"
  end

  # Find the minimum number of scalar multiplications needed to multiply a chain of matrices.
  # Given dimensions [d0, d1, d2, ..., dn], matrix i has dimensions d(i-1) x d(i).
  #
  # @param dimensions [Array<Integer>] matrix dimensions (length n+1 for n matrices)
  # @return [Integer] minimum scalar multiplications
  # @raise [ArgumentError] if fewer than 2 dimensions
  #
  # Examples:
  #   matrix_chain_multiplication([10, 30, 5, 60]) => 4500
  #   matrix_chain_multiplication([40, 20, 30, 10, 30]) => 26000
  #   matrix_chain_multiplication([10, 20]) => 0  (single matrix, no multiplication)
  def matrix_chain_multiplication(dimensions)
    raise NotImplementedError, "Implement matrix_chain_multiplication"
  end

  # Count the number of unique paths from top-left to bottom-right of an m x n grid.
  # You can only move right or down.
  #
  # @param rows [Integer] number of rows (positive)
  # @param cols [Integer] number of columns (positive)
  # @return [Integer] number of unique paths
  # @raise [ArgumentError] if rows or cols is not positive
  #
  # Examples:
  #   unique_paths(3, 7) => 28
  #   unique_paths(3, 2) => 3
  #   unique_paths(1, 1) => 1
  def unique_paths(rows, cols)
    raise NotImplementedError, "Implement unique_paths"
  end

  # ── Knapsack ──

  # 0/1 Knapsack: maximize value without exceeding capacity.
  # Each item can be taken at most once.
  #
  # @param weights [Array<Integer>] item weights
  # @param values [Array<Integer>] item values
  # @param capacity [Integer] maximum weight capacity
  # @return [Hash] { max_value:, items_taken: [indices] }
  # @raise [ArgumentError] if weights and values have different lengths or capacity is negative
  #
  # Examples:
  #   knapsack_01([1, 3, 4, 5], [1, 4, 5, 7], 7) => { max_value: 9, items_taken: [1, 2] }
  def knapsack_01(weights, values, capacity)
    raise NotImplementedError, "Implement knapsack_01"
  end

  # Unbounded Knapsack: maximize value, items can be taken unlimited times.
  #
  # @param weights [Array<Integer>] item weights
  # @param values [Array<Integer>] item values
  # @param capacity [Integer] maximum weight capacity
  # @return [Hash] { max_value:, item_counts: { index => count } }
  # @raise [ArgumentError] if weights and values have different lengths or capacity is negative
  #
  # Examples:
  #   unbounded_knapsack([2, 3, 4], [3, 4, 5], 7) => { max_value: 10, item_counts: { 0 => 2, 2 => ... } }
  def unbounded_knapsack(weights, values, capacity)
    raise NotImplementedError, "Implement unbounded_knapsack"
  end

  # Determine if a subset of nums can sum to the target.
  #
  # @param nums [Array<Integer>] non-negative integers
  # @param target [Integer] target sum (non-negative)
  # @return [Boolean] true if a subset sums to target
  #
  # Examples:
  #   subset_sum([3, 34, 4, 12, 5, 2], 9) => true   (4 + 5)
  #   subset_sum([3, 34, 4, 12, 5, 2], 30) => false
  #   subset_sum([], 0) => true
  def subset_sum(nums, target)
    raise NotImplementedError, "Implement subset_sum"
  end

  # Determine if the array can be partitioned into two subsets with equal sum.
  #
  # @param nums [Array<Integer>] positive integers
  # @return [Boolean] true if equal partition exists
  #
  # Examples:
  #   partition_equal_subset([1, 5, 11, 5]) => true   (1+5+5 = 11)
  #   partition_equal_subset([1, 2, 3, 5])  => false
  #   partition_equal_subset([1, 1])         => true
  def partition_equal_subset(nums)
    raise NotImplementedError, "Implement partition_equal_subset"
  end
end
