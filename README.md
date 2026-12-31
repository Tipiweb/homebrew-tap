# Homebrew tap

[Nanuk Sync](https://github.com/Tipiweb/nanuk-sync), your Polar watch on your own computer, on a Mac with
[Homebrew](https://brew.sh):

```sh
brew install tipiweb/tap/nanuk-sync
```

Then `nanuk web` opens the app. `brew upgrade nanuk-sync` updates it, and `brew uninstall nanuk-sync` removes it without touching
your data. The [Mac guide](https://github.com/Tipiweb/nanuk-sync/blob/main/docs/mac.md) explains the rest, and problems are
reported [there](https://github.com/Tipiweb/nanuk-sync/issues/new/choose).

---

[Nanuk Sync](https://github.com/Tipiweb/nanuk-sync/blob/main/README.fr.md), votre montre Polar sur votre ordinateur, sur un Mac avec
[Homebrew](https://brew.sh/fr/) :

```sh
brew install tipiweb/tap/nanuk-sync
```

Ensuite, `nanuk web` ouvre l'application. `brew upgrade nanuk-sync` la met à jour, et `brew uninstall nanuk-sync` la retire sans
toucher à vos données. Le [guide Mac](https://github.com/Tipiweb/nanuk-sync/blob/main/docs/mac.fr.md) explique le reste.

---

**For a new version:** change `url` and `sha256` in [Formula/nanuk-sync.rb](Formula/nanuk-sync.rb). The checks install it on Macs,
open the app and start the automatic copy.

Independent project, not affiliated with Polar Electro.
