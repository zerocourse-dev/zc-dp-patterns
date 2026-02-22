# DP Pattern Catalog

A ZeroCourse project for Course 4.1: Dynamic Programming (Weeks 1-4).

## What You'll Build

Implement 12 dynamic programming problems across 3 patterns, using bottom-up tabulation:

### 1D DP

| Method | Description |
|--------|-------------|
| `fibonacci(n)` | Nth Fibonacci number (0-indexed) |
| `climbing_stairs(n)` | Number of ways to climb n stairs (1 or 2 steps) |
| `coin_change(coins, amount)` | Minimum coins to make amount, or -1 |
| `longest_increasing_subsequence(nums)` | Length of longest strictly increasing subsequence |

### 2D DP

| Method | Description |
|--------|-------------|
| `edit_distance(word1, word2)` | Minimum insert/delete/replace operations |
| `longest_common_subsequence(text1, text2)` | Length of LCS |
| `matrix_chain_multiplication(dimensions)` | Minimum scalar multiplications |
| `unique_paths(rows, cols)` | Unique paths in grid (right/down only) |

### Knapsack

| Method | Description |
|--------|-------------|
| `knapsack_01(weights, values, capacity)` | Max value (each item at most once) |
| `unbounded_knapsack(weights, values, capacity)` | Max value (unlimited item copies) |
| `subset_sum(nums, target)` | Can a subset sum to target? |
| `partition_equal_subset(nums)` | Can array be split into two equal-sum subsets? |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/dp_patterns.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `fibonacci` — it's the simplest DP pattern.
- `climbing_stairs` is structurally identical to fibonacci (just different base cases).
- `coin_change` introduces the "minimum" optimization pattern.
- For 2D DP, draw the table on paper first — visualize how cells depend on each other.
- `knapsack_01` is the foundation — `subset_sum` and `partition_equal_subset` are variations.
- Use bottom-up tabulation (iterative) for all problems.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "fibonacci"   # Run only specific tests
```
