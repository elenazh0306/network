module ContactsHelper
  def social_icon(network, value)
    if value.present?
      link_to "https://instagram.com/#{value}", class: "button-link", target: "_blank", rel: "noopener" do
        tag.i class: ["fa-brands fa-#{network} social-active" ]
      end
    else
      tag.i class: ["fa-brands fa-#{network} social-inactive"]
    end
  end
end
