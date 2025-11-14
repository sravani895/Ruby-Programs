# Given a string s, find the length of the longest substring without duplicate characters.

 

# Example 1:

# Input: s = "abcabcbb"
# Output: 3
# Explanation: The answer is "abc", with the length of 3. Note that "bca" and "cab" are also correct answers.
# Example 2:

# Input: s = "bbbbb"
# Output: 1
# Explanation: The answer is "b", with the length of 1.
# Example 3:

# Input: s = "pwwkew"
# Output: 3
# Explanation: The answer is "wke", with the length of 3.
# Notice that the answer must be a substring, "pwke" is a subsequence and not a substring.
 

# Constraints:

# 0 <= s.length <= 5 * 104
# s consists of English letters, digits, symbols and spaces.
def longest_unique_substring(s)
  seen = {}
  left = 0
  max_len = 0
  start_index = 0

  s.chars.each_with_index do |char, right|
    if seen[char] && seen[char] >= left
      left = seen[char] + 1
    end

    seen[char] = right

    if right - left + 1 > max_len
      max_len = right - left + 1
      start_index = left
    end
  end

  s[start_index, max_len]
end

# 🔹 Examples
puts longest_unique_substring("abcabcbb") # "abc"
puts longest_unique_substring("pwwkew")   # "wke"