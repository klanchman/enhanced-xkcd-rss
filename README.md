# Enhanced xkcd RSS

This application publishes RSS and JSON feeds for the latest comics from xkcd. Compared to the official feed, these feeds have higher resolution images, inline expandable alt text, and links to the [explain xkcd wiki](https://www.explainxkcd.com) and the mobile version of the comic.

## Development

Tool versions are managed with [mise](https://mise.jdx.dev):

```shell
mise install        # installs Swift and SwiftLint
mise run build      # builds the app
mise run test       # runs the test suite
mise run lint       # runs SwiftLint
mise run format     # formats all Swift sources
```

Machine-specific settings can go in `mise.local.toml`, which is not committed.

The app reads `BASE_URL` from the environment. A local `.env` file is loaded automatically by Vapor; tests use the committed `.env.testing`.

## Container image

The image is built from the `Dockerfile` in this repo:

```shell
container build -t enhanced-xkcd-rss .
container run --rm -p 8080:8080 -e BASE_URL=http://localhost:8080 enhanced-xkcd-rss
```
