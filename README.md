# Simon Moles

Personal blog and portfolio at [simonmoles.com](https://simonmoles.com). Built with Jekyll and Ruby 3.3.

```sh
bundle install
bundle exec jekyll serve
```

To run the same checks as GitHub Actions, stop the preview server and run

```sh
JEKYLL_ENV=production bundle exec jekyll build
bundle exec ruby scripts/check.rb
```

Keep images under `assets/images/`. Jekyll compiles `assets/css/main.scss` using the partials in
`assets/_sass/`. The checker verifies the existing URLs, local links, assets and Atom feed.

## Publishing

| Branch | Site |
| --- | --- |
| `staging` | [staging.simonmoles.com](https://staging.simonmoles.com) |
| `master` | [simonmoles.com](https://simonmoles.com) |
