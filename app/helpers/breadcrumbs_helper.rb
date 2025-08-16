module BreadcrumbsHelper
  def render_breadcrumbs(items = [])
    return if items.empty?
    content_tag(:nav, aria: { label: 'breadcrumb' }) do
      content_tag(:ol, class: 'breadcrumb') do
        items.map.with_index do |(name, path), idx|
          if path && idx < items.size - 1
            content_tag(:li, class: 'breadcrumb-item') do
              link_to name, path
            end
          else
            content_tag(:li, name, class: 'breadcrumb-item active', aria: { current: 'page' })
          end
        end.join.html_safe
      end
    end
  end
end
