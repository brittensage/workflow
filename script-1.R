library(tidyverse)

result <- sum(1:10)
print(result)

diamonds_plot <- ggplot(diamonds, aes(x = carat, y = price, color = clarity)) +
	geom_point(alpha = 0.22, size = 1.1) +
	facet_wrap(vars(cut), scales = "free_y") +
	scale_color_brewer(palette = "Dark2") +
	labs(
		title = "The Price of a Diamond",
		subtitle = "Larger stones command higher prices, with distinct patterns across cuts",
		x = "Carat",
		y = "Price (USD)",
		color = "Clarity"
	) +
	theme_minimal(base_size = 12) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey35"),
		legend.position = "bottom",
		panel.grid.minor = element_blank(),
		strip.text = element_text(face = "bold")
	)

ggsave("diamonds-1.png", diamonds_plot, width = 11, height = 7, dpi = 300)