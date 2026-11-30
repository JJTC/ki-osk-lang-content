# ki-osk language content

Language packs for [ki-osk](https://github.com/jjtc/ki-osk), an
on-screen keyboard (OSK): per language, its keyboard layouts, prediction model,
dictionaries and input-method tables. Three packs are shared by every
language: the text rules (`rules`), the emoji picker (`emoji`) and the
offensive-word lists (`offensive`).

The repository also holds the format crate (`crates/osk-data`, on
crates.io under the data's version), which ki-osk reads the files with,
and the builders that write them
(`crates/osk-data-tools`). `LANGUAGES.md` lists every layout and what it
can do.

## Licences

`LICENSE` (MIT) covers the code and tooling, the text rules and the
transliteration tables except Vai's and Nuosu's. The data keeps the
licences of the datasets it was built from, listed in `NOTICES.md`.
**Several are share-alike** (CC BY-SA): whoever redistributes those
files, or anything built from them, takes on their terms.

## Layout

| Path | What |
|---|---|
| `layouts/<id>.json` | Keyboard layouts |
| `predict/<lang>.fst` | Prefix-completion lexicon |
| `predict/<lang>.ngram.bin` | Word-pair and triple scores, sentence starts apart |
| `predict/<lang>.forms.fst` | Each word's usual capitals (`Haus`, `I`, `E-Mail`) |
| `predict/<lang>.dialects.bin` | Which varieties use a word, and its spellings across them (en, pt, es) |
| `wordbreak/<lang>.txt` | Word lists that cut text written without spaces into words |
| `translit/<lang>.txt` | Transliteration tables: Latin letters typed → the language's script |
| `translit/<lang>.english.txt` | English words the language writes in its script |
| `rules/*.weir` | Text rules (Weir-style), with their tests |
| `pinyin/`, `zhuyin/`, `jyutping/`, `kana/` | CJK composer dictionaries |
| `emoji/catalogue.json` | Emoji names and keywords, for search |
| `offensive/<lang>.txt` | Words a keyboard can keep off its suggestion strip |
| `seeds/` | Small CJK seeds, for an offline build |
| `eval/<lang>.txt` | Held-out text the models are measured on |
| `packs.toml` | Which files make up each pack, with licences and sources |
| `sources.lock` | The sha256 of every output's inputs, recipe and output |

Every `.bin` starts with a `KIOS` magic and version header
(`osk_data::codec`), so a stale or foreign file is rejected rather than
misread.

## Releases

A release is `vX.Y.Z`, the version in `Cargo.toml`: **patch** for new
data, fixes and documentation, **minor** when the format, the crate's API
or the set of packs changes.

| Asset | What |
|---|---|
| `packs.json` | The index: every pack's manifest (files with size and sha256, licences, sources) and its asset |
| `pack.<id>.tar.gz` | One pack's files at their paths |
| `NOTICES.md` | The licence notices, which go with any pack |
| `ki-osk-lang-X.Y.Z.tar.xz` | Every pack, installed into one tree |
| `ki-osk-lang-corpora-X.Y.Z.tar.xz` | The training text (refresh releases) |
| `SHA256SUMS` | |

Every pack at once:

```sh
tar -xJf ki-osk-lang-X.Y.Z.tar.xz -C /usr/share/ki-osk
```

Some packs: download their archives and check each against `packs.json`
(`osk_data::pack::Download::open_pack`, with the `install` feature, does
this). An install tree holds each file at its path, each pack's manifest
at `packs/<id>.json`, and `NOTICES.md`. Keeping `packs.json` pins a
release byte for byte; ki-osk keeps it as `lang.lock`.

## Building

The builders need only this repository and its pinned toolchain.
`make help` lists every target; the main ones:

```sh
make fetch-corpora   # Tatoeba's sentences -> predict/corpora/, eval/
make fetch-fineweb   # FineWeb-2's web text -> SRC_DIR (needs pyarrow: FINEWEB_PYTHON)
make predict-assets  # corpora -> predict/*.fst, *.ngram.bin, *.forms.fst
make cjk-assets      # upstream dictionaries -> pinyin, zhuyin, jyutping, kana
make refresh         # fetch everything, rebuild what changed, check
make check           # refuse a tree that lost, broke or shrank a file
make lock-verify     # check the tree against sources.lock
make release         # every release asset -> dist/release/
make bump-version    # PART=patch | minor | major
```

With `ONLY_STALE=1`, as `make refresh` runs, only outputs whose inputs,
recipe or file changed are rebuilt. A release builds byte for byte from
its commit. `cargo test` checks every committed file with the reader
ki-osk uses.

Held-out text is never trained on: ki-osk's `toolbox eval-predict`
measures keystroke savings on `eval/` through its suggestion engine, and
the refresh is held to that.

## Your own corpus

A language's model can be built from your own text (a product's names, a
domain's words):

1. Plain UTF-8, a sentence or paragraph per line. Keep a tenth of it
   out, as `<dir>/<lang>.txt`, to measure on.
2. To add to the general corpus rather than replace it, append your text
   to Tatoeba's, a few times over to weight it:
   `cat predict/corpora/en.txt mine.txt mine.txt mine.txt > corpus.txt`
3. `make own-corpus TAG=en CORPUS=corpus.txt OUT=my-data` writes
   `my-data/predict/en.fst`, `en.ngram.bin` and `en.forms.fst`, built as
   the release builds that language. Nothing in this tree changes.
4. Measure with ki-osk's `toolbox eval-predict`, on your held-out text
   and on `eval/`:

   ```sh
   cp -r lang mine && cp -r ../ki-osk-lang-content/my-data/* mine/
   cargo run --release -p toolbox --bin eval-predict -- \
     measure --data mine --eval <dir> --langs en
   ```

5. Install the files under `/usr/share/ki-osk/predict/` (or
   `$KI_OSK_DATA_DIR/predict/`). On Android, the language packs screen
   takes them under "Add your own".

A model keeps the licence of the text it was built from: Tatoeba's
(CC BY 2.0 FR) too, when it went in.

## Workflows

- `ci.yml`, on every push and pull request: fmt, clippy, the tests, the
  lock, a release built and read back, and the version
  (`make check-version` refuses a change to a released version's content).
- `refresh.yml`, by hand (its monthly schedule is commented out):
  re-fetches every source, rebuilds what changed, runs the checks and
  ki-osk's tests, and opens a pull request bumping the patch version, with
  a draft release holding the corpora. It refuses a result in which any
  language's keystroke savings fell by more than a point.
- `release.yml` publishes the version on the default branch when it has
  no release yet.
