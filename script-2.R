library(tidyverse)

price_summary <- diamonds |>
	group_by(cut, clarity) |>
	summarise(median_price = median(price), .groups = "drop")

diamonds_plot <- ggplot(price_summary, aes(x = clarity, y = cut, fill = median_price)) +
	geom_tile(color = "white", linewidth = 1.2) +
	geom_text(aes(label = scales::dollar(median_price)), color = "grey10", fontface = "bold", size = 3.5) +
	scale_fill_viridis_c(option = "C", labels = scales::dollar_format(), name = "Median price") +
	labs(
		title = "A Cut Above",
		subtitle = "Median diamond price by cut quality and clarity grade",
		x = "Clarity",
		y = "Cut quality"
	) +
	theme_minimal(base_size = 12) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey35"),
		legend.position = "right",
		panel.grid.minor = element_blank(),
		axis.title = element_text(face = "bold"),
		axis.text.x = element_text(face = "bold")
	)

ggsave("diamonds-2.png", diamonds_plot, width = 11, height = 7, dpi = 300)