# custom_pdf_converter.rb
require 'asciidoctor-pdf'
require_relative 'smallcaps_helper'

module SmallcapsHeaderExtension
  # Override text rendering
  def formatted_text_box(content, options = {})
    y = options[:at] ? options[:at][1] : bounds.top
    header_height = @theme.header_height || 36
    footer_height = @theme.footer_height || 36

    if y > header_height
      original_text = if content.is_a?(Array)
                        content.map { |item| item[:text] }.join
                      else
                        content.to_s
                      end

      return super if original_text.match?(/^\d+$/) || original_text.length < 3

      font_size = options[:size] || @font_size || 10
      font_color = options[:color] || @font_color || '000000'
      font_styles = options[:styles] || @font_style || [:normal]

      fragments = original_text.split("\n").flat_map do |line|
        next [] if line.strip.empty?
        SmallcapsHelper.smallcaps_fragments(
          title_text: line.strip,
          upper_font_size: font_size,
          lower_font_size: (font_size * 0.85).to_i,
          current_color: font_color,
          font_styles: font_styles
          ) + [{ text: "\n" }]  # add explicit line break
      end
      return super(fragments, options)
    else
      super
    end
  end
end

Asciidoctor::PDF::Converter.prepend SmallcapsHeaderExtension
