"""Assemble PNG panels and editable captions with python-pptx and Pillow.

Set the presentation size before adding pages. Distances are in millimetres,
font sizes are in points and colors are six-digit RGB strings. Default footer
geometry follows the actual slide size and preserves the portrait A4 layout.
"""

from pathlib import Path

from PIL import Image
from pptx.dml.color import RGBColor
from pptx.util import Mm, Pt


def add_text(
    container,
    text,
    x,
    y,
    width,
    height,
    size=7.3,
    bold=False,
    *,
    font="Arial",
    color="222222",
    line_spacing=1.22,
):
    """Return an editable text box in slide.shapes or group.shapes."""
    shape = container.add_textbox(Mm(x), Mm(y), Mm(width), Mm(height))
    frame = shape.text_frame
    frame.clear()
    frame.word_wrap = True
    frame.margin_left = frame.margin_right = 0
    frame.margin_top = frame.margin_bottom = 0
    paragraph = frame.paragraphs[0]
    paragraph.space_before = paragraph.space_after = Pt(0)
    paragraph.line_spacing = Pt(size * line_spacing)
    run = paragraph.add_run()
    run.text = text
    run.font.name = font
    run.font.size = Pt(size)
    run.font.bold = bold
    run.font.color.rgb = RGBColor.from_string(color)
    run._r.get_or_add_rPr().set("lang", "en-US")
    return shape


def add_panel(
    slide,
    path,
    letter,
    x,
    y,
    width,
    *,
    font="Arial",
    letter_size=10,
    letter_color="222222",
    letter_offset=(0, -5),
    letter_bold=True,
):
    """Group a raster panel and its editable label. Offset is (dx, dy) in mm."""
    path = Path(path)
    group = slide.shapes.add_group_shape()
    group.name = f"Panel {letter}: {path.name}"
    picture = group.shapes.add_picture(str(path), Mm(x), Mm(y), width=Mm(width))
    picture.name = path.name
    dx, dy = letter_offset
    label_width = max(5, len(letter) * letter_size * 25.4 / 72)
    label_height = max(4.5, letter_size * 1.25 * 25.4 / 72)
    add_text(
        group.shapes,
        letter,
        x + dx,
        y + dy,
        label_width,
        label_height,
        size=letter_size,
        bold=letter_bold,
        font=font,
        color=letter_color,
    )
    return group


def add_guide(
    slide, path, x, y, center=False, *, width=None, fallback_dpi=600, padding_px=3
):
    """Place a legend or colorbar. Return the picture with editable crop bounds.

    Use the PNG resolution unless width is given. Opaque images use the entire
    canvas. If center is true, x is the horizontal midpoint of the visible guide.
    """
    path = Path(path)
    with Image.open(path) as image:
        image_width, image_height = image.size
        bounds = image.convert("RGBA").getchannel("A").getbbox()
        if bounds is None:
            raise ValueError(f"Guide has no visible pixels: {path}")
        left, top, right, bottom = bounds
        left, top = max(0, left - padding_px), max(0, top - padding_px)
        right = min(image_width, right + padding_px)
        bottom = min(image_height, bottom + padding_px)
        dpi_x, dpi_y = image.info.get("dpi", (fallback_dpi, fallback_dpi))
        dpi_x, dpi_y = dpi_x or fallback_dpi, dpi_y or fallback_dpi
    native_width = (right - left) * 25.4 / dpi_x
    native_height = (bottom - top) * 25.4 / dpi_y
    if width is None:
        width = native_width
    height = width * native_height / native_width
    if center:
        x -= width / 2
    picture = slide.shapes.add_picture(
        str(path), Mm(x), Mm(y), width=Mm(width), height=Mm(height)
    )
    picture.crop_left = left / image_width
    picture.crop_top = top / image_height
    picture.crop_right = (image_width - right) / image_width
    picture.crop_bottom = (image_height - bottom) / image_height
    picture.name = path.name
    return picture


def add_figure_page(
    presentation,
    title,
    caption,
    chinese,
    mapping,
    caption_y=None,
    *,
    margin_x=None,
    bottom_margin=None,
    title_height=None,
    gap=1,
    font="Arial",
    title_size=8.1,
    caption_size=7.3,
    text_color="222222",
    background="FFFFFF",
    layout=None,
):
    """Return a slide with an editable title and caption plus speaker notes.

    caption_y sets the top of the whole footer. A4 portrait defaults are 242 mm
    from the top, 15 mm side margins and 10 mm below the caption. For another
    page size, omit caption_y to scale the footer to the available space.
    mapping associates panel letters with filenames. Pass a specific slide
    layout for custom templates, otherwise use the one with fewest placeholders.
    """
    width, height = presentation.slide_width.mm, presentation.slide_height.mm
    if margin_x is None:
        margin_x = width / 14
    if bottom_margin is None:
        bottom_margin = height * 10 / 297
    if caption_y is None:
        caption_y = height * 242 / 297
    if title_height is None:
        title_height = 8 * title_size / 8.1
    text_width = width - 2 * margin_x
    body_y = caption_y + title_height + gap
    body_height = height - bottom_margin - body_y
    if (
        min(margin_x, bottom_margin, caption_y, gap) < 0
        or min(text_width, title_height, body_height) <= 0
    ):
        raise ValueError("Footer dimensions do not fit the slide.")

    if layout is None:
        layout = min(
            presentation.slide_layouts, key=lambda item: len(item.placeholders)
        )
    slide = presentation.slides.add_slide(layout)
    slide.background.fill.solid()
    slide.background.fill.fore_color.rgb = RGBColor.from_string(background)
    add_text(
        slide.shapes,
        title,
        margin_x,
        caption_y,
        text_width,
        title_height,
        size=title_size,
        bold=True,
        font=font,
        color=text_color,
    )
    add_text(
        slide.shapes,
        caption,
        margin_x,
        body_y,
        text_width,
        body_height,
        size=caption_size,
        font=font,
        color=text_color,
    )
    slide.notes_slide.notes_text_frame.text = (
        chinese
        + "\n\nPanel mapping:\n"
        + "\n".join(f"{letter}: {filename}" for letter, filename in mapping.items())
    )
    return slide
