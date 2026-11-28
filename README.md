# homebrew-exode

Homebrew tap for the [ExodeUI CLI](https://exodeui.com/cli).

```
brew tap fridayowl/exode && brew trust fridayowl/exode && brew install exode
exode login
```

Formula source: `buildo/cli/packaging/homebrew`. After publishing a new `@exodeui/cli`
to npm, run `node cli/packaging/update-formula.mjs` and push this repo.
