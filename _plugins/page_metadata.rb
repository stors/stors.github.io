# frozen_string_literal: true

Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  if page.url == "/feed.xml"
    page.output = page.output.sub(%r{<generator uri="https://jekyllrb\.com/" version="[\d.]+">Jekyll</generator>}, "")
  elsif page.output_ext == ".html"
    # The remaining lines of the theme comment carry its copyright and license.
    page.output = page.output.sub(/(<!--\s*)Minimal Mistakes Jekyll Theme [\d.]+ by Michael Rose[^\S\n]*\n/, '\1')
    policy = page.site.config.fetch("content_security_policy")
    page.output = page.output.sub(/<meta charset="utf-8">/i) do |charset|
      %(#{charset}<meta name="referrer" content="strict-origin-when-cross-origin"><meta http-equiv="Content-Security-Policy" content="#{policy}">)
    end
  end
end
