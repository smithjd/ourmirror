#' Custom ggplot2 Theme with Mirror Design
#'
#' Creates a custom theme for ggplot2 based on a minimalist design with carefully
#' styled typography and spacing. The theme features customized text elements,
#' gridlines, and legend formatting optimized for readability.
#'
#' Geom defaults (ggplot2 >= 4.0) are set through `element_geom()`, so layers
#' pick up the brand ink colour, font and text size without per-layer
#' arguments. `geom_text()` and `annotate("text")` use Gandhi Sans at
#' `geom_text_size` points; lines, points and reference lines default to
#' "Dark Text".
#'
#' Title, subtitle and caption are `ggtext::element_textbox_simple()` elements:
#' they wrap automatically to the plot width (no need for `str_wrap()`) and
#' accept Markdown / HTML. Use `<br>` rather than `\n` to force a line break.
#'
#' Textboxes need an absolute width: grid computes a grob's height before a
#' relative (`npc`) width is known, so wrapped text would overlap the next
#' element. While knitting, `plot_width` defaults to the current chunk's
#' `fig.width`. For a theme set once with [ggplot2::theme_set()], use
#' [mirror_theme_set()] so the width follows each chunk. Interactively the
#' width falls back to `1npc`, which is fine for text on a single line.
#'
#' @param font The font family to use for text elements in the plot.
#'   Default: 'Gandhi Sans'
#' @param base_size Base font size in points for scaling text elements.
#'   Default: 16
#' @param grid_color Color for major grid lines. Default: 'grey90'
#' @param grid_size Width of major grid lines. Default: 0.5
#' @param title_size Relative size of the plot title. Default: 1.6
#' @param subtitle_size Relative size of the plot subtitle. Default: 1.1
#' @param background Fill for the plot, panel and facet strip backgrounds, also
#'   used as the geom "paper" colour. Pass a page tint such as
#'   `sdb_background_tint`. Default: 'white'
#' @param legend_position Legend position. Default: 'top'
#' @param geom_text_size Size in points of text drawn by geoms
#'   (`geom_text()`, `annotate("text")`). Default: `base_size * 0.55`
#' @param plot_width Width of the whole figure in inches, used to size the
#'   title, subtitle and caption textboxes. Default: the current knitr chunk's
#'   `fig.width` while knitting, otherwise `NULL` (relative width).
#'
#' @return A ggplot2 theme object that can be added to plots using the `+` operator
#'
#' @examples
#' \dontrun{
#' library(ggplot2)
#'
#' # Basic usage
#' ggplot(mtcars, aes(x = wt, y = mpg)) +
#'   geom_point() +
#'   labs(
#'     title = "Car Weight vs Fuel Efficiency",
#'     subtitle = "Data from the mtcars dataset"
#'   ) +
#'   mirror_theme()
#'
#' # Set once per page, with the page's background tint
#' theme_set(mirror_theme(background = "#F4F4F4"))
#' }
#'
#' @import ggplot2
#' @export
mirror_theme <- function(
  font = "Gandhi Sans",
  base_size = 16,
  grid_color = "grey90",
  grid_size = 0.5,
  title_size = 1.6,
  subtitle_size = 1.1,
  background = "white",
  legend_position = "top",
  geom_text_size = base_size * 0.55,
  plot_width = mirror_knitr_fig_width()
) {
  colors <- shambhala_palette_function()

  box_width <- mirror_box_width(plot_width)

  base_text <- ggplot2::element_text(
    family = font,
    color = colors[["Light Text"]],
    size = base_size
  )

  ggplot2::theme_minimal(base_size = base_size) %+replace%
    ggplot2::theme(
      # Text elements
      text = base_text,
      plot.title.position = "plot",
      plot.caption.position = "plot",

      # Title, subtitle and caption wrap to the plot width
      plot.title = ggtext::element_textbox_simple(
        family = font,
        size = ggplot2::rel(title_size),
        face = "bold",
        color = colors[["Dark Text"]],
        width = box_width,
        margin = ggplot2::margin(t = 10, r = 0, b = 5, l = 10)
      ),
      plot.subtitle = ggtext::element_textbox_simple(
        family = font,
        size = ggplot2::rel(subtitle_size),
        lineheight = 1.2,
        width = box_width,
        margin = ggplot2::margin(t = 0, r = 0, b = 15, l = 10)
      ),
      plot.caption = ggtext::element_textbox_simple(
        size = ggplot2::rel(0.8),
        halign = 1,
        width = box_width,
        margin = ggplot2::margin(t = 15, l = 10)
      ),

      # Backgrounds
      plot.background = ggplot2::element_rect(
        color = NA,
        fill = background
      ),
      panel.background = ggplot2::element_rect(
        fill = background,
        color = NA
      ),

      # Panel formatting
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(
        color = grid_color,
        linewidth = grid_size
      ),
      panel.spacing = ggplot2::unit(2, "lines"),
      plot.margin = unit(c(10, 10, 10, 10), "pt"),

      # Legend formatting
      legend.position = legend_position,
      legend.background = ggplot2::element_blank(),
      legend.title = ggplot2::element_text(
        family = font,
        size = ggplot2::rel(0.9),
        color = colors[["Dark Text"]],
        margin = ggplot2::margin(r = 10)
      ),
      legend.text = ggplot2::element_text(
        family = font,
        hjust = 0,
        size = ggplot2::rel(0.8),
        margin = ggplot2::margin(r = 10)
      ),
      legend.key = element_blank(),
      legend.key.size = unit(1, "lines"),
      legend.spacing.x = ggplot2::unit(5, "points"),
      legend.spacing.y = ggplot2::unit(5, "points"),
      legend.margin = ggplot2::margin(t = 10, b = 10),

      # Axis formatting
      axis.title = ggplot2::element_text(
        size = ggplot2::rel(1)
      ),
      axis.title.x = element_text(margin = margin(t = 10)),
      axis.title.y = element_text(margin = margin(r = 10)),
      axis.line = element_blank(),
      axis.text = ggplot2::element_text(
        size = ggplot2::rel(0.9),
        margin = ggplot2::margin(t = 5, b = 5)
      ),
      axis.ticks = ggplot2::element_blank(),

      # Facet formatting
      strip.background = ggplot2::element_rect(
        fill = background,
        color = NA
      ),
      strip.text = ggplot2::element_text(
        size = ggplot2::rel(1),
        face = "bold",
        hjust = 0,
        margin = ggplot2::margin(t = 10, b = 10)
      ),
      strip.placement = "inside",
      aspect.ratio = NULL
    ) +
    # Added with `+` so unset element_geom fields keep theme_minimal's values
    ggplot2::theme(
      geom = ggplot2::element_geom(
        ink = colors[["Dark Text"]],
        paper = background,
        accent = colors[["Green"]],
        family = font,
        fontsize = geom_text_size,
        pointsize = base_size * 0.15
      )
    )
}

#' Set mirror_theme() as the default theme, sized to each knitr chunk
#'
#' Calls [ggplot2::theme_set()] with [mirror_theme()] and, when knitting,
#' registers a knitr option hook that re-sets the theme before every chunk
#' using that chunk's `fig.width`. This keeps the title, subtitle and caption
#' textboxes wrapping to the real figure width.
#'
#' @param ... Arguments passed on to [mirror_theme()], e.g. `background`.
#'   Don't pass `plot_width`; it is taken from each chunk.
#' @return The previous theme, invisibly.
#' @examples
#' \dontrun{
#' mirror_theme_set(background = sdb_background_tint)
#' }
#' @export
mirror_theme_set <- function(...) {
  args <- list(...)
  if (requireNamespace("knitr", quietly = TRUE)) {
    knitr::opts_hooks$set(fig.width = function(options) {
      ggplot2::theme_set(
        do.call(mirror_theme, c(args, list(plot_width = options$fig.width)))
      )
      options
    })
  }
  invisible(ggplot2::theme_set(do.call(mirror_theme, args)))
}

#' Size a plot's title, subtitle and caption textboxes to a given figure width
#'
#' For plots rendered at a width other than the knitr chunk's `fig.width`,
#' such as `ggiraph::girafe(width_svg = 10)`. Takes the textbox elements from
#' the current theme plus the plot's own theme and sets their width to match
#' `plot_width`; everything else about them is unchanged.
#'
#' @param p A ggplot object.
#' @param plot_width Width the plot will be drawn at, in inches.
#' @return `p` with updated title, subtitle and caption elements.
#' @examples
#' \dontrun{
#' p <- mirror_set_plot_width(p, 10)
#' ggiraph::girafe(ggobj = p, width_svg = 10)
#' }
#' @export
mirror_set_plot_width <- function(p, plot_width) {
  full <- ggplot2::theme_get() + p$theme
  width <- mirror_box_width(plot_width)
  els <- list()
  for (nm in c("plot.title", "plot.subtitle", "plot.caption")) {
    el <- full[[nm]]
    if (inherits(el, "element_textbox")) {
      el$width <- width
      els[[nm]] <- el
    }
  }
  if (length(els) == 0) {
    return(p)
  }
  p + do.call(ggplot2::theme, els)
}

# Figure width less plot.margin (2 x 10pt) and the title's left margin (10pt)
mirror_box_width <- function(plot_width) {
  if (is.null(plot_width)) {
    return(grid::unit(1, "npc"))
  }
  grid::unit(plot_width, "in") - grid::unit(30, "pt")
}

# Current chunk's fig.width while knitting, otherwise NULL
mirror_knitr_fig_width <- function() {
  if (!isTRUE(getOption("knitr.in.progress"))) {
    return(NULL)
  }
  knitr::opts_current$get("fig.width")
}
