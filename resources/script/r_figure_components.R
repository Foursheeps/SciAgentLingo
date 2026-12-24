# Load with source(). Sizes are in mm, resolution in dpi. The default canvas
# is transparent. The original argument order and complete <name>.png are kept.
# Example: export_ggplot_components(p, "dot", out, 88, 65, "size", "colour", dpi = 1200)
# This also writes panels/dot.png, legends/dot_legend.png and colorbars/dot_colorbar.png.

publication_theme <- function() {
  ggplot2::theme_gray() + ggplot2::theme(
    plot.background = ggplot2::element_rect(fill = "transparent", colour = NA))
}

# Save one grid grob or ggplot at the requested dimensions. Return its path invisibly.
export_grob_component <- function(grob, filename, width_mm = 180, height_mm = 140,
                                  dpi = 600, bg = "transparent") {
  dir.create(dirname(filename), recursive = TRUE, showWarnings = FALSE)
  ggplot2::ggsave(
    filename, plot = grob, device = ragg::agg_png, width = width_mm,
    height = height_mm, units = "mm", dpi = dpi, bg = bg, limitsize = FALSE
  )
  invisible(filename)
}

# Hide only the specified guides. Keep the existing scales and all other guides.
.hide_guides <- function(plot, aesthetics) {
  if (!length(aesthetics)) return(plot)
  hidden <- stats::setNames(rep(list("none"), length(aesthetics)), aesthetics)
  plot + ggplot2::guides(hidden)
}

# Measure each guide on the export device so labels fit without panel-sized margins.
.guide_component <- function(plot, keep, available, dpi) {
  ragg::agg_capture(res = dpi)
  on.exit(grDevices::dev.off())
  isolated <- .hide_guides(plot, setdiff(available, keep))
  if (identical(isolated$theme$legend.position, "none")) {
    isolated <- isolated + ggplot2::theme(legend.position = "right")
  }
  boxes <- cowplot::get_plot_component(isolated, "^guide-box", return_all = TRUE)
  if (grid::is.grob(boxes)) boxes <- list(boxes)
  if (!length(boxes)) {
    stop("No visible guide for ", paste(keep, collapse = ", "), call. = FALSE)
  }
  grob <- boxes[[1]]
  if (length(boxes) > 1L) {
    # Preserve guides placed on different sides of the original panel.
    widths <- lapply(boxes, grid::grobWidth)
    heights <- lapply(boxes, grid::grobHeight)
    grob <- gtable::gtable_matrix(
      "guides", matrix(boxes, ncol = 1),
      widths = grid::convertWidth(do.call(grid::unit.pmax, widths), "mm"),
      heights = grid::convertHeight(do.call(grid::unit.c, heights), "mm")
    )
  }
  list(
    grob = grob,
    width_mm = grid::convertWidth(grid::grobWidth(grob), "mm", valueOnly = TRUE) + 2,
    height_mm = grid::convertHeight(grid::grobHeight(grob), "mm", valueOnly = TRUE) + 2
  )
}

# Pass character vectors of mapped aesthetics (e.g. c("colour", "shape") or
# "fill") to export the corresponding original guides as separate PNGs.
# The panel retains any unselected guides. Set save_panel = TRUE for a panel
# without separate guides, or FALSE to export guides alongside only the full plot.
# Set display = FALSE for batch exports. Return the complete ggplot invisibly.
export_ggplot_components <- function(plot, name, figure_dir, width_mm = 180,
                                     height_mm = 140, legend_aesthetics = character(),
                                     colorbar_aesthetics = character(), dpi = 600,
                                     bg = "transparent", display = TRUE, save_panel = NULL) {
  groups <- list(legend = legend_aesthetics, colorbar = colorbar_aesthetics)
  groups <- lapply(groups[lengths(groups) > 0], function(x) {
    unique(sub("^color$", "colour", x))
  })
  selected <- unlist(groups, use.names = FALSE)
  if (is.null(save_panel)) save_panel <- length(selected) > 0L
  if (anyDuplicated(selected)) {
    stop("An aesthetic cannot be both a legend and a colorbar.", call. = FALSE)
  }

  plot <- plot + ggplot2::theme(
    plot.background = ggplot2::element_rect(fill = bg, colour = NA)
  )
  if (length(selected)) {
    scales <- ggplot2::ggplot_build(plot)$plot$scales$non_position_scales()$scales
    available <- unique(unlist(lapply(scales, function(scale) scale$aesthetics)))
    unmapped <- setdiff(selected, available)
    if (length(unmapped)) {
      stop("Unmapped guide aesthetics: ", paste(unmapped, collapse = ", "), call. = FALSE)
    }
    parts <- lapply(groups, function(keep) .guide_component(plot, keep, available, dpi))
  }

  filename <- paste0(name, ".png")
  export_grob_component(plot, file.path(figure_dir, filename), width_mm, height_mm, dpi, bg)
  if (save_panel) {
    panel <- .hide_guides(plot, selected)
    export_grob_component(panel, file.path(figure_dir, "panels", filename),
                          width_mm, height_mm, dpi, bg)
  }
  for (kind in names(groups)) {
    part <- parts[[kind]]
    path <- file.path(figure_dir, paste0(kind, "s"), paste0(name, "_", kind, ".png"))
    export_grob_component(part$grob, path, part$width_mm, part$height_mm, dpi, bg)
  }
  if (display) print(plot)
  invisible(plot)
}
