# Problem Description

# Say you have an array, A, for which the ith element is the price of a given stock on day i.
# If you were only permitted to complete at most one transaction (i.e, buy one and sell one share of the stock), design an algorithm to find the maximum profit.

# Return the maximum possible profit.



# Problem Constraints
# 0 <= len(A) <= 7e5

# 1 <= A[i] <= 1e7



# Input Format
# The first and the only argument is an array of integers, A.



# Output Format
# Return an integer, representing the maximum possible profit.

def maxProfit(a)
    return 0 if a.empty?
    min_price = a[0]
    max_profit = 0
    a.each do |arr|
        min_price = [min_price, arr].min
        profit = arr - min_price
        max_profit = [max_profit, profit].max
    end
    max_profit
end

puts maxProfit([1,2,3,4,5])