# LayerUndo MCP server

Convert slide images (PNG, JPG, WebP), image-only PDFs and AI-generated slides into editable PowerPoint, with native text boxes, shapes, tables and charts. Read the data behind a chart image into an .xlsx.

This repository describes the hosted server; there is nothing to install.

- Server: `https://layerundo.com/mcp` (Streamable HTTP)
- Auth: OAuth (your MCP client opens a sign-in page), or an API key sent as `Authorization: Bearer lu_live_…`. Create keys at https://layerundo.com/app/account
- Docs: https://layerundo.com/docs/api
- Support: support@layerundo.com

## Connect

Claude Code:

```sh
claude mcp add --transport http layerundo https://layerundo.com/mcp
```

Then run `/mcp` in Claude Code to sign in.

Other clients: add `https://layerundo.com/mcp` as a remote server. For clients without OAuth, send an API key; see [examples/mcp.json](examples/mcp.json).

## Tools

| Tool | What it does |
|---|---|
| `get_upload_url` | For a local file: returns an `upload_id` and a curl command that sends the file (link valid 15 minutes). Free. |
| `convert_to_pptx` | Convert an image or PDF given as `upload_id`, a public `url`, or `file_base64` + `filename`. Optional `name`, PDF `pages` and `slide_size`. Jobs of up to 3 pages return the download link within the call. |
| `chart_to_data` | Read a chart image (bar, line, area, scatter, pie, doughnut): values with a confidence each, an .xlsx, and a .pptx with the chart rebuilt as a native chart. |
| `get_conversion` | Status, per-page stage, credits charged and refunded, `download_url` (valid 1 hour). |
| `list_conversions` | Recent conversions. |
| `get_credits` | Credit balance. |

Limits: 30 MB and 100 pages per file.

## Pricing

1 credit = 1 page. New accounts get 5 free pages, failed pages are refunded, and credits are bought in one-off packs (no subscription): https://layerundo.com/pricing. Files are deleted after 30 days.

## REST API

The same conversions are available over HTTP: [examples/curl.sh](examples/curl.sh) converts one image and downloads the .pptx.

## Example prompts

- "Convert ~/Desktop/q3-review.png into an editable PowerPoint with LayerUndo and save it next to the original."
- "Convert pages 1 to 5 of this PDF deck to an editable .pptx and tell me which pages failed."
- "Read the numbers in this bar chart screenshot into a spreadsheet."
- "How many LayerUndo credits do I have left?"

## Related

[image-to-pptx-bench](https://github.com/itsyujay/image-to-pptx-bench) (a public benchmark of image-to-PPTX converters, LayerUndo included) and [awesome-image-to-pptx](https://github.com/itsyujay/awesome-image-to-pptx) (a list of tools in this space).

## License

The examples and documentation in this repository are released under the [MIT License](LICENSE). The LayerUndo service itself is not open source.
