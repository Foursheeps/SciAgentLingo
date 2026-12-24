# Scientific plotting guide

This guide covers methods overviews, analytical plots, microscopy and spatial omics figures, plots in notebooks, stand-alone exports, multipanel figures for manuscripts, and editable figure layouts.

2026-12-24 edition

## 0. Scope and guiding principles

**Each figure should answer one specific scientific question. Identify the objects of comparison, the unit of observation, and the statistic before choosing the plot type, scale, and panel order.**

**For manuscript figures, use Python or R to plot the data and native draw.io objects to illustrate the methods. Assemble the complete figure in draw.io, keep the editable source file, and export a PDF.**

Describe the reader’s task in one sentence, such as “Compare the errors of two methods for each patient to see whether a few patients account for most of the improvement.” Use this sentence to select content and plan the layout. By default, leave it out of the figure. Exploratory plots can leave the direction of a comparison open.

- Make the data, groups, statistical definitions, and actual results of each run traceable.
- **Journal figures.** Give most of the space to data and acquired images. Use white space, alignment, and panel proportions to draw attention to the main comparison. Omit decoration, redundant text, and statistical annotations that can appear elsewhere. Keep the information readers need to identify objects, read values, and locate features. Use legends to explain colors and symbols and the caption and main text to report statistical details.
- **Typeface and text color.** Use Times New Roman in pure black (`#000000`) for all figure text, including titles, panel labels, axis titles and tick labels, legends, colorbar labels, scale bar text, and statistical annotations.
- **Axes and reference lines.** Use pure black (`#000000`) for axes, tick marks, and necessary reference lines. Use spacing and alignment to group panels. Omit decorative horizontal and vertical lines and borders. Color lines that represent data according to their meaning.
- **Image annotations.** Region boxes, neighborhood circles, and scale bars should contrast strongly with the local background. On dark tissue images, use white or another light color. Keep lines crisp and key cells visible.
- Follow the user’s requirements and project conventions for figure size, data colors, resolution, panel separation, and visual inspection. For submission, use the target journal’s current specifications for figure width and file formats. Published figures, software themes, and community templates can serve as references.

| Task | Sections |
|---|---|
| Define the comparison, visual focus, and statistical annotations | Section 1 |
| Plan Figure 1 or design and draw a methods overview | Sections 5.4, 8.1, and 8.11 |
| Create a multipanel UMAP figure | Section 1.1 |
| Display plots in a notebook or replot existing results | Section 2 |
| Export stand-alone figures and check the final print size | Section 3 |
| Assemble a figure in draw.io and export a full PDF, or use PowerPoint on request | Section 4 |
| Design a multipanel manuscript figure or refine an existing figure | Section 5 |
| Prepare microscopy or spatial omics figures, magnified views, and local measurements | Section 6 |
| Choose Python or R packages and functions by plot type | Section 7 |
| Select a plotting prompt to fill in | Section 8 |

## 1. Figure design and comparisons

- Use English for figure text by default. Label axes with variables, units, and any relevant transformations. Keep coordinate systems, scales, color mappings, units, and statistical definitions consistent across comparable figures.
- Use the same name, order, and color for each entity throughout the manuscript. Supplement categorical colors with marker shapes, line styles, or direct labels.
- When showing distributions or repeated measurements, preserve individual observations and pairings wherever possible so readers can assess sample size and variability. Scale bars must match the images they accompany, including micrographs.
- Prefer the native plotting functions of established analysis packages. Use Scanpy for AnnData visualization, scikit-learn’s display interfaces for standard model evaluation plots, and established R packages for bioinformatics figures.
- Let the comparison determine the layout. For example, overlay two precision–recall (PR) curves on the same axes to compare two models. By default, display ROC curves, PR curves, confusion matrices, and UMAPs separately. Combine them when the comparison calls for a shared layout. Avoid using `plt.subplots(...)` to group unrelated plots.

### 1.1 Default style for multipanel UMAP figures

Use the following settings unless the user specifies a different style. Choose the number of rows and columns to suit the comparison. A single UMAP does not require a grid.

- **Layout.** Use columns for methods, representations, or experimental conditions and rows for annotation schemes. When comparing true and predicted classes, label the top row `Ground truth` and the bottom row `Predictions` or the name of the classification method. Center bold horizontal headings above columns. Center vertical row headings on the left. Put essential details, such as feature dimensionality, below each column heading in a slightly smaller font.
- **Panels and axes.** Use equal panel sizes, consistent gaps, and adequate white space. Remove outer borders, grids, and ticks. In each row, draw short arrow axes only in the lower left corner of the leftmost panel. Label them `UMAP 1` and `UMAP 2`.
- **Coordinate reuse.** For different annotations of the same representation, reuse one set of UMAP coordinates. Align observations by their original IDs and keep point positions, aspect ratios, and display limits fixed. Embed different representations separately. If you use shared IDs to align orientations by rotation or translation, retain the original coordinates and describe the transformation.
- **Colors and markers.** Use a muted palette. Give corresponding classes the same hue and distinguish sources by shade and marker shape. Draw light background points first and highlighted cells last. Adjust marker size and opacity to local point density to reduce overlap.
- **Labels and legends.** Place class names at representative positions within clusters. Use bold text with a white outline. If labels crowd together, prioritize the reference row. Report group counts in the caption in most cases. Center one shared, borderless legend below the figure and pair entries by class.
- **Preview and export.** Preview on a white background. When the user requests a stand-alone export of the complete figure, provide a transparent 600 dpi PNG and a white-background preview by default.

**Example palette for MCC and MIC.** For each organ, use light triangles for MCC and dark circles for MIC. Use neutral gray circles (`#989FAB`) for Non-MIC and purple crosses (`#852A96`) for cells that match multiple organs.

| Organ | MCC | MIC |
|---|---|---|
| A | `#EDB37F` | `#B84E0C` |
| B | `#94C7E9` | `#1765A4` |
| C | `#89D2B2` | `#117C59` |

### 1.2 Color, typography, and visual hierarchy

- **Emphasize the main comparison.** Within a panel, first distinguish the primary results, controls, and background. Use an accent color or filled markers for the group of interest and open markers or a different line style for controls. Reserve color differences for scientifically meaningful distinctions. A single main color usually suffices for a single group.
- **Match colors to the variable.** Use a discrete palette for unordered categories, a continuous palette with ordered lightness for intensities and proportions, and a diverging palette centered on zero or a specified reference for signed changes. Encode missing values, zeros, and unmeasured regions separately. Note log transformations, quantile clipping, row standardization, and similar operations beside the axis or colorbar.
- **Minimize decoration.** Use a white background for statistical plots by default. Keep marks needed to read values, compare groups, and locate features. Remove shadows, 3D effects, decorative color blocks, duplicate titles, and uninformative grids. For dense scatter plots, try smaller markers, transparency, density plots, or magnified views while keeping rare classes and outliers visible.
- **Establish a text hierarchy.** Panel labels and short column headings may use bold type. Use regular weight for axis titles, numbers, legends, and annotations. Convey hierarchy through position, size, and weight. If there are few curves, label their endpoints directly. For crowded labels, try repositioning, wrapping, enlarging the panel, or removing repeated text before reducing the font size.
- **Label precisely.** Match decimal places to measurement precision. Use consistent units and significant figures for each metric. Use `−`, `×`, `±`, `µm`, `log₂`, `10⁻⁴`, superscripts, and subscripts correctly. Preserve the original capitalization and symbols of gene, protein, and cell type names.

### 1.3 Reading statistical plots

- Make the statistical unit clear for every point, connecting line, and interval. Count patients, tissue cores, fields of view, cells, and model replicates separately. For comparisons across patients, prioritize patient-level points or estimates. Pair repeated measurements by subject ID and break lines where a paired measurement is missing.
- Show individual data points for small samples whenever possible. Identify the summary statistic and its error bars together, such as the mean and standard deviation, median and interquartile range, or effect estimate and 95% confidence interval. Reuse the chosen estimates, intervals, and multiple-testing corrections. Prevent plotting libraries from aggregating or resampling the data again by default.
- Start bars at zero when their lengths represent absolute quantities. Use a reference line at 0 for differences and at 1 for ratios on the original scale. State the denominator for proportions and distinguish relative changes from percentage-point differences. Keep limits and transformations consistent across groups that share axes. Mark independent scales explicitly.
- **Select statistical annotations.** Consider each annotation individually. Omit it if readers can still identify the comparison, read the values, and understand the difference. Prefer the caption or main text for sample sizes, observed counts, expected counts, percentages, exact P values, and test details. Match descriptions to the figure by group, sample ID, or panel order.
- When the comparison concerns the statistics themselves, keep the points, lines, intervals, and scales needed to show distributions, effect sizes, and uncertainty. Add numerical labels only when readers need them to read a value directly or assess a threshold. Consider grouping multiple comparisons in an effect plot, matrix, or table.

## 2. Displaying and redrawing figures in notebooks

- By default, display one figure per plotting cell and embed it as a PNG in the source notebook.
- To replot existing results, first locate the plotting cells and their dependencies. Distinguish steps that load results, generate figures, and update model parameters. Reuse saved outputs and run only the data loading, preparation, and plotting steps needed to redraw the figure.

## 3. Stand-alone figures, legends, and colorbars

- Save stand-alone figures only on request. Choose canvas dimensions, resolution, and background for the final placement size. For higher resolution or transparency, re-export from the original plotting object at the target specifications.
- Retain the axis labels, grouping information, legends, and colorbars needed to interpret the complete figure. Select statistical annotations according to Section 1.3. For transparent output, consider both the canvas and the plot panel backgrounds.
- When delivering the main plot, legend, and colorbar separately, keep their color mappings, ranges, and labels consistent. Hide only the extracted components in the main panel and retain the other annotations. Size each component for the final layout.

### 3.1 Final dimensions and file formats

- Work back from the final placement width to determine canvas dimensions, font sizes, and line widths. Use mm for layout and pt for font sizes and printed line widths. For Matplotlib and R devices that use inches, use `inches = mm / 25.4`. After scaling the entire figure, the effective font size equals the original font size multiplied by the ratio of the placement width to the original width.
- When sizes are unspecified, start with 9–10 pt for panel labels, 8–9 pt for axis titles and column headings, 7–8 pt for tick labels and legends, and 0.5–0.75 pt for thin axis lines in manuscript figures. Adjust for the final width and typeface. Design slides separately for the viewing distance of the projected image.
- Prefer PDF or SVG for statistical plots, line drawings, and schematics. Large scatter plots, tissue sections, and dense heatmaps can be rasterized separately while keeping axes, text, legends, region markers, and scale bars as vector objects. Check font embedding in PDFs and retain text objects in SVGs that require further editing.
- Calculate raster dimensions at the final placement size. The required pixel count is `ceil(width in mm × target ppi / 25.4)`. The effective pixel density is `original width in pixels × 25.4 / placement width in mm`. For example, a 176 px crop placed at a width of 29 mm yields about 154 ppi. To show finer detail, use a higher-resolution source image, recover the original segmentation boundaries, or reduce the placement size. Changing resolution metadata or upsampling by interpolation adds no detail to the acquired image.

### 3.2 Export settings by software

- **Python.** Set the font and colors from Section 0 within a local `matplotlib.rc_context`. Use `pdf.fonttype=42` for PDF and `svg.fonttype='none'` to keep SVG text editable. Set `rasterized=True` for dense data layers and use the `dpi` argument of `savefig` to control their resolution. Reserve fixed margins for separate panels that will be aligned later. Using `bbox_inches='tight'` on each plot makes canvas dimensions vary with label length.
- **R.** Load the [companion functions](script/r_figure_components.R) with `source()`. Pass the absolute path resolved relative to the directory containing this guide. Use `export_grob_component()` for a PNG of the full figure. Use `export_ggplot_components()` to separate legends and colorbars with `legend_aesthetics` and `colorbar_aesthetics`. Use `grDevices::cairo_pdf` for vector PDF, `svglite::svglite` for SVG, and optionally `ragg::agg_tiff` for TIFF. Set the font in the theme, individual text layers, and export device.

### 3.3 Inspecting the final figure before delivery

**Acceptance criterion for the complete figure.** Review each text element, annotation, legend, and decorative element. By default, remove anything that can be omitted while still conveying the scientific information accurately.

Review the entire figure even after a local change, including existing row and column headings, shared legends, colorbar labels, and panel labels. Compare the panels with the caption and remove repeated explanations and unnecessary prefixes. Readers should still be able to identify the comparison, read values and scales, and match colors, symbols, and region markers to the correct panels and data.

Inspect the figure at the final placement size. Check the main comparison and reading order first, then inspect the labels, plot boundaries, markers, and overlaps in each panel. Verify that the legends match the data and check for font substitutions, clipping, and raster sharpness. When delivering a manuscript or slide deck, examine scaling and line wrapping on the actual pages or slides. After correcting an issue, review the affected panels and the complete figure again.

## 4. Assembling manuscript figures in draw.io

Use draw.io to arrange the entire layout and shared annotations. For panel letters in multipanel results figures, follow Section 5.2. For methods overviews, follow Section 5.4. When revising an existing layout, replace the relevant elements in the original `.drawio` file wherever possible. Preserve elements outside the scope of the revision.

### 4.1 From individual panels to a complete figure

1. **Prepare the source material.** Match each panel to its source figure as described in Section 5. For statistical plots, line drawings, and vector schematics, prefer SVG exports from the original plotting objects. Use PNG files at their original resolution for micrographs, tissue sections, and dense data layers. Preserve axes, ticks, error bars, and essential marks tied to data coordinates. Extracted legends and colorbars must retain the color mapping of their source panels.
2. **Set up the canvas.** Set the page to the final width. Reserve space only for the labels and legends in use. Arrange panels with the alignment, even spacing, and snapping tools. Use guides and grids only for positioning during editing. Preserve aspect ratios and align panels by the edges of the plotting areas.
3. **Edit individual objects.** [Embed each data panel in draw.io](https://www.drawio.com/docs/manual/insert/add-images/) as a separate image. Name objects by content and source so they are easy to find while editing. Each ordinary SVG or PNG imports as one image object. To change points, lines, axes, or statistical values inside a panel, re-export it from the source plotting object. Use native draw.io text for visible panel letters, row and column headings, and shared annotations. Embed a shared legend as a separate image or use native symbols and text when individual entries need to remain editable.
4. **Annotate and group.** Use native objects for features such as region boxes on an overview image and region identifiers on magnified views. Position them using the source image coordinates. Retain precise geometric annotations already in the source image. Group each image with its annotations while keeping text and markers individually editable. Reposition markers if a replacement image changes the crop, padding, or scale. Place shared elements on a separate layer.
5. **Export.** Keep the editable `.drawio` source file and deliver the full figure as a PDF by default. When exporting at page size, preserve the specified margins. When cropping to content, recheck the actual placement size. Turn off grids, headers, footers, and extra decoration. When using a local installation of Times New Roman, prefer local export or [printing to PDF locally](https://www.drawio.com/docs/manual/export/export-to-pdf/). Check the final glyphs, panel proportions, cropping, and image sharpness.

### 4.2 When the user requests PowerPoint

- Arrange panels, legends, colorbars, and captions for the final slide dimensions. Preserve the original numbering scheme. Use editable text for figure titles, captions, and existing panel letters.
- Keep the original aspect ratio of raster panels. Use native PowerPoint objects for text, arrows, connectors, and shapes that require individual editing.
- Import the required functions from [ppt_figure_assembly.py](script/ppt_figure_assembly.py). Explicitly pass `font="Times New Roman"` to `add_text()`, `add_panel()`, and `add_figure_page()`. Pass `color="000000"`, `letter_color="000000"`, and `text_color="000000"` to those functions, respectively. Use `add_guide()` to place a legend or colorbar image. Set the text inside the image in the source figure.

## 5. Designing multipanel figures and refining existing figures

### 5.1 Choosing panels for the comparison

State the question the entire figure should answer in one sentence. Assign each panel one task for the reader and identify the corresponding samples, variables, controls, and data sources. Make the main comparison and its variability easy to see first. Then arrange the local details and controls needed to explain the differences. Each additional panel should contribute a comparison that directly addresses the research question and is absent from the main plot. Omit statistical sidebars, miniature bar charts, and conclusion boxes that repeat numbers in the text. Use the space for the main data and local detail. Show all samples, conditions, and discordant results required by the study design.

| Reader’s task | Suggested layout | Details to compare directly |
|---|---|---|
| Compare methods on the same samples | Use a wide panel on the left for paired results by sample and a panel on the right for differences and their intervals | Method order, paired IDs, direction of improvement, and the zero line for differences |
| Interpret a relationship between cells in tissue | Place an overview image beside a magnified view of the same region. Arrange comparisons across samples separately according to the research question | Sample IDs, cell colors, region boxes, scale bars, and neighborhood extent |
| Compare markers or conditions | Use rows for samples or conditions and columns for channels or annotations. Give each row and column a single heading | Orientation and crop of the same field of view, display range for the same channel |
| Trace individual heterogeneity from an overall result | Place a wide plot of the overall distribution above aligned subgroup effects and sample sizes | Common metric, group order, interval definitions, and independent sample counts |
| Explain a methodological improvement and show the key result | Design a methods overview as described in Section 5.4 | Where the reference and proposed methods diverge and how that difference appears in the output |

### 5.2 Canvas, alignment, and legends

1. **Allocate space.** Determine the final dimensions using Section 3.1. One option is to divide the available width into 12 equal units and allocate them as 8 + 4, 6 + 6, or 4 + 4 + 4. Give more space to panels with dense curves, long labels, or cell boundaries that readers need to distinguish. Let the smallest detail readers must resolve determine the panel size.
2. **Calculate usable width.** For equal-width panels, each panel’s width is `(total width − sum of left and right margins − sidebar width − sum of all gaps) / number of panels`. For example, with 178 mm of usable width and a 2 mm gap between adjacent columns, each of three columns measures 58 mm. Reserve space for titles, legends, colorbars, and axis labels before placing the panels.
3. **Align plotting areas.** Within a row, align the upper edges, lower edges, or a common baseline of the plotting areas. Within a column, align axes or image boundaries. When axis label widths vary, allow enough space for the widest label in that column. Use smaller gaps within groups than between groups. Keep row and column headings close to their panels. Preserve the original aspect ratios of photographs and spatial maps.
4. **Label panels in multipanel results figures.** Label independently cited panels in reading order. Add the labels once during assembly. Place them in the white margin at the upper left of each panel by default. Keep font size, case, weight, and relative position consistent. Region identifiers locate specific areas. For one magnified view per overview image, use adjacent placement and a region box to show the correspondence. For multiple crops from one image, give each box and its magnified view the same region identifier.
5. **Consolidate legends and scale information.** Share a legend or colorbar only when colors, shapes, physical dimensions, transformations, ranges, and category meanings match. Order discrete legend entries in reading order. Place continuous colorbars near the relevant panels and label endpoints, units, and any necessary midpoints. For a few entries, consider labeling the objects directly. Retain indicators of clipping, missing data, and independent scales.

### 5.3 Adapting a reference figure and refining the layout

- When working from a reference figure, first determine the relative areas of primary and secondary elements, reading order, plot frame positions, row and column gaps, font size hierarchy, and legend placement. Adapt these relationships to the current data and label lengths. Use categories, trends, significance results, and sample sizes from the current analysis.
- Before refining the figure, fix the correspondence between data and panels, statistical definitions, pairings, coordinate transformations, and existing color meanings. Adjust panel sizes and white space first, followed by axes, labels, and legends. Fine-tune marker diameters, line widths, colors, and output format last. Resolve duplicate titles, legends, and panel labels in the source plotting objects.
- Compare the original and revised figures at the same final width. When zoomed out, the main comparison should be apparent. At final size, the smallest text and key data points should be legible. Zoom in to check image boundaries, marker placement, and cropping. If elements overlap, first move the text or enlarge the panel. Preserve the actual positions of data points.

### 5.4 Composing Figure 1 and designing a methods overview

#### 5.4.1 Decide what readers should see first

Figure 1 can introduce the study design, explain a methodological contribution, or present the main finding directly. Identify one central message using Section 0. Decide which objects readers should compare side by side, which steps follow a sequence, and which details need magnification. If separate panels must each supply evidence for the main finding, assemble the figure according to Sections 5.1–5.2. Choose dimensions and explanatory text separately for the first figure in the main text and a graphical abstract submitted as a separate item.

For a paper that improves a method, prefer one continuous overview linking **the subject of the study → the problem the existing method encounters → the key operation that changes → the observable result**. This sequence guides the narrative. The layout can combine shared steps so readers can compare the problem and the improvement at the same point. The four elements need no separate labeled boxes.

#### 5.4.2 Choose the main layout to match the relationships

| Layout | When to use it | Composition |
|---|---|---|
| Linear flow | The steps from input to output follow a clear sequence | Arrange steps left to right or top to bottom. Keep the same object visible across adjacent steps and emphasize the transformation that actually occurs. |
| Parallel comparison | Methods or conditions address the same task | Show the shared input once. Align key operations and outputs. Use two rows or two columns for the two orientations of this layout. |
| Nested magnification | Readers need to inspect the same object at different scales | Locate the region in the overview image and place its magnified view next to it. Keep object identity, orientation, and color consistent. Calibrate acquired images according to Section 6. |
| Converging branches | Multiple data streams or computations produce a joint result | Identify the source of each branch. Join the branches at the actual fusion step. Retain separate outputs for paths that produce independent results. |
| Hub and spoke | A single core method supports several independent applications | Place the shared method in the center and the applications at the same level around it. Use spacing and connections to show how they relate to the method. Keep the applications visually independent of any sequence. |
| Cycle | A process involves feedback, iterative updates, or periodic behavior | Show where the process returns and what information feeds back. For iterative algorithms, include the stopping condition and final output as needed. |

#### 5.4.3 Combining layouts and establishing a visual hierarchy

- **Choose the main layout first, then add necessary local relationships.** For example, when comparing two spatial analysis methods, use an overview image and one magnified view on the left to establish the common input. Align the key operations of the two methods in two rows in the middle. Place the measured results for the same metric on the right of each row. Readers can follow each method along a row and compare the same step down a column. For a single method, follow its actual workflow and omit invented controls.
- **Prefer a parallel comparison for methodological improvements.** By default, put the reference method in the top row and the proposed method in the bottom row. For a vertical reading direction, place the reference on the left and the proposed method on the right. Give both paths equal visual weight. Preserve relative positions, shapes, and color meanings for unchanged objects. Highlight differences in the extent of selection, connectivity, or distributions. Use common scales for results as described in Section 1.
- **Give the most space to differences that determine the conclusion.** Make the key operations and results distinguishable at final size before allocating space to background and supporting information. Adjust proportions to the content. Omit connectors where proximity and alignment convey the relationship. Use arrows for directed processes or dependencies and region boxes with leader lines for magnified views.
- **Distinguish illustrations from measurements.** When the two appear side by side, identify them with short labels. State the source, selection criteria, and scope of the examples in the caption. Retain measurements that are similar or show effects in opposite directions. If measurements are unavailable, show only the form of the output.

#### 5.4.4 Labeling and reviewing the overview

- **Keep explanations in the figure brief.** Retain method and object names, short labels, legends, units, and thresholds needed to read values. Omit full sentences that repeat the workflow, step headings, judgments of relative merit, and conclusion boxes. Put mechanistic explanations and statistical details in the caption or main text. Include variables, equations, and dimensions only when readers need them to identify key operations.
- **Omit panel letters such as A, B, and C by default.** Use method names or positions to identify successive steps, comparison paths, and adjacent outputs. The main text can cite the figure as a whole. Add panel letters only when the user or target journal explicitly requires them. Retain sample IDs, necessary region labels, and mathematical variables according to their respective meanings.
- **Review at the final width.** Cover the caption and check whether readers can locate the study subject, recognize the core operation, and follow it to the corresponding output. In comparison figures, check that readers can also see the problem with the original method, where the method changed, and the measured difference. If the figure needs long sentences to make sense, revise the layout and visual encoding first.

## 6. Microscopy, spatial omics, and local quantification

### 6.1 Choose a representation based on the source data

| Available input | What to show | Plotting considerations |
|---|---|---|
| Raw multichannel pixels and acquisition metadata | Single-channel intensities, a pseudocolor composite, or a tissue background | Retain channel names, pixel dimensions, display ranges, and the mapping from channels to pseudocolors. |
| An instance segmentation label image and per-cell annotations | Cell types, features, or states colored within segmented cell boundaries | Match the cell table using both image ID and segmentation label. Distinguish the background, unmatched regions, and unclassified cells. |
| Cell centroids or sequencing capture spots | A spatial scatter plot or a capture spot overlay | Fix the aspect ratio and explain what the point diameter represents. Circles mark sampling locations. Drawing cell outlines requires segmentation data. |
| Previously computed predictions, spatially smoothed values, or neighborhood results | A prediction map, spatial field, or neighborhood overlay | Identify the quantity predicted or summarized, its units and spatial extent, and how it corresponds to the map of observations. |

### 6.2 Alignment, color, and scale

- **Coordinates.** Align image IDs, cell IDs, coordinate origins, axis directions, and units. Check how pixel row and column indices map to spatial coordinates `(x, y)`. Apply the same spatial transformation to the base image, label image, points, region boxes, and neighborhood circles when cropping, rotating, flipping, registering, or scaling. Use nearest-neighbor resampling for label images to preserve integer labels.
- **Intensity.** For quantitative comparisons of the same channel across samples, use comparable acquisition conditions, preprocessing, and display ranges. Report background processing, transformations, clipping, and saturation ranges. Label each channel’s range when enhancing channels independently. Place the single-channel views needed to interpret overlap alongside the composite. Preserve the original image and pixels used for analysis. Apply brightness and contrast adjustments to the entire displayed image.
- **Scale bars.** Calculate horizontal scale bar length as `target length (µm) / original horizontal pixel size (µm/px) × horizontal display scale factor`. Display nonsquare pixels according to their physical dimensions. Calculate the bar length separately for each overview and magnified view. When physical calibration is unavailable, use pixel units with a documented basis. Use light colors for scale bars and region markers over dark areas. Place pure black text on a light background or in the margin outside the image.
- **Image integrity.** Retain the original field of view and document the source of each crop. Explicitly mark stitched fields, noncontiguous lanes, and reused controls. Never alter measured content through generative image completion, local retouching, object removal, or hand-drawn additions to cell boundaries.

### 6.3 Lay out overviews and enlarged regions

1. Show the tissue boundary and selected regions in the overview. Specify the position and dimensions of each crop in source image coordinates. Draw a box around the exact area cropped. Use predefined regions or selection criteria, retain areas near the edges, and disable automatic center cropping that disregards the target location.
2. Preserve the orientation and cell colors of the overview in the magnified view. Use the same crop for every channel. Draw neighborhood circles at the measured radius, with lines clear enough to see without obscuring cells. To display whole-image analysis results in a crop, first extract the target objects from the full results and retain neighborhood relationships across crop boundaries.
3. When comparing several signals in the same tissue, arrange samples in rows and channels, cell types, and magnified views in columns. Put only the sample ID at the start of each row. Show each column heading and each channel’s colorbar once. Size the panels so readers can distinguish cell boundaries, target cells, and neighborhood relationships at the final width.
4. Add a statistical panel only when the figure calls for a quantitative comparison across samples. Include all samples that meet the predefined criteria and identify the source of the example fields. State the statistical unit and each proportion’s numerator and denominator in the caption. Specify how the values were aggregated, whether by patient, by averaging cores with equal weights, or by pooling cell counts.

**Example of a spatial figure.** Arrange four tissue cores in four rows, one per row. Panels A–C show three protein signals. A white box in D marks the region enlarged in E, where a white circle indicates the neighborhood radius. Place a shared cell type legend at the bottom. List the observed count, denominator, and expected count for each core in row order in the caption. Summarize the differences in the main text.

## 7. Choose Python or R packages by plot type

Choose the Python or R column based on the available data objects, the project language, and the statistical definitions the figure must preserve. Prefer the specialized plotting interfaces already in use in the project. Adjust the theme, dimensions, and export settings. The tables list functions for generating plots. When summary values, intervals, or curve coordinates are available, plot them directly to preserve the original results. For complete manuscript figures, assemble the finished data panels in draw.io as described in Section 4.

### 7.1 Distributions, groups, and repeated measures

In the Python column, `ax` denotes a Matplotlib `Axes` object. In the R column, functions without a package prefix come from `ggplot2`.

| Comparison and plot type | Python | R | Selection and interpretation |
|---|---|---|---|
| Examine skewness, long tails, or quantiles with a histogram or empirical cumulative distribution plot | `seaborn.histplot`, `seaborn.ecdfplot` | `geom_histogram()`, `stat_ecdf()` | Use the same histogram bin edges. Distinguish counts, proportions, and densities when comparing groups of different sizes. |
| Compare independent groups with box or violin plots overlaid with raw observations | `seaborn.boxplot` or `violinplot` with `stripplot` | `geom_boxplot()` or `geom_violin()` with `geom_jitter()` | Favor individual points for small samples. Jitter only along the categorical axis. Suppress duplicate outlier symbols when displaying all points. |
| Compare two results for the same unit with a paired dot plot or dumbbell plot | `ax.hlines` with `ax.scatter` | `geom_segment()` with `geom_point()` | Connect the two values by unit ID. Keep the direction consistent and retain the observed point when its partner is missing. |
| Show longitudinal trajectories with individual line plots | `seaborn.lineplot(units="id", estimator=None)` | `geom_line(aes(group=id))` | Sort by actual time and break lines at missing visits. Plot group estimates and intervals separately. |
| Show existing estimates and intervals with a point-range plot or shaded band | `ax.errorbar`, `ax.fill_between` | `geom_pointrange()`, `geom_ribbon()` | Define the interval. For `errorbar`, calculate each error length as the distance between the estimate and the corresponding endpoint. |
| Compare two continuous variables with a scatter plot or hexagonal binning plot | `ax.scatter`, `ax.hexbin` | `geom_point()`, `geom_hex()` | When points overlap heavily, show counts per bin. Retain the units and bin scale. |
| Assess agreement between two measurements with a difference-versus-mean plot | `ax.scatter` with `ax.axhline` | `geom_point()` with `geom_hline()` | Plot the mean of the two measurements on the x-axis and the signed difference on the y-axis. Mark the previously calculated bias and limits of agreement. |
| Compare counts or composition with bar charts or proportional stacked bars | `ax.bar`, `ax.barh` | `geom_col()` | Use existing counts or proportions, label the denominator for each group, and keep the group and stacking orders consistent. |

### 7.2 Model evaluation, clinical outcomes, and subgroups

| Comparison and plot type | Python | R | Selection and interpretation |
|---|---|---|---|
| Assess classification discrimination with an ROC curve | `sklearn.metrics.RocCurveDisplay.from_predictions` | `yardstick::roc_curve()` with `ggplot2::autoplot()` | Pair true labels with continuous scores. Use the same positive class, sample set, and score direction across comparisons. |
| Assess positive case detection with a precision–recall curve | `sklearn.metrics.PrecisionRecallDisplay.from_predictions` | `yardstick::pr_curve()` with `ggplot2::autoplot()` | Report the positive class prevalence. Identify whether the calculation gives average precision (AP) or the area obtained by trapezoidal integration. |
| Examine classification errors with a confusion matrix | `sklearn.metrics.ConfusionMatrixDisplay` | `yardstick::conf_mat()` with `ggplot2::autoplot()` | Label the true and predicted axes. Specify whether the entries are counts or values normalized by true or predicted class. |
| Assess predicted probabilities with a calibration curve | `sklearn.calibration.CalibrationDisplay.from_predictions` | `probably::cal_plot_breaks()` | Use probabilities and outcomes. Align the binning strategy, boundaries, and sample counts per bin. Retain the ideal calibration line. |
| Compare retrieval depths with Recall@k, Precision@k, or a ranking curve | `ax.step`, `ax.plot` | `ggplot2::geom_step()`, `ggplot2::geom_line()` | Specify the query unit, candidate set, k, and aggregation method. Preserve the original discrete values of k. |
| Show survival follow-up with Kaplan–Meier curves and numbers at risk | `lifelines.KaplanMeierFitter.plot_survival_function`, `lifelines.plotting.add_at_risk_counts` | `survival::survfit()`, `survminer::ggsurvplot(risk.table=TRUE)` | Use the existing survival analysis results. Check the time origin, event definition, censoring, time units, and time points in the risk table. |
| Compare subgroup effects with a forest plot | `forestplot.forestplot` | `forestplot::forestplot()` | Use the same scale for estimates and both limits. HRs, ORs, and RRs typically use a logarithmic axis with a reference value of 1. For effects already expressed as logarithms, use 0 as the reference. |

### 7.3 Single-cell data, spatial omics, and microscopy

| Plot type and input | Python | R | Selection and interpretation |
|---|---|---|---|
| Categorical UMAP of cell types or batches | `scanpy.pl.umap`, `scanpy.pl.embedding` | `Seurat::DimPlot()` | Reuse the saved embedding and original cell IDs. See Section 1.1 for layout. |
| Continuous feature map of gene expression, protein abundance, or scores | `scanpy.pl.umap(color=...)` | `Seurat::FeaturePlot()` | Specify the expression matrix, layer, and clipping range. Share a color scale across groups for each measure. |
| Marker dot plot across cell populations | `scanpy.pl.dotplot` | `Seurat::DotPlot()` | Explain the proportion of positive cells encoded by dot size and the threshold for positivity. Define the mean encoded by color and indicate whether scaling is per gene. |
| Matrix of expression values summarized by population | `scanpy.pl.matrixplot` | `ComplexHeatmap::Heatmap()` with the population summary matrix | Define the statistic and denominator for each entry. Keep gene and population order fixed. |
| Per-cell expression heatmap | `scanpy.pl.heatmap` | `Seurat::DoHeatmap()` | Use a per-cell matrix. Describe ordering, sampling, and the dimension along which values were standardized. |
| Existing trajectories and pseudotime | `scanpy.pl.umap(color="dpt_pseudotime")` | `monocle3::plot_cells(color_cells_by="pseudotime")` | Select the precomputed field in the data object. Mark the starting point and direction. Encode sampling time separately. |
| Spatial scatter plot of cell centroids | `ax.scatter` with `ax.set_aspect("equal")` | `ggplot2::geom_point()` with `coord_fixed()` | Use consistent axis directions, units, and point diameters. Invert the y-axis if the coordinate system requires it. |
| Spatial groups or intensities at capture spots over a tissue image | [`squidpy.pl.spatial_scatter`](https://squidpy.readthedocs.io/en/stable/api/squidpy.pl.spatial_scatter.html) | `Seurat::SpatialDimPlot()`, `Seurat::SpatialFeaturePlot()` | Match the section ID, base image resolution, scale factor, and capture spot diameter. |
| Instance masks and a cell table, with colors applied to the segmented regions | [`squidpy.pl.spatial_segment`](https://squidpy.readthedocs.io/en/stable/api/squidpy.pl.spatial_segment.html) or `render_labels` in `spatialdata-plot` | [`cytomapper::plotCells()`](https://bodenmillergroup.github.io/cytomapper/reference/plotCells.html) | Match mask labels to `seg_cell_id` or the corresponding `img_id` and `cell_id` columns. Retain regions with missing annotations. |
| Raw imaging channels and composites | `render_images` in [`spatialdata-plot`](https://spatialdata.scverse.org/projects/plot/en/stable/notebooks/tutorials/getting_started.html) | [`cytomapper::plotPixels()`](https://bodenmillergroup.github.io/cytomapper/reference/plotPixels.html) | Use the raw pixel layers. Fix channel order, pseudocolor assignments, and the display range for each channel. |
| Source image crops, magnified views, and scale bars | [FigureFlow image panels](https://figureflow.readthedocs.io/en/latest/api_image_panel.html) | Crop with `cytomapper` and `EBImage`. Set the viewport for spatial plots in `ggplot2` with `coord_fixed()`. | Prepare detail views using known coordinates and pixel calibration. Align the overviews and magnified views in draw.io. |

### 7.4 Multiomics, bioinformatics, and molecular figures

| Plot type and input | Python | R | Selection and interpretation |
|---|---|---|---|
| Correlation matrix or distance heatmap | `seaborn.heatmap` | `ComplexHeatmap::Heatmap()` | Center the correlation color scale at 0 and use a sequential scale for distances. Retain the corresponding axis labels when showing half a matrix. |
| Heatmap with multiple layers of row and column annotations | `PyComplexHeatmap.ClusterMapPlotter` | `ComplexHeatmap::Heatmap()`, `HeatmapAnnotation()`, `circlize::colorRamp2()` | Fix the sample order, dendrograms, transformation axes, and annotation mappings. Avoid reclustering that changes the alignment. |
| Volcano plot for differential analysis | `Matplotlib` with `adjustText` | `EnhancedVolcano::EnhancedVolcano()` | Use the established effect sizes and raw or adjusted P values. Match the thresholds to the selection criteria and label the upper display limit. |
| Enrichment dot plot for overrepresentation analysis | `gseapy.dotplot` | `enrichplot::dotplot()` | Specify the gene set source, denominator of the proportion, hit count, and adjusted P value. |
| Enrichment curve for ranked gene set analysis | `gseapy.gseaplot` | `enrichplot::gseaplot2()` | Use the existing ranked list, gene set hit positions, and running enrichment score. |
| UpSet plot of intersections among multiple sets | `upsetplot.UpSet` | `ComplexUpset::upset()` | State whether objects were deduplicated and whether intersections are exclusive or inclusive. Label the total size of each set. |
| Sankey or alluvial diagram of flows between categories | `plotly.graph_objects.Sankey` | `ggalluvial::geom_alluvium()` | Use matched objects or a table of flows. Map flow widths to actual counts or proportions and indicate the direction of flow. |
| Gene, protein, or cell interaction network | `networkx.draw_networkx` | `ggraph::ggraph()` with `geom_edge_link()` | Fix the node layout. Describe the source, direction, weight, and selection criteria for edges. |
| Chord diagram summarizing pairwise connections | `pycirclize.Circos.chord_diagram` | `circlize::chordDiagram()` | Use predefined groups for rows and columns. Fix the sector order and map ribbon width to the magnitude of each connection. |
| Genomic intervals and multitrack signals | `pyGenomeTracks` | `Gviz::plotTracks()` | Align the reference genome build, coordinate origin, interval boundaries, and signal scales. |
| MS/MS mirror plot for spectral matching | `Spectrum.plot_against()` in `matchms` | `Spectra::plotSpectraMirror()` | Label the precursor, ion form, mass-to-charge ratio, intensity normalization, and peak matching tolerance. |
| Small-molecule structures or comparisons of candidate compounds | `Draw.MolsToGridImage()` in `RDKit` | `rcdk::view.image.2d()` | Retain compound IDs, bond types, charges, and stereochemistry. Highlight corresponding atoms using the same criteria. |

### 7.5 Layout and annotation within a panel

- **Facets with shared axes.** In Python, use `seaborn.FacetGrid` or Matplotlib’s `subplot_mosaic` with `layout="constrained"`. In R, use `ggplot2::facet_grid()` or `facet_wrap()`. Group subplots that share axes within a single data panel. Set export margins to suit the final figure layout.
- **Dense labels.** Use `adjustText.adjust_text` in Python or `ggrepel::geom_text_repel()` in R. Select labels by scientific criteria, then position them after setting panel dimensions and axis limits. When necessary, use short black leader lines to connect labels to their original points.
- **Color palettes and statistical plot themes.** Python options include `matplotlib.colormaps`, `seaborn.color_palette`, and the specialized plots in `cnsplots`. R options include `viridisLite`, `RColorBrewer`, and `ggplot2::theme()`. After applying a third-party theme, format text and lines according to Section 0. Disable automatically added statistical tests and unrelated annotations.

## 8. Ready-to-use plotting prompts

Replace the bracketed placeholders with details of the current task. Identify the task before choosing the plot type. Use Section 8.1 for design only and Section 8.9 for review only. Both leave files unchanged. Use Sections 8.2–8.5 to draw data panels, Section 8.6 to assemble existing components, and Sections 8.7–8.8 to adapt a reference layout or refine a figure. Use Section 8.10 to explain the internal steps of an algorithm and Section 8.11 to summarize a method’s contribution.

The common style instructions cover visual appearance only. Apply the layout and labeling rules in Section 5.4 when designing, reviewing, assembling, or refining a methods overview. If the requested deliverables are data panels alone, stop after exporting them. For a complete figure, follow Section 4 and the requested scope of delivery. When using a prompt on its own, you can append the following style instructions.

```text
Set all figure text in Times New Roman in pure black. Use pure black for axes, ticks, and necessary reference lines. On dark images, use white or other light colors for region boxes, neighborhood circles, and scale bar lines. Place black labels on a light background or in the margins. Emphasize the main comparison through alignment, spacing, and relative size. Remove decorative horizontal and vertical lines, borders, background shading, and shadows. Keep only the marks needed to read values, identify objects, and locate regions. Prefer the caption or main text for detailed statistics. Check font sizes and fine details at the final width.
```

### 8.1 Design a main figure for a manuscript

```text
Design a main figure using [plot type] to answer [scientific question]. The available material is [sources and main results]. Set the final width to [mm]. Summarize what the reader should see at first glance. For Figure 1, choose the main layout according to Section 5.4 and explain the visual focus and any necessary local groupings. For a multipanel results figure, list each panel’s purpose for the reader, data source, statistical unit, necessary controls, plot type, and plotting function. Propose one draw.io layout with usable dimensions, legend positions, and reading order. Identify information that can be combined and conditions that must remain explicit. Return only the design plan in the chat.
```

### 8.2 Plot paired results and uncertainty

```text
Use [Python or R] to read [data table]. Match [metric and units] for [condition 1] and [condition 2] by [unit ID]. Show each unit in a paired dot plot. Show differences in [direction] with intervals as defined by [existing interval definition]. Retain the original points and outliers and use [existing statistical results]. Draw a thin black reference line at zero difference. Record the number of valid pairs and how missing observations were handled for the caption. Export a panel at [width × height in mm] for embedding in draw.io. Leave panel letters off the source plot.
```

### 8.3 Plot a single-cell embedding and markers

```text
Use the saved [embedding name] in [AnnData or Seurat object] and align [annotation fields] by [cell ID]. Reuse point positions, display limits, and aspect ratio across annotations of the same embedding. Apply [existing color mapping] to the groups. Draw a dot plot in [gene or protein order]. Specify the expression layer, positivity threshold, statistic encoded by color, and denominator of the fraction encoded by dot size. Use native Scanpy or Seurat plotting functions. Export panels and shareable legends separately. Assemble them in draw.io only if a complete figure is requested.
```

### 8.4 Draw an omics heatmap with group annotations

```text
Use [matrix] and [annotation table] to plot a heatmap of [row entities] × [column entities], aligned by [ID]. Reuse [existing order or dendrogram] and [transformation method]. Label [groups] across the top and [features of interest] along the side. Select palettes by variable type. Distinguish zeros, missing values, and values outside the display range. Clearly label colorbar units and state the dimension along which the transformation was applied. Prefer ComplexHeatmap or PyComplexHeatmap. Keep text and annotations legible and export the panel at [dimensions].
```

### 8.5 Show tissue overviews and magnified views

```text
Use [original images], [segmentation masks], and [cell annotation table]. Match cells by [image ID, label ID]. Color segmented regions with cytomapper or Squidpy. Extract the same field of view using [crop coordinates and units in the original image] and mark it in the overview with a thin, light-colored box. Outline the neighborhood in the magnified view using [radius and units]. Calculate each scale bar separately using [pixel calibration]. Keep orientation, colors, and channel display ranges consistent between the overview and magnified view. For a complete figure, use draw.io to arrange samples in rows and channels, cell types, and magnified views in columns. Place each overview next to its magnified view. Label each row only with the sample ID at the start. Keep region markers editable. Omit the statistical sidebar and retain sample-level statistics in row order for the caption or main text.
```

### 8.6 Assemble existing panels in draw.io

```text
In draw.io, assemble [asset names and paths] in [existing file or new page]. Set the final width to [mm] and spacing to [mm]. The main comparison is [content]. Arrange the existing components according to [figure type]. Lock their aspect ratios and align them by the actual axes frames or image boundaries. Merge legends only if their meanings, mappings, and ranges match. Name components by content. Create necessary labels and region markers as native objects and group them with the corresponding base images. Follow the numbering conventions for the selected figure type. For changes to data or text within embedded graphics, identify the source plot and the location to edit. Deliver [filename].drawio and a PDF with the same base name. Check legibility at the final size.
```

### 8.7 Adapt a layout from a published figure

```text
Adjust [target figure] using [reference figure] as a layout reference. Identify the area ratio of primary to secondary elements, spacing, alignment, text hierarchy, and legend positions. Reallocate space for [target width]. Choose numbering and explanatory text according to what readers need to see in the target figure. Preserve the statistical definitions, category mappings, samples, and values in [project data and results]. Redraw only the parts within the requested scope that need adjustment. Complete the layout in draw.io and compare readability before and after at the same width.
```

### 8.8 Refine an existing figure

```text
Address [specified issues or scope] in [source figure or .drawio file] and preserve [approved elements]. Inspect the figure at its final width for obscured content, misalignment, undersized text, and repeated information. Adjust the layout and methods diagrams in draw.io. Edit axes, data marks, and statistical annotations within data panels in the corresponding Python or R source plots. Preserve the values, coordinate transformations, grouping, and pairing. Deliver the finished figure according to [output requirements] and briefly identify where you made changes.
```

### 8.9 Review an assembled figure without editing it

```text
Review [PDF or preview] and [corresponding results or caption] at [final width]. Describe what is immediately visible. Use Section 5.4 to assess whether the Figure 1 layout reflects the relationships among its elements. Check the visual focus, reading order, and essential labels in the methods overview. For comparisons, also check that readers can see the key differences directly. For results figures, verify the samples, statistical units, scale bars, region markers, legends, and values in each panel. Review the entire figure according to Section 3.3, including unchanged areas and shared legends. Identify elements that can be removed, explanations that can move to the caption, and details that could be enlarged. List findings in order of impact. For each, give the location, problem, consequence, and smallest recommended change. Return only review comments.
```

### 8.10 Draw an editable, detailed algorithm workflow

```text
Use [actual method steps or code description] to draw the algorithm from [input] to [output] with native draw.io objects. Arrange the operations and branches needed to explain [key mechanism] along one main direction. Use arrows for data flow or dependencies. Label only the variables, units, or dimensions needed to understand the computation. Align similar operations and minimize crossing lines, nested boxes, and repeated text. If measured examples are available, embed [existing figures] and distinguish them from conceptual diagrams. Keep text, nodes, and connectors editable. Deliver .drawio and PDF files.
```

### 8.11 Draw a methods overview

```text
Follow Section 5.4 to draw a methods overview at a width of [mm]. Focus on [main message]. Choose the main layout based on [relationships among the study objects, key operations, and outputs] and reuse [existing materials]. When comparing methods, favor a parallel layout. Draw the shared input once and align [steps that differ between the reference and proposed methods] and [measured results for the same metric]. Add local detail only where needed to explain scale or computational dependencies. Retain only [essential short labels and marks for reading values] in the figure. Omit panel letters by default. Hide the caption and check the main message and reading order at the final width. Assemble the figure in draw.io and deliver [filename].drawio and a PDF with the same base name.
```

### Design and software references

- **Choosing a layout for Figure 1.** [The Node’s illustrated layout guide](https://thenode.biologists.com/how-to-graphical-abstract/education/) and [BioRender’s design course](https://www.biorender.com/learn/anatomy-of-a-figure-from-biorender-templates-to-graphical-abstracts) illustrate reading direction, magnified views, and parallel comparisons. Compare the [split-workflow](https://www.biorender.com/template/split-workflow-layout) and [radial](https://www.biorender.com/template/circular-diagram-with-8-sections-layout) layouts for ways to depict different connections.
- **Visual hierarchy and panel identification.** [Caltech’s scientific figure handout](https://writing.caltech.edu/documents/34268/HWC_Handout_Designing_effective_figures_-_2025.pdf) describes how position, area, and scale affect interpretation. [Wilke, Chapter 21](https://clauswilke.com/dataviz/multi-panel-figures.html) compares facets identified by row and column labels with independent panels that need individual references.

- [nature-figure](https://github.com/Yuan1z0825/nature-skills/blob/main/skills/nature-figure/references/multipanel-evidence-architecture.md) and [figure-composer](https://github.com/WangHuiNEU/open-science-toolkit/blob/main/skills_assets/figure-composer/SKILL.md) offer approaches to defining the research question, assigning each panel a purpose, and analyzing the design of a reference figure.
- [polish-sci-figures](https://github.com/zhoy0409-debug/polish-sci-figures/blob/main/skills/polish-sci-figures/SKILL.md) and [cns-plot](https://github.com/stanfish06/skillquarium/blob/master/skills/cns-plot/SKILL.md) cover final dimensions, visual refinement, and compact statistical plots.
- [standardize-sci-images](https://github.com/zhoy0409-debug/polish-sci-figures/blob/main/skills/standardize-sci-images/SKILL.md), [Journal Figure Studio](https://github.com/panxiande/journal-figure-studio/blob/main/journal-figure-studio/archetypes/image-plate-quant.md), and [FigureFlow](https://github.com/maxschelski/figureflow) give examples of channel processing, magnified views, and pairing images with quantitative results.
