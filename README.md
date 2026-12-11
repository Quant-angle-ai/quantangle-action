# Quantangle architecture diagram (GitHub Action)

Puts an architecture diagram and a drift summary on every pull request. One sticky comment per PR, updated on every push.

```yaml
name: architecture
on: pull_request
permissions: { contents: read, pull-requests: write }
jobs:
  diagram:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with: { fetch-depth: 0 }
      - uses: Quant-angle-ai/quantangle-action@v1
        with:
          api-key: ${{ secrets.QUANTANGLE_API_KEY }}
```

Create the API token at <https://quantangle.ai/settings> and save it as the `QUANTANGLE_API_KEY` repository secret. A full example is in [`examples/architecture.yml`](examples/architecture.yml).

## What the comment shows

- **Drift summary:** components added, removed, changed, and links gained or dropped.
- **Diff diagram:** additions in green, changes in amber, removals ghosted in red, with a shareable link.
- **Before and after** as collapsible Mermaid diagrams (GitHub renders them natively).

## Inputs

| Input | Default | |
|---|---|---|
| `api-key` | required | Quantangle API token |
| `base` | PR base branch | Git ref to compare with |
| `path` | `.` | Directory to analyse |
| `fail-on-drift` | `false` | Fail the job when the architecture changed |
| `comment` | `true` | Post or update the PR comment |
| `cli-version` | `latest` | Version of the [`quantangle`](https://www.npmjs.com/package/quantangle) CLI |

Outputs: `drifted`, `summary`, `share-url`.

## Privacy

The action runs the open-source [`quantangle` CLI](https://github.com/Quant-angle-ai/quantangle-cli), which only collects Terraform, compose, Kubernetes, `.mcp.json`, OpenAPI and `package.json` files, honours `.gitignore`, scrubs secrets locally and sends the result to the Quantangle API. Parsing and rendering happen server-side; files are not stored. Fork PRs do not receive secrets, so the comment is skipped for them (the job summary still shows the report when the key is present).

MIT licensed.
