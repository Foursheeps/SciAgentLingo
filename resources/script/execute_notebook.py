"""Run notebooks with nbclient and nbformat, saving each executed cell in place.

Each file starts a new Jupyter kernel in its own directory. Include prerequisite
cells in the same run. By default only the notebook is updated.
"""

import argparse
import asyncio
import base64
from pathlib import Path
import re
import traceback

import nbformat
from nbclient import NotebookClient


def export_cell_pngs(directory, notebook, index):
    """Write the completed cell's embedded PNGs directly into the target directory."""
    images = [
        output.data["image/png"]
        for output in notebook.cells[index].outputs
        if "image/png" in output.get("data", {})
    ]
    if not images:
        return
    heading = next(
        (
            cell.source.splitlines()[0].lstrip("# ").strip()
            for cell in reversed(notebook.cells[:index])
            if cell.cell_type == "markdown" and cell.source.strip()
        ),
        "figure",
    )
    stem = re.sub(r"[^A-Za-z0-9]+", "_", heading).strip("_")[:75] or "figure"
    directory.mkdir(parents=True, exist_ok=True)
    for number, encoded in enumerate(images, start=1):
        name = f"{stem}_cell_{index:02d}_{number:02d}.png"
        (directory / name).write_bytes(base64.b64decode(encoded))


class StreamingNotebookClient(NotebookClient):
    """Forward kernel streams while nbclient captures notebook outputs."""

    def process_message(self, msg, cell, cell_index):
        if msg["msg_type"] == "stream":
            print(msg["content"]["text"], end="", flush=True)
        return super().process_message(msg, cell, cell_index)


def execute_cells(path, indices=None, kernel_name=None, png_dir=None):
    """Run zero-based cell indices in the specified order in one new kernel.

    Use the notebook's kernel and all code cells when their arguments are omitted.
    Save outputs in place. Set png_dir to the final directory for PNG copies,
    relative to the caller's working directory or absolute. None disables export.
    """
    path = Path(path).resolve()
    if png_dir is not None:
        png_dir = Path(png_dir).expanduser().resolve()
    notebook = nbformat.read(path, as_version=4)
    indices = range(len(notebook.cells)) if indices is None else indices
    client = StreamingNotebookClient(
        notebook,
        timeout=None,
        kernel_name=kernel_name or "",
        resources={"metadata": {"path": str(path.parent)}},
    )

    async def run_cells():
        async with client.async_setup_kernel():
            for index in indices:
                cell = notebook.cells[index]
                if cell.cell_type != "code" or not cell.source.strip():
                    continue
                if client.skip_cells_with_tag in cell.metadata.get("tags", []):
                    continue
                print(f"{path.name}: cell {index}", flush=True)
                try:
                    await client.async_execute_cell(
                        cell, index, execution_count=client.code_cells_executed + 1
                    )
                finally:
                    client.set_widgets_metadata()
                    nbformat.write(notebook, path)
                if png_dir is not None:
                    export_cell_pngs(png_dir, notebook, index)

    asyncio.run(run_cells())


def main(argv=None, default_kernel=None):
    """Run requested paths sequentially. Batch continuation is opt-in."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("notebooks", nargs="+", metavar="FILE")
    parser.add_argument(
        "--kernel", default=default_kernel, help="Override the notebook kernel."
    )
    parser.add_argument(
        "--cells", nargs="+", type=int, metavar="INDEX",
        help="Zero-based positions including Markdown, in the order given for "
             "every file. Defaults to all code cells in document order.",
    )
    parser.add_argument(
        "--export-png",
        dest="png_dir",
        type=Path,
        metavar="DIR",
        help="Copy embedded PNGs unchanged to DIR (relative to the launch "
             "directory or absolute). A batch uses DIR/<notebook stem>/, so "
             "run files with identical stems separately.",
    )
    parser.add_argument(
        "--keep-going", action="store_true",
        help="Continue with the next independent notebook after a failure "
             "and report failed files at the end.",
    )
    args = parser.parse_args(argv)

    batch_export = args.png_dir is not None and len(args.notebooks) > 1
    if args.png_dir is not None and args.png_dir.is_file():
        parser.error("Pass an output directory to --export-png.")
    if batch_export:
        stems = {Path(path).stem for path in args.notebooks}
        if len(stems) != len(args.notebooks) or stems & {"", ".", ".."}:
            parser.error("Use distinct notebook stems or export the files separately.")

    failed = []
    for path in args.notebooks:
        png_dir = args.png_dir / Path(path).stem if batch_export else args.png_dir
        try:
            execute_cells(path, args.cells, args.kernel, png_dir=png_dir)
        except Exception:
            if not args.keep_going:
                raise
            traceback.print_exc()
            failed.append(path)
        else:
            print(f"Completed {path}", flush=True)
    if failed:
        raise SystemExit("Failed notebooks: " + ", ".join(failed))


if __name__ == "__main__":
    main()
