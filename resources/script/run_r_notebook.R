# Run R cells in one fresh session and save their outputs in the source notebook.

run_r_notebook <- function(path, first_cell = 1L, text_only = FALSE) {
  path <- normalizePath(path)
  notebook <- jsonlite::read_json(path, simplifyVector = FALSE)
  workspace <- new.env(parent = globalenv())
  original_directory <- getwd()
  original_display <- getOption("jupyter.base_display_func")
  on.exit({
    setwd(original_directory)
    options(jupyter.base_display_func = original_display)
  })
  empty_object <- structure(list(), names = character())
  outputs <- list()

  append_output <- function(output) {
    outputs[[length(outputs) + 1L]] <<- output
    invisible(NULL)
  }

  if (!text_only) {
    setwd(dirname(path))
    options(jupyter.base_display_func = function(data, metadata = NULL) {
      append_output(list(
        output_type = "display_data", data = data,
        metadata = if (is.null(metadata)) empty_object else metadata
      ))
    })
  }

  save_notebook <- function() {
    jsonlite::write_json(
      notebook, path, auto_unbox = TRUE, pretty = TRUE,
      null = "null", na = "null", digits = NA
    )
  }

  report_condition <- function(text) {
    if (text_only) {
      cat(text)
    } else {
      append_output(list(output_type = "stream", name = "stderr", text = text))
    }
  }

  evaluate_cell <- function(cell) {
    plot_settings <- if (text_only) NULL else cell$metadata$plot
    if (!is.null(plot_settings)) {
      plot_file <- tempfile(fileext = ".png")
      on.exit(unlink(plot_file))
      grDevices::png(
        plot_file, width = plot_settings$width, height = plot_settings$height,
        units = "in", res = plot_settings$resolution, type = "cairo",
        pointsize = 7, bg = "white"
      )
      plot_device <- grDevices::dev.cur()
      on.exit({
        if (plot_device %in% grDevices::dev.list()) grDevices::dev.off(plot_device)
      }, add = TRUE, after = FALSE)
    }

    failure <- NULL
    stdout <- capture.output(tryCatch(
      withCallingHandlers({
        code <- parse(text = paste(unlist(cell$source), collapse = ""))
        if (text_only) {
          eval(code, envir = workspace)
        } else {
          for (expression in code) {
            result <- withVisible(eval(expression, envir = workspace))
            if (result$visible) print(result$value)
          }
        }
      }, warning = function(condition) {
        report_condition(paste0("Warning: ", conditionMessage(condition), "\n"))
        invokeRestart("muffleWarning")
      }, message = function(condition) {
        report_condition(conditionMessage(condition))
        invokeRestart("muffleMessage")
      }),
      error = function(condition) {
        if (!text_only) stop(condition)
        failure <<- conditionMessage(condition)
        invisible(NULL)
      }
    ))
    if (length(stdout) || text_only) {
      text <- paste0(paste(stdout, collapse = "\n"), "\n")
      append_output(list(output_type = "stream", name = "stdout", text = text))
      if (text_only) cat(text)
    }
    if (!is.null(failure)) {
      append_output(list(
        output_type = "error", ename = "RError",
        evalue = failure, traceback = list(failure)
      ))
    }
    if (!is.null(plot_settings)) {
      grDevices::dev.off(plot_device)
      image <- list()
      image[["image/png"]] <- base64enc::base64encode(plot_file)
      dimensions <- list()
      dimensions[["image/png"]] <- list(
        width = 680L, height = round(680 * plot_settings$height / plot_settings$width)
      )
      append_output(list(output_type = "display_data", data = image, metadata = dimensions))
    }
    failure
  }

  execution_count <- 0L
  for (index in seq_along(notebook$cells)) {
    cell <- notebook$cells[[index]]
    if (index < first_cell || cell$cell_type != "code") next
    if (length(cell$metadata) == 0L) cell$metadata <- empty_object
    execution_count <- execution_count + 1L
    cat(sprintf("Executing R cell %d\n", index))
    flush.console()
    outputs <- list()
    failure <- evaluate_cell(cell)
    cell$execution_count <- execution_count
    cell$outputs <- outputs
    notebook$cells[[index]] <- cell
    if (text_only) save_notebook()
    if (!is.null(failure)) stop(failure, call. = FALSE)
  }
  if (!text_only) save_notebook()
  invisible(path)
}

if (sys.nframe() == 0L) {
  arguments <- commandArgs(trailingOnly = TRUE)
  if (length(arguments) == 1L && arguments[[1]] %in% c("-h", "--help")) {
    cat(
      "Usage: Rscript run_r_notebook.R NOTEBOOK [--first-cell N] [--text-only]",
      "Start a fresh R session using jsonlite. Include prerequisite cells.",
      "  --first-cell N  Start at position N (default 1), counting Markdown.",
      "  --text-only     Keep the launch directory, save text cell by cell",
      "                  and stop after recording the first error.",
      "By default, work in the notebook directory and save visible values,",
      "tables and displays after the entire run. To embed a white PNG with",
      "base64enc, set cell metadata.plot width and height in inches and",
      "resolution in dpi.",
      sep = "\n"
    )
    quit(save = "no", status = 0L)
  }
  first <- match("--first-cell", arguments)
  start_cell <- if (is.na(first)) 1L else as.integer(arguments[[first + 1L]])
  run_r_notebook(arguments[[1]], start_cell, "--text-only" %in% arguments)
}
