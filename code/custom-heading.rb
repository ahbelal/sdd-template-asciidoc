require 'asciidoctor-pdf'
require 'cgi'
require_relative 'smallcaps_helper'

# Custom converter for Asciidoctor PDF
# Styles headings with background colors, uppercase text, and smallcaps simulation
class CustomHeadingConverter < (Asciidoctor::Converter.for 'pdf')
  register_for 'pdf'  # Register this converter for 'pdf' output

  # Custom heading renderer
  # node  -> The Asciidoctor node representing the heading
  # title -> Heading title text (passed from the parent method)
  # opts  -> Options hash (may include heading level)
  def ink_general_heading(node, title, opts = {})
    # Determine the heading level (fallback to node.level if not provided)
    level = opts[:level] || (node && node.level)

    # Get the proper title - use the passed title parameter first
    actual_title = if title && !title.empty?
                      # If this heading belongs to the TOC or Index, let the default renderer handle it
                      if node.attributes['toc']
                         CGI.unescapeHTML(title).upcase
                      else
                         CGI.unescapeHTML(node.title).upcase
                      end
                   elsif node.respond_to?(:text) && node.text
                     CGI.unescapeHTML(node.text).upcase
                   else
                     CGI.unescapeHTML(node.title).upcase
                   end

    # Define font sizes for different heading levels
    upper_font_size = case level
                      when 2 then 12  # Level 2 headings are largest
                      when 3 then 11
                      else 10          # Default font size
                      end
    lower_font_size = (upper_font_size * 0.85).to_i  # Smaller font to simulate smallcaps

    # Define background color based on heading level
    bg_color = case level
               when 2 then '3c4440'
               when 3 then '54605a'
               when 4 then '94a39b'
               when 5 then 'dae0dc'
               else nil  # No background for other levels
               end

    # Retrieve theme-defined margins and padding for this heading level
    margin_top    = @theme["heading_h#{level}_margin_top"] || 0
    margin_bottom = @theme["heading_h#{level}_margin_bottom"] || 0
    padding_top, padding_right, padding_bottom, padding_left =
      (@theme["heading_h#{level}_padding"] || [0, 0, 0, 0])
    line_height = @theme.heading_line_height || 1.2  # Line height factor
    indent_left, indent_right = @theme["section_indent"]

    # Move cursor down to account for top margin
    move_down(margin_top)

    # Draw background rectangle if a color is defined
    if bg_color
      indent = 3.5
      x = bounds.left - indent_left      # X-coordinate for rectangle (slightly left of text)
      y = cursor + padding_top           # Y-coordinate (top of rectangle)

      width = bounds.width + indent_left + indent_right # Width spans page with padding
      height = upper_font_size * line_height + padding_top + padding_bottom  # Total rectangle height

      fill_color bg_color
      fill_rectangle [x, y], width, height  # Draw rectangle behind heading
    end

    # Build fragments array for formatted text (to simulate smallcaps)
    current_color = @theme.base_color || @font_color || '000000'
    font_styles = @theme.font_style || @font_style || [:normal]
    fragments = []

    # Check if the heading has a section number
    if !node.respond_to?(:sectnum) || !node.sectnum
      # Simple heading without section number (TOC, LoF, LoT, etc.)
      fragments << { text: actual_title, size: upper_font_size, color: current_color }
    else
      # Heading with section number
      number = node.sectnum.chomp('.')  # Remove trailing dot from section number
      tab_gap_spaces = '      '         # Space between number and title

      if level == 2
        # Level 2 headings: show number + full uppercase title as-is
        fragments << { text: "#{number}#{tab_gap_spaces}#{actual_title}", size: upper_font_size, color: current_color }
      else
        fragments = SmallcapsHelper.smallcaps_fragments(
          number: number,
          title_text: actual_title,
          upper_font_size: upper_font_size,
          lower_font_size: lower_font_size,
          current_color: current_color,
          font_styles: font_styles
        )
      end
    end

    # Render the heading using Prawn's formatted_text (retains per-letter sizes)
    theme_font :heading, level: level do
      move_down(padding_top)                   # Account for top padding
      indent(2) do
        formatted_text fragments, inline_format: true
        move_down(padding_bottom - padding_top + margin_bottom - 2.2) # Account for bottom padding + margin
      end
    end
  end
end