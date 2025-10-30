# frozen_string_literal: true

# SmallcapsHelper
#
# This module provides a helper method to convert a string into
# an array of fragments suitable for Prawn's formatted_text,
# simulating smallcaps typography.
#
# Features:
# - Keeps the first letter of each word at full font size.
# - Renders remaining alphabetic letters at a smaller font (smallcaps effect).
# - Preserves numbers and symbols at full font size.
# - Optionally prepends a section number with configurable spacing.
#
# Example usage:
#   fragments = SmallcapsHelper.smallcaps_fragments(
#     number: "1.1",
#     title_text: "Abbreviations & Definitions",
#     upper_font_size: 12,
#     lower_font_size: 9,
#     current_color: "000000",
#     tab_gap_spaces: "      "
#   )
#   pdf.formatted_text fragments
module SmallcapsHelper
  # Converts a title string into an array of formatted_text fragments
  # to simulate smallcaps typography.
  #
  # @param number [String, nil] Optional section number to prepend (e.g., "1.1")
  # @param title_text [String] The heading or title text to convert
  # @param upper_font_size [Integer] Font size for first letters / numbers / symbols
  # @param lower_font_size [Integer] Font size for remaining alphabetic letters
  # @param current_color [String] Hex color code (e.g., "000000") for text
  # @param tab_gap_spaces [String] Spaces to insert between number and title (default: 6 spaces)
  #
  # @return [Array<Hash>] Array of fragments suitable for Prawn's formatted_text
  #
  # Example:
  #   fragments = SmallcapsHelper.smallcaps_fragments(
  #     number: "2.3",
  #     title_text: "Design Patterns",
  #     upper_font_size: 12,
  #     lower_font_size: 9,
  #     current_color: "000000"
  #   )
  #   pdf.formatted_text fragments
  def self.smallcaps_fragments(number: nil, title_text:, upper_font_size:, lower_font_size:, current_color:, font_styles:[], tab_gap_spaces: '      ')
    fragments = []

    # Add section number first if provided
    fragments << { text: "#{number}#{tab_gap_spaces}", size: upper_font_size, color: current_color } if number

    words = title_text.upcase.split(' ')

    words.each_with_index do |word, i|
      next if word.empty?

      letters = word.chars
      first_letter_idx = letters.find_index { |c| c =~ /[A-Za-z]/ }

      if first_letter_idx
        letters.each_with_index do |c, idx|
          if idx == first_letter_idx
            fragments << { text: c, size: upper_font_size, color: current_color, styles: font_styles }
          elsif c =~ /[A-Za-z]/
            fragments << { text: c, size: lower_font_size, color: current_color, styles: font_styles }
          else
            fragments << { text: c, size: upper_font_size, color: current_color, styles: font_styles }
          end
        end
      else
        # Word contains no letters (all numbers/symbols)
        fragments << { text: word, size: upper_font_size, color: current_color, styles: font_styles }
      end

      # Add space between words except after last
      fragments << { text: ' ', size: upper_font_size, color: current_color, styles: font_styles } unless i == words.size - 1
    end

    fragments
  end
end
