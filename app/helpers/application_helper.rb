module ApplicationHelper
  # Cabeçalho padrão de página: título à esquerda, ações à direita.
  # O botão "Voltar" aparece quando back_path é informado, sempre por último.
  #
  #   <%= page_header "Mercado", back_path: @team %>
  #   <%= page_header "Meus Times" do %>
  #     <%= link_to "Criar Novo Time", new_team_path, class: "btn btn-light" %>
  #   <% end %>
  def page_header(title, back_path: nil, &block)
    actions = capture(&block) if block
    render "shared/page_header", title: title, back_path: back_path, actions: actions
  end

  def your_team_badge
    tag.span("Seu time", class: "badge badge-your-team")
  end

  # V (vitória), E (empate) ou D (derrota), do ponto de vista de um time.
  def result_badge(result)
    color = { "V" => "success", "E" => "warning", "D" => "danger" }.fetch(result, "secondary")
    tag.span(result, class: "badge bg-#{color}")
  end
end
