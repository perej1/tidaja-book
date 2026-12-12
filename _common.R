# Run before every chapter (see before_chapter_script in _bookdown.yml).
# Gives all figures the same dark look as style.css.

plot_bg <- "#1e1e1e"
plot_fg <- "#d4d4d4"
plot_accent <- "#4fc1ff"
plot_grid <- "#3c3c3c"

knitr::opts_chunk$set(dev = "ragg_png")

# Styles ggplot2, lattice and base graphics, including the default palette
thematic::thematic_rmd(bg = plot_bg, fg = plot_fg, accent = plot_accent)

# thematic does not touch plotly, so apply a matching layout when a plotly
# widget is printed. This keeps the chapter code itself unchanged.
registerS3method(
  "knit_print", "plotly",
  function(x, ...) {
    axis <- list(color = plot_fg, gridcolor = plot_grid, zerolinecolor = plot_grid)
    x <- plotly::layout(
      x,
      paper_bgcolor = plot_bg,
      plot_bgcolor = plot_bg,
      font = list(color = plot_fg),
      xaxis = axis,
      yaxis = axis,
      scene = list(xaxis = axis, yaxis = axis, zaxis = axis)
    )
    NextMethod()
  },
  envir = asNamespace("knitr")
)
