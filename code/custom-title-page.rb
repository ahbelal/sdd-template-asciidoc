# frozen_string_literal: true
require 'asciidoctor-pdf'
require_relative 'smallcaps_helper'

class PDFConverterCustomTitlePage < (Asciidoctor::Converter.for 'pdf')
  register_for 'pdf'

  def ink_title_page(doc)
    # Move cursor to initial position (adjust as needed)
    move_cursor_to page_height * 0.775

    # Use theme font for title page container
    theme_font :title_page do

      # turn theme into a plain hash (safe)
      theme_hash = theme.to_h rescue {}

      # try flattened keys first (what Asciidoctor PDF often gives you)
      logo_val = theme_hash[:title_page_logo_image] 

      # -- Optional Logo / Image at bottom ---------------------------------
      if theme_hash[:title_page_logo_image]
        convert ::Asciidoctor::Block.new(
            doc, :image,
            content_model: :empty,
            attributes: {
            'target'   => theme.title_page_logo_image,
            'pdfwidth' => theme.title_page_logo_width || '1.5in',
            'align'    => (theme.title_page_logo_align || 'center').to_s
            },
            pinned: true
        )
        move_down(theme.title_page_logo_margin_bottom.to_f || 10)
      end

      # -- Title -------------------------------------------------------------
      doctitle = doc.doctitle partition: true
      main_title_text = doctitle.main

      upper_size  = theme.title_page_title_font_size || 36
      lower_size  = (upper_size * 0.85).to_i
      color       = theme.title_page_title_font_color || '000000'
      font_styles = theme.title_page_title_font_style.to_s.split('_').map(&:to_sym)
      font_styles = [:bold] if font_styles.empty?

      fragments = SmallcapsHelper.smallcaps_fragments(
        title_text: main_title_text,
        upper_font_size: upper_size,
        lower_font_size: lower_size,
        current_color: color,
        font_styles: font_styles
      )

      bounding_box([bounds.left, cursor], width: bounds.width) do
        formatted_text fragments, align: :center
      end

      # -- Project (custom attribute) ---------------------------------------
      if (project_name = doc.attr('project'))
        move_down(theme.title_page_project_margin_top.to_f || 10)
        theme_font :title_page_project do
          transform = theme.title_page_project_text_transform
          project_text = case transform.to_s.downcase
                         when 'uppercase'  then project_name.upcase
                         when 'lowercase'  then project_name.downcase
                         when 'capitalize' then project_name.split.map(&:capitalize).join(' ')
                         else project_name
                         end
          align = (theme.title_page_project_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_project_font_color

          ink_prose project_text, align: align, color: color
          move_down(theme.title_page_project_margin_bottom.to_f || 10)
        end
      end

      # -- Document Number (custom attribute) -------------------------------
      if (doc_number = doc.attr('doc-number'))
        move_down(theme.title_page_doc_number_margin_top.to_f || 10)
        theme_font :title_page_doc_number do
          transform = theme.title_page_doc_number_text_transform
          number_text = case transform.to_s.downcase
                        when 'uppercase'  then doc_number.upcase
                        when 'lowercase'  then doc_number.downcase
                        when 'capitalize' then doc_number.split.map(&:capitalize).join(' ')
                        else doc_number
                        end

          doc_number_text = "DOCUMENT NUMBER: #{number_text} REV #{doc.attr('doc-rev')}"
          align = (theme.title_page_doc_number_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_doc_number_font_color

          ink_prose doc_number_text, align: align, color: color
          move_down(theme.title_page_doc_number_margin_bottom.to_f || 10)
        end
      end

      # -- Revision Date ----------------------------------------------------
      if (revdate = doc.attr('revdate'))
        move_down(theme.title_page_revdate_margin_top.to_f || 10)
        theme_font :title_page_revdate do
          revdate_text = "PUBLICATION DATE: #{revdate}"
          align = (theme.title_page_revdate_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_revdate_font_color

          ink_prose revdate_text, align: align, color: color
          move_down(theme.title_page_revdate_margin_bottom.to_f || 10)
        end
      end

      # -- Trademark --------------------------------------------------------
      if (trademark = doc.attr('trademark'))
        move_down(theme.title_page_trademark_margin_top.to_f || 10)
        theme_font :title_page_trademark do
          align = (theme.title_page_trademark_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_trademark_font_color

          ink_prose trademark, align: align, color: color
          move_down(theme.title_page_trademark_margin_bottom.to_f || 10)
        end
      end

      # -- Legal Notice -----------------------------------------------------
      if (legal_notice = doc.attr('legal-notice'))
        move_down(theme.title_page_legal_notice_margin_top.to_f || 10)
        theme_font :title_page_legal_notice do
          align = (theme.title_page_legal_notice_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_legal_notice_font_color

          ink_prose legal_notice, align: align, color: color
          move_down(theme.title_page_legal_notice_margin_bottom.to_f || 10)
        end
      end

      # -- Document Security ------------------------------------------------
      if (doc_security = doc.attr('doc-security'))
        move_down(theme.title_page_doc_security_margin_top.to_f || 10)
        theme_font :title_page_doc_security do
          align = (theme.title_page_doc_security_align || 'left').to_s.downcase.to_sym
          color = theme.title_page_doc_security_font_color

          ink_prose doc_security, align: align, color: color
          move_down(theme.title_page_doc_security_margin_bottom.to_f || 10)
        end
      end
    end
  end
end
