# Mohona Site

A modern Phoenix + LiveView blog and portfolio site for Mahfuza Humayra Mohona.

## Features

- Phoenix 1.7 with LiveView
- Tailwind CSS for styling
- NimblePublisher for Markdown content
- Dark mode support
- SEO optimized with Open Graph and Twitter cards
- RSS feed and sitemap
- Responsive design

## Setup

1. Install dependencies:
   ```bash
   mix deps.get
   npm install --prefix assets
   ```

2. Set up assets:
   ```bash
   mix assets.setup
   ```

3. Start the server:
   ```bash
   mix phx.server
   ```

Visit `http://localhost:4000`

## Adding Posts

Create Markdown files in `priv/content/posts/` with front matter:

```markdown
---
title: "Post Title"
date: 2024-01-01
tags: [tag1, tag2]
description: "Post description"
cover: "/images/covers/post.jpg"
---

Your content here...
```

## Deployment

### GitHub Pages

See `.github/workflows/` for CI/CD setup.

### Fly.io

1. Install flyctl
2. Run `fly launch`
3. Deploy with `fly deploy`

## License

MIT
