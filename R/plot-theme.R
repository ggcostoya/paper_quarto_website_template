## Shared plotting theme and colors ##
# Source this file in the setup chunk of every vignette:
#   source("R/plot-theme.R")
# so that all figures share one look that matches the website.

# Accent color of the website (--site-accent in styles.css, $primary in theme.scss)
accent_color <- "#1f6f78"

# Colors for the groups in your study. Keep them in sync with the .chip classes
# in styles.css so text and figures use the same colors.
group_colors <- c(
  "setosa" = "#1f6f78",
  "versicolor" = "#b5893a",
  "virginica" = "#a63d1f"
)

# theme_minimal with drawn axes, ticks and faint major grid lines. Faceted plots
# (`facets = TRUE`) get a box around each panel and accent-colored strips.
theme_site <- function(base_size = 11, facets = FALSE) {
  theme <- ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "white", color = NA),
      panel.background = ggplot2::element_rect(fill = "white", color = NA),
      panel.grid.major = ggplot2::element_line(color = "grey93", linewidth = 0.3),
      panel.grid.minor = ggplot2::element_blank(),
      axis.line = ggplot2::element_line(color = "black", linewidth = 0.4),
      axis.ticks = ggplot2::element_line(color = "black", linewidth = 0.4),
      axis.ticks.length = ggplot2::unit(3, "pt"),
      axis.text = ggplot2::element_text(color = "grey30"),
      axis.title = ggplot2::element_text(color = "black"),
      legend.title = ggplot2::element_text(color = "black"),
      legend.text = ggplot2::element_text(color = "grey30"),
      plot.title = ggplot2::element_text(color = "black", face = "bold"),
      plot.subtitle = ggplot2::element_text(color = "grey30")
    )

  if (facets) {
    theme <- theme +
      ggplot2::theme(
        axis.line = ggplot2::element_blank(), # the panel border draws the axes
        panel.border = ggplot2::element_rect(
          fill = NA, color = "black", linewidth = 0.5
        ),
        strip.background = ggplot2::element_rect(
          fill = accent_color, color = accent_color
        ),
        strip.text = ggplot2::element_text(
          color = "white", face = "bold", size = ggplot2::rel(0.9),
          margin = ggplot2::margin(4, 4, 4, 4)
        ),
        panel.spacing = ggplot2::unit(8, "pt")
      )
  }

  theme
}

# Make theme_site the default for every ggplot in the session
set_plot_theme <- function(base_size = 11) {
  ggplot2::theme_set(theme_site(base_size = base_size))
  invisible(NULL)
}
