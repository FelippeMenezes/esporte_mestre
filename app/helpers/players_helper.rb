module PlayersHelper
  # Badge colorido com o nível do jogador (1 a 10).
  # As faixas e cores ficam em Player::LEVEL_TIERS, as mesmas do filtro do mercado.
  def level_badge(level)
    tag.small(level, class: "badge level-badge bg-#{Player.level_tier_color(level)}")
  end

  # Rótulo de uma faixa para o filtro: 1..2 vira "1-2", 10..10 vira "10".
  def level_tier_label(range)
    range.min == range.max ? range.min.to_s : "#{range.min}-#{range.max}"
  end
end
