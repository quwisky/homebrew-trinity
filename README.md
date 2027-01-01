# Trinity Chat Homebrew tap

Homebrew casks for [Trinity Chat](https://github.com/quwisky/trinity-matrix-client), an
end-to-end encrypted Matrix client. The app was called Trinity before.

```sh
brew install --cask quwisky/trinity/trinity-chat        # stable releases
brew install --cask quwisky/trinity/trinity-chat@next   # -next prereleases
```

They are separate apps, so you can have both. They need Apple Silicon and macOS 13 or later.

## Coming from Trinity

Trinity is now Trinity Chat, and Trinity Next is now Trinity Chat Next. Homebrew has another
program called `trinity`, so the old names `trinity` and `trinity@next` are gone. Quit the old
app, then run this once. Your data stays:

```sh
brew update
brew reinstall --cask quwisky/trinity/trinity-chat
```

For Trinity Next, use `trinity-chat@next` instead. After this, `brew upgrade` works as before.

Don't add `--zap`: it deletes your data.

The casks are generated and pushed automatically by the
[`homebrew.yml`](https://github.com/quwisky/trinity-matrix-client/blob/main/.github/workflows/homebrew.yml)
workflow when a signed, notarized release is published. Do not edit them by hand;
change `scripts/homebrew-cask.mjs` in the main repository instead.
