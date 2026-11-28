# Recipes for fetching and rebuilding this repository's contents. The
# builders (crates/osk-data-tools) write through the format crate
# (crates/osk-data) that ki-osk reads with, so building needs no ki-osk
# checkout. They run on the pinned toolchain (rust-toolchain.toml).

CARGO  ?= cargo
PYTHON ?= python3

# Run one of the builders.
TOOLS = $(CARGO) run --release --quiet -p osk-data-tools --bin

# Which revision of this repository's builders wrote a file. Recorded in
# sources.lock for provenance only; it does not make anything stale.
ENCODER = $(shell git describe --always --dirty --abbrev=12 2>/dev/null)

# Every language with a committed prediction model. Each needs an entry
# in scripts/fetch-corpora.sh's MAP too, but for those that learn from
# Wikipedia text alone: Dakshina's (DAKSHINA_ONLY_LANGS) or the wikis' own
# (WIKIPEDIA_LANGS), below.
PREDICT_LANGS ?= en de fr es it nl pt sv pl no da fi cs tr vi el ru uk ar he fa ro hu sk hr et is ca eo bg sr mk be id fil az ku ug hi bn hy ka lt lv kab \
                 oc gl br eu tt mr as ms os th gu kn ml pa sd si ta te ur \
                 bho mai mn ne or pnb ps sa sat yi kok ks mni awa skr tcy \
                 brx doi hne mag brh sd-Deva mni-Beng lo gbm raj trp wsg lus kha khw \
                 dty anp new km my \
                 sw af sl zu \
                 sq kk uz bs ky tg cy so ga mt ha lb mg rw gd fy jv tk ht ba \
                 xh fo ceb mi su co ny sm sn ig st haw yo dv \
                 ckb pcm \
                 mww cnh kac hil ilo bcl pag pam krj iba bbc ace btx bts bjn dtp ban tet ium \
                 nn ast an lad gsw bar nds pfl ksh li hsb dsb nap scn sc fur pms lij wa ltg vro csb szl crh sco rue \
                 sah cv sme mhr mrj udm tyv bxr kpv koi myv mdf xal krl olo vep \
                 kl om rm rn lg ln fj ee ak ts nso tn to wo ty ve nr ay ss qu bm iu \
                 azb mzn kiu diq tly kaa ce inh av kbd ady lez lbe tab dar kum krc ab xmf \
                 crs nd ng efi sg kj lua lu kea mos rcf kg wal luo tiv iso bem fon ach bci dyu ki kmb umb \
                 la pap syr yua quc kek quz qug srn gcf bi ia tpi gil tvl ho ch jam \
                 sr-Latn gn ff ber kri \
                 bo dz \
                 kbp dag seh ada nyn kwy sid koo kam sop vmw ndc gur bum bin teo sgc yao dik \
                 min war nia mad \
                 cor glv ext pcd sgs pnt vec vls lmo lld gag \
                 shn mnw ksw blk \
                 nan hak ami za \
                 zne alz cce skg bss men lgg xon dnj heh gux gmv suk \
                 spp bas ngl chw fat tsc gvl \
                 niu hwc acf mrw nij guc ljp sas gor bpr \
                 quh gcr tum tll guz kde nyy mas mnk mer dga \
                 cop lhu hrx crk csw otw tkl kne mqj liv abs ajg \
                 yrk dng tsg ewo ttj mgh knc nyf laj hnn sda lew sdc \
                 rmy rmn ojb \
                 cnr \
                 bto jax mfp xmm mui mak pmf mfa ibb vmf sdh bgn \
                 rkt \
                 cdo hif egl abr cu \
                 tdx hvn ktu quy \
                 zea \
                 btm gpe igl rki vel \
                 bew nup glk bpy \
                 am ti \
                 myx tuv \
                 hlb kfq nah \
                 ahr bfy bgq bns kfy kru mjl noe sgj sjp unr xnr grt dje grt-Beng \
                 vai tdd \
                 gax mkw yaf \
                 syl-Sylo hac ii kjp

PREDICT_CORPORA_DIR = predict/corpora
PREDICT_OUT_DIR = predict

# Wikipedia text of twelve South Asian languages, from the Dakshina
# dataset (scripts/fetch-dakshina.sh, the archive pinned by sha256;
# CC BY-SA 4.0): the whole corpus of DAKSHINA_ONLY_LANGS, and beside
# Tatoeba's for Hindi, Bengali and Marathi.
#
# Beside other text, Tatoeba's sentences count TATOEBA_WEIGHT times, so
# that everyday text still leads the strip: TATOEBA_LIGHT_WEIGHT times for
# TATOEBA_LIGHT_LANGS and TATOEBA_HEAVY_WEIGHT for TATOEBA_HEAVY_LANGS.
# Each language has the weight that saves the most keystrokes of its two
# held-out texts, Tatoeba's and the other's.
DAKSHINA_LANGS ?= bn gu hi kn ml mr pa sd si ta te ur
DAKSHINA_ONLY_LANGS ?= gu kn ml pa sd si ta te ur
DAKSHINA_DIR = $(SRC_DIR)/dakshina
TATOEBA_WEIGHT ?= 30
TATOEBA_LIGHT_LANGS ?= mr de es fr it pt nl pl tr ru uk \
                       no da fi cs vi ar he ro hu sk hr et is ca eo bg sr mk be id fil az ug ka lt lv kab sv gl tt ms \
                       en
TATOEBA_LIGHT_WEIGHT ?= 10
TATOEBA_HEAVY_LANGS ?= th br os ku eu
TATOEBA_HEAVY_WEIGHT ?= 100

# The wikis' own text, Wikipedia's or the Wikimedia Incubator's test
# wikis' (scripts/fetch-wikipedia.sh, CirrusSearch dumps pinned by sha256;
# CC BY-SA 4.0): the corpus of WIKIPEDIA_LANGS, some with web text beside
# it (below). scripts/wikipedia-text.py cuts it into sentences, leaving out
# bots' stubs and words in other scripts, and holds out every 20th article
# (every 10th of a small wiki) for eval/<lang>.txt.
WIKIPEDIA_LANGS ?= bho mai mn ne or pnb ps sa sat yi kok ks mni awa skr tcy dty anp new mag wsg khw cnr \
                   bto jax mfp xmm mui mak pmf mfa ibb vmf sdh bgn rkt abr cdo hif egl cu zea \
                   btm gpe igl rki vel bew nup glk bpy vai tdd syl-Sylo ii kjp
WIKIPEDIA_DIR = $(SRC_DIR)/wikipedia
# Beside a Tatoeba corpus (WIKIPEDIA_PLUS_LANGS): the wiki's first 400 000
# sentences, Tatoeba's counting TATOEBA_WIKI_WEIGHT times. Their held-out
# text is Tatoeba's; the wiki's goes to $(WIKIPEDIA_DIR)/eval, uncommitted.
# Their sentences are cut where a Latin word stands (wikipedia-text.py
# --script-only).
WIKIPEDIA_PLUS_LANGS ?= hy fa
TATOEBA_WIKI_WEIGHT ?= 100

# FineWeb-2's web text (scripts/fetch-fineweb.sh, its parquet files pinned
# by sha256; ODC-By 1.0, subject to Common Crawl's Terms of Use): the corpus
# of FINEWEB_LANGS. scripts/fineweb-text.py keeps the documents that read
# as their language; the held-out text is FineWeb-2's test split, in
# $(FINEWEB_DIR)/eval. Neither is committed. Reading parquet needs pyarrow:
# FINEWEB_PYTHON names a Python that has it.
FINEWEB_LANGS ?= brx doi hne mag brh sd-Deva mni-Beng lo trp lus kha km my \
                 sw af sl zu \
                 sq kk uz bs ky tg cy so ga mt ha lb mg rw gd fy jv tk ht ba \
                 xh fo ceb mi su co ny sm sn ig st haw yo dv \
                 ckb pcm \
                 mww cnh kac hil ilo bcl pag pam krj iba bbc ace btx bts bjn dtp ban tet ium \
                 nn ast an lad gsw bar nds pfl ksh li hsb dsb nap scn sc fur pms lij wa ltg vro csb szl crh sco rue \
                 sah cv sme mhr mrj udm tyv bxr kpv koi myv mdf xal krl olo vep \
                 kl om rm rn lg ln fj ee ak ts nso tn to wo ty ve nr ay ss qu bm iu \
                 azb mzn kiu diq tly kaa ce inh av kbd ady lez lbe tab dar kum krc ab xmf \
                 crs nd ng efi sg kj lua lu kea mos rcf kg wal luo tiv iso bem fon ach bci dyu ki kmb umb \
                 la pap syr yua quc kek quz qug srn gcf bi ia tpi gil tvl ho ch jam \
                 sr-Latn gn ff ber bo dz \
                 kbp dag seh ada nyn kwy sid koo kam sop vmw ndc gur bum bin teo sgc yao dik \
                 min war nia mad \
                 cor glv ext pcd sgs pnt vec vls lmo lld gag \
                 shn mnw ksw blk \
                 nan hak ami za \
                 zne alz cce skg bss men lgg xon dnj heh gux gmv suk \
                 spp bas ngl chw fat tsc gvl \
                 niu hwc acf mrw nij guc ljp sas gor bpr \
                 quh gcr tum tll guz kde nyy mas mnk mer dga \
                 cop lhu hrx crk csw otw tkl kne mqj liv abs ajg \
                 yrk dng tsg ewo ttj mgh knc nyf laj hnn sda lew sdc \
                 rmy rmn ojb \
                 am ti \
                 syl-Sylo hac ii
# Beside a wiki's text, the web's counts WEB_WEIGHT times: it is nearer
# what is typed than a wiki's stubs.
WEB_WEIGHT ?= 5
# Once for WEB_EVEN_LANGS, whose wikis are prose rather than stubs.
WEB_EVEN_LANGS ?= syl-Sylo ii
# Beside a Tatoeba corpus (FINEWEB_PLUS_LANGS), Tatoeba's weighted as
# above. English's web text is FineWeb's (FINEWEB_V1_LANGS: FineWeb-2's
# English predecessor), recorded in sources.lock as fineweb-v1/en.txt so
# that its pack names that dataset (packs.toml, [prediction.fineweb_v1]).
FINEWEB_V1_LANGS ?= en
FINEWEB_PLUS_LANGS ?= as de es fr it pt nl pl tr ru uk en \
                      no da fi cs vi el ar he ro hu sk hr et is ca eo bg sr mk be id fil az ku ug ka lt lv kab sv oc gl br eu tt ms os th
FINEWEB_DIR = $(SRC_DIR)/fineweb

# MADLAD-400's web text (scripts/fetch-madlad.sh, its files pinned by
# sha256; CC BY 4.0 by its card, subject to Common Crawl's Terms of Use):
# the corpus of MADLAD_LANGS. scripts/fineweb-text.py keeps the documents
# that read as their language and holds out every 20th (Krio's and Hawu's
# every 10th), in $(MADLAD_DIR)/eval; none of it is committed.
MADLAD_LANGS ?= gbm raj kri tdx hvn ktu quy
MADLAD_DIR = $(SRC_DIR)/madlad

# The African Storybook's stories (scripts/fetch-storybooks.sh, asp-raw-db
# at a commit pinned by sha256; only the CC BY 3.0 and 4.0 stories): the
# corpus of STORYBOOK_LANGS. scripts/storybook-text.py leaves out pages in
# another language and holds out every 10th story, in $(STORYBOOK_DIR)/eval;
# none of it is committed.
STORYBOOK_LANGS ?= myx tuv
STORYBOOK_DIR = $(SRC_DIR)/storybooks

# StoryWeaver's stories (scripts/fetch-storyweaver.sh, the stories
# scripts/storyweaver-stories.tsv names, each pinned by the sha256 of its
# text, read through the site's reader with an account; each CC BY 4.0):
# the corpus of STORYWEAVER_LANGS. scripts/storyweaver-text.py leaves out
# pages in another language and holds out every 10th story, in
# $(STORYWEAVER_DIR)/eval; none of it is committed. Without an account
# (STORYWEAVER_EMAIL, STORYWEAVER_PASSWORD) and the stories not read
# before, fetch-storyweaver reads none, and predict-assets keeps these
# languages' models as they are.
STORYWEAVER_LANGS ?= hlb kfq nah
STORYWEAVER_DIR = $(SRC_DIR)/storyweaver

# SMOL's professional translations (scripts/fetch-smol.sh, google/smol's
# files pinned by sha256; CC BY 4.0, Google Research): the corpus of
# SMOL_LANGS. scripts/smol-text.py holds out every 10th document, in
# $(SMOL_DIR)/eval; none of it is committed.
SMOL_LANGS ?= ahr bfy bgq bns kfy kru mjl noe sgj sjp unr xnr grt dje
SMOL_DIR = $(SRC_DIR)/smol
# Garo in the Bengali script, which no open text is written in: SMOL's
# Garo, in Latin letters, spelled in the Bengali script by its table
# (translit/grt-Beng.txt, crates/osk-data-tools/src/bin/respell.rs), each
# word as the table reads it; make respelled-text writes
# $(SMOL_DIR)/grt-Beng.txt and its held-out half, after fetch-smol.
RESPELLED_LANGS ?= grt-Beng

# eBible.org's Bibles (scripts/fetch-ebible.sh, each translation's verses
# pinned by sha256; CC BY-SA 4.0, each under its own copyright): the corpus
# of EBIBLE_LANGS, Gamo's beside its web text (counted WEB_WEIGHT times).
# scripts/ebible-text.py holds out every 10th chapter, in $(EBIBLE_DIR)/eval;
# none of it is committed. A translation changed since its pin is not read,
# and predict-assets keeps its language's model.
EBIBLE_LANGS ?= gax mkw yaf gmv
EBIBLE_DIR = $(SRC_DIR)/ebible

# GlotCC's web text (scripts/fetch-glotcc.sh, its files pinned by sha256;
# its packaging CC0 1.0, its text under Common Crawl's Terms of Use):
# Newari's beside its wiki's text (WEB_WEIGHT), and beside FineWeb-2's the
# sentences FineWeb-2 lacks (fetch-fineweb first).
# scripts/fineweb-text.py keeps the documents that read as their language
# and holds out every 20th, in $(GLOTCC_DIR)/eval; none of it is
# committed. Reading parquet needs pyarrow (FINEWEB_PYTHON).
GLOTCC_LANGS ?= new pcm kbp min war
GLOTCC_DIR = $(SRC_DIR)/glotcc
FINEWEB_PYTHON ?= python3

# Words romanized by hand, from the test split of AI4Bharat's Aksharantar
# dataset (scripts/fetch-aksharantar.sh, each zip pinned by sha256): what
# eval-translit measures the tables Dakshina has nothing for on. Never
# committed or shipped.
AKSHARANTAR_LANGS ?= as mai ne or sa kok ks mni brx doi
AKSHARANTAR_DIR = $(SRC_DIR)/aksharantar
# Meitei's words in the Bengali script, for its table there
# (translit/mni-Beng.txt), which no open data romanizes: Aksharantar's
# Meetei Mayek words respelled in the Bengali script as its FineWeb-2 text
# spells them (scripts/meetei-to-bengali.py; make aksharantar-respelled,
# after fetch-aksharantar and fetch-fineweb), a quarter of them; measured
# and fitted as the others. Never committed or shipped.
AKSHARANTAR_RESPELLED ?= mni-Beng

# Greek typed in Latin letters ("Greeklish"), word by word: AUEB's
# real-world test set (scripts/fetch-greeklish.sh, its files pinned by
# sha256; Apache-2.0), what eval-translit measures Greek's table on. Never
# committed or shipped.
GREEKLISH_DIR = $(SRC_DIR)/greeklish

# Words and their romanizations from Wiktionary, as kaikki.org extracts
# them (scripts/fetch-wiktionary-romanized.sh; CC BY-SA 4.0): what
# eval-translit measures Yiddish's table on, Wiktionary's romanization of
# Yiddish being YIVO's, the one people type; and Armenian's, Persian's,
# Pashto's, Mongolian's and Santali's, their scholarly romanizations
# folded to the letters each table reads (scripts/wiktionary-romanized.py):
# how often the table and lexicon find a word spelled as the table
# expects, not how people spell it. kaikki.org keeps only its latest
# extract, so the measure moves with it. Never committed or shipped.
WIKTIONARY_ROMANIZED_LANGS ?= yi hy fa ps mn sat lo
WIKTIONARY_ROMANIZED_DIR = $(SRC_DIR)/wiktionary

# CMUdict, how American English says its words (scripts/fetch-cmudict.sh,
# pinned by sha256; BSD-2-Clause-style): what english-assets spells and
# reads with each language's table. Only the English words made from it
# are committed, translit/<lang>.english.txt.
CMUDICT_DIR = $(SRC_DIR)/cmudict

# Where the CJK upstream downloads go (scripts/fetch-cjk-sources.sh).
# Only the .bins built from them are committed.
SRC_DIR ?= $(or $(TMPDIR),/tmp)/ki-osk-sources

# sources.lock records, for every committed output, the sha256 of each
# input and the recipe values it was built with (scripts/lock.py). With
# ONLY_STALE=1 the build targets skip every output whose inputs, recipe
# and file still match the lock — what `make refresh` and the scheduled
# workflow run. Without it they rebuild everything. Either way, each
# successful build updates its lock entry.
LOCK ?= sources.lock
ONLY_STALE ?=
LOCKTOOL = $(PYTHON) scripts/lock.py --lock $(LOCK)
# Shell prelude for the locked targets: `stale NAME ARGS...` is true when
# NAME must be built; `record NAME ARGS...` writes its lock entry;
# `words_gen LANG` prints the splitter generation LANG's words are read by.
LOCKED = stale() { [ -z "$(ONLY_STALE)" ] || ! $(LOCKTOOL) fresh "$$@"; }; \
         record() { $(LOCKTOOL) record "$$@" --encoder "$(ENCODER)"; }; \
         words_gen() { g=$(WORDS_GENERATION); for p in $(WORDS_LATER); do \
           if [ "$${p%%=*}" = "$${1%%-*}" ]; then g=$$(echo $$p | cut -d= -f2); fi; done; echo $$g; }

# The lexicon and n-gram caps of a language in no tier below. Override at
# the make command line.
PREDICT_VOCAB ?= 20000
PREDICT_NGRAM ?= 60000
# The tiers for languages with more text: a language moves up a tier
# (80 000, 120 000, then 200 000 words) while each step saves at least
# half a point more of its held-out keystrokes. A corpus with fewer kinds
# of word than its tier's cap keeps them all.
PREDICT_LARGE_LANGS ?= bn mr as mag new hy fa \
                       sw af sl zu \
                       sq kk uz bs ky tg cy so ga mt ha lb mg rw gd fy jv tk ht ba \
                       xh fo ceb mi su co ny sm sn ig st haw yo dv \
                       mww cnh kac hil ilo bcl pag pam krj iba bbc ace btx bts bjn dtp ban tet ium \
                       nn ast an lad gsw bar nds pfl ksh li hsb dsb nap scn sc fur pms lij wa ltg vro csb szl crh sco rue \
                       sah cv sme mhr mrj udm tyv bxr kpv koi myv mdf xal krl olo vep \
                       kl om rm rn lg ln fj ee ak ts nso tn to wo ty ve nr ay ss qu bm iu \
                       azb mzn kiu diq tly kaa ce inh av kbd ady lez lbe tab dar kum krc ab xmf \
                       crs nd ng efi sg kj lua lu kea mos rcf kg wal luo tiv iso bem fon ach bci dyu ki kmb umb \
                       la pap syr yua quc kek quz qug srn gcf bi ia tpi gil tvl ho ch jam \
                       sr-Latn gn ff ber kri bo dz \
                       kbp dag seh ada nyn kwy sid koo kam sop vmw ndc gur bum bin teo sgc yao dik \
                       min war nia mad \
                       cor glv ext pcd sgs pnt vec vls lmo lld gag \
                       shn mnw ksw blk \
                       nan hak ami za \
                       zne alz cce skg bss men lgg xon dnj heh gux gmv suk \
                       spp bas ngl chw fat tsc gvl \
                       niu hwc acf mrw nij guc ljp sas gor bpr \
                       quh gcr tum tll guz kde nyy mas mnk mer dga \
                       cop lhu hrx crk csw otw tkl kne mqj liv abs ajg \
                       yrk dng tsg ewo ttj mgh knc nyf laj hnn sda lew sdc \
                       rmy rmn ojb \
                       cnr \
                       cdo hif egl zea \
                       tdx hvn ktu quy \
                       btm gpe igl rki vel \
                       bew nup glk bpy \
                       myx tuv \
                       hlb kfq nah \
                       ahr bfy bgq bns kfy kru mjl noe sgj sjp unr xnr grt dje grt-Beng \
                       gax mkw yaf \
                       syl-Sylo \
                       es fr it pt nl uk \
                       id vi ar ro da no sr ca mk fil az ku ms gl eu oc tt th en
PREDICT_LARGE_VOCAB ?= 80000
PREDICT_LARGE_NGRAM ?= 90000
PREDICT_WIDE_LANGS ?= kk bs sl uz xh zu sn lb dv ga ba ckb ilo ban \
                      nn gsw bar nds pfl ksh li hsb dsb nap scn sc lij ltg vro csb szl sco rue \
                      sah sme lg vep qu krl olo udm bxr mdf myv tyv kpv rn \
                      ab ady lbe krc kaa inh kiu azb tly diq nd kea quz \
                      gn ff sr-Latn \
                      pcd ext vec lmo vls \
                      cnr \
                      sk bg be ug os
PREDICT_WIDE_VOCAB ?= 120000
PREDICT_WIDE_NGRAM ?= 90000
PREDICT_WIDER_LANGS ?= kn ml ta te kl iu ss ay nr kbd xmf la sgs am ti hac de pl ru tr \
                       cs hu el sv fi he hr lt lv et is ka eo kab br
PREDICT_WIDER_VOCAB ?= 200000
PREDICT_WIDER_NGRAM ?= 90000
# The languages whose lexicons come from Wikipedia text (DAKSHINA_LANGS
# and the wikis' own), and the small web corpora.
PREDICT_WIKI_LANGS ?= hi gu pa sd si ur bho mai mn ne or pnb ps sa sat yi kok ks mni awa skr tcy \
                      brx doi hne brh sd-Deva mni-Beng lo gbm raj trp wsg lus kha khw dty anp km my \
                      pcm
PREDICT_WIKI_VOCAB ?= 30000
PREDICT_WIKI_NGRAM ?= 60000
# The bigrams and trigrams that start a sentence, kept apart from the
# tiers' n-gram caps, each kept to this many.
PREDICT_START ?= 5000
# The generation of the word splitter the models are trained with
# (`osk_data::words::GENERATION`). A model built by another generation
# reads its words differently, so it is part of every predict output's
# recipe, and a new generation makes every one of them stale. A language
# whose words a later generation changed alone has that one
# (`LATER_GENERATIONS`, read here as lang=generation, `words_gen` in
# LOCKED), and only its models go stale.
WORDS_GENERATION = $(shell sed -n 's/^pub const GENERATION: u32 = \([0-9]*\);/\1/p' crates/osk-data/src/words.rs)
WORDS_LATER = $(shell sed -n '/^pub const LATER_GENERATIONS/,/];/p' crates/osk-data/src/words.rs \
	| grep -o '("[a-zA-Z-]*", [0-9]*)' | tr -d '("),' | tr ' ' '=')

.PHONY: help
help:
	@echo "targets:"
	@echo "  refresh          fetch everything, rebuild only what changed, check"
	@echo "                   (what the scheduled GitHub workflow runs)"
	@echo "  fetch-corpora    download Tatoeba corpora into predict/corpora/"
	@echo "  fetch-dakshina   Wikipedia text and romanizations of 12 South Asian"
	@echo "                   languages (the Dakshina dataset) into SRC_DIR"
	@echo "  fetch-wikipedia  the wikis' own text, for WIKIPEDIA_LANGS, into SRC_DIR"
	@echo "  fetch-aksharantar  romanized words for eval-translit, into SRC_DIR"
	@echo "  fetch-greeklish  Greek typed in Latin letters, for eval-translit"
	@echo "  fetch-wiktionary-romanized  Wiktionary's romanized words of yi hy"
	@echo "                   fa ps mn sat, for eval-translit"
	@echo "  fetch-cmudict    CMUdict, English's pronunciations, for english-assets"
	@echo "  fetch-fineweb    FineWeb-2's web text, for FINEWEB_LANGS, into SRC_DIR"
	@echo "                   (FINEWEB_PYTHON: a Python with pyarrow)"
	@echo "  fetch-madlad     MADLAD-400's web text, for MADLAD_LANGS, into SRC_DIR"
	@echo "  fetch-storybooks  the African Storybook's stories, for STORYBOOK_LANGS,"
	@echo "                   into SRC_DIR"
	@echo "  fetch-storyweaver  StoryWeaver's stories, for STORYWEAVER_LANGS, into"
	@echo "                   SRC_DIR (STORYWEAVER_EMAIL, STORYWEAVER_PASSWORD: an"
	@echo "                   account, for stories not read before)"
	@echo "  fetch-smol       SMOL's translations, for SMOL_LANGS, into SRC_DIR"
	@echo "  respelled-text   Garo's SMOL text spelled in the Bengali script, into SRC_DIR"
	@echo "  fetch-ebible     eBible.org's Bibles, for EBIBLE_LANGS, into SRC_DIR"
	@echo "  fetch-glotcc     GlotCC's web text, for GLOTCC_LANGS, into SRC_DIR"
	@echo "                   (FINEWEB_PYTHON: a Python with pyarrow)"
	@echo "  word-lists       check (or fetch) ICU's word lists in wordbreak/"
	@echo "  syllable-lists   SYLLABLE_LANGS' word lists, their syllables, in"
	@echo "                   wordbreak/ (after fetch-fineweb)"
	@echo "  cjk-sources      download the CJK upstream datasets into SRC_DIR"
	@echo "  predict-assets   rebuild predict/*.fst + *.ngram.bin from corpora/"
	@echo "  dialect-assets   rebuild predict/<lang>.dialects.bin (dialect flags)"
	@echo "                   from ESDB and Harper (English), Wiktionary (pt, es)"
	@echo "  own-corpus       TAG=<lang> CORPUS=<file> OUT=<dir>: one language's"
	@echo "                   prediction files from a corpus of your own (README)"
	@echo "  cjk-assets       rebuild all five CJK dicts from the upstream datasets"
	@echo "                   (pinyin-assets zhuyin-assets jyutping-assets kana-assets)"
	@echo "  cjk-assets-seed  rebuild from seeds (offline; DOWNGRADES, needs CONFIRM=yes)"
	@echo "  eval-translit    how often each transliteration table puts the word"
	@echo "                   meant first (after fetch-dakshina, fetch-aksharantar,"
	@echo "                   fetch-greeklish, fetch-wiktionary-romanized)"
	@echo "  fit-translit     fit the Dakshina and Aksharantar languages' tables'"
	@echo "                   costs to their training romanizations (after"
	@echo "                   fetch-dakshina, fetch-aksharantar)"
	@echo "  fit-ranker       how much a learned ranking of the readings would do"
	@echo "                   (after fetch-dakshina; writes nothing)"
	@echo "  translit-layouts write layouts/<lang>-abc.json for translit/<lang>.txt"
	@echo "  derived-layouts  write the layouts made from another language's keys"
	@echo "  exemplar-layouts write the layouts made from CLDR's exemplar characters"
	@echo "  keyman-layouts   write the layouts made from Keyman's touch keyboards"
	@echo "  keyman-composers write Vai's and Nuosu's tables and layouts, from Keyman's"
	@echo "                   keyboards' rules"
	@echo "  hinglish-assets  rebuild predict/hi-Latn.* (Hindi typed in Latin letters)"
	@echo "                   from Hindi's corpora respelled (after fetch-dakshina)"
	@echo "  english-assets   rebuild translit/<lang>.english.txt, the English words"
	@echo "                   each table's language writes (after fetch-cmudict)"
	@echo "  check            compare the tree against HEAD: missing, shrunk or"
	@echo "                   broken outputs fail (scripts/check-assets.py)"
	@echo "  lock-verify      check every output still matches sources.lock"
	@echo "  packs            build the language packs of a release in dist/packs/"
	@echo "  release          every asset of the release, in dist/release/"
	@echo "  version          print the release version (Cargo.toml)"
	@echo "  bump-version     PART=patch (data) | minor (format, API, packs) | major"
	@echo "  check-version    the version is not released, or the tree is its content"
	@echo ""
	@echo "  ONLY_STALE=1     build only outputs whose inputs/recipe changed"

# Everything, incrementally: what the monthly workflow does before it
# runs ki-osk's tests and opens a PR. Safe to run locally — it builds
# only what the lock says is out of date, then refuses a result that
# lost a file or shrank one.
.PHONY: refresh
refresh: fetch-corpora fetch-dakshina fetch-wikipedia fetch-fineweb fetch-madlad fetch-storybooks fetch-storyweaver fetch-smol fetch-ebible fetch-glotcc fetch-cmudict
	$(MAKE) predict-assets hinglish-assets cjk-assets dialect-assets ONLY_STALE=1
	$(MAKE) english-assets ONLY_STALE=1
	$(MAKE) check

.PHONY: fetch-corpora
fetch-corpora:
	./scripts/fetch-corpora.sh

.PHONY: fetch-dakshina
fetch-dakshina:
	OUT=$(DAKSHINA_DIR) ./scripts/fetch-dakshina.sh

.PHONY: fetch-wikipedia
fetch-wikipedia:
	OUT=$(WIKIPEDIA_DIR) ./scripts/fetch-wikipedia.sh $(WIKIPEDIA_LANGS)
	OUT=$(WIKIPEDIA_DIR) EVAL_OUT=$(WIKIPEDIA_DIR)/eval ./scripts/fetch-wikipedia.sh $(WIKIPEDIA_PLUS_LANGS)

.PHONY: fetch-aksharantar
fetch-aksharantar:
	OUT=$(AKSHARANTAR_DIR) ./scripts/fetch-aksharantar.sh $(AKSHARANTAR_LANGS)

.PHONY: respelled-text
respelled-text:
	@test -f $(SMOL_DIR)/grt.txt || { echo "no $(SMOL_DIR)/grt.txt: run make fetch-smol"; exit 1; }
	$(TOOLS) respell -- --table translit/grt-Beng.txt \
		--join-dots --text $(SMOL_DIR)/grt.txt --out $(SMOL_DIR)/grt-Beng.txt --show 0
	$(TOOLS) respell -- --table translit/grt-Beng.txt \
		--join-dots --text $(SMOL_DIR)/eval/grt.txt --out $(SMOL_DIR)/eval/grt-Beng.txt --show 0

.PHONY: aksharantar-respelled
aksharantar-respelled:
	$(PYTHON) -I scripts/meetei-to-bengali.py $(AKSHARANTAR_DIR) $(FINEWEB_DIR)/mni-Beng.txt

.PHONY: fetch-greeklish
fetch-greeklish:
	OUT=$(GREEKLISH_DIR) ./scripts/fetch-greeklish.sh

.PHONY: fetch-wiktionary-romanized
fetch-wiktionary-romanized:
	OUT=$(WIKTIONARY_ROMANIZED_DIR) ./scripts/fetch-wiktionary-romanized.sh $(WIKTIONARY_ROMANIZED_LANGS)

.PHONY: fetch-fineweb
fetch-fineweb:
	OUT=$(FINEWEB_DIR) PYTHON=$(FINEWEB_PYTHON) ./scripts/fetch-fineweb.sh $(FINEWEB_LANGS) $(FINEWEB_PLUS_LANGS)

.PHONY: fetch-cmudict
fetch-cmudict:
	OUT=$(CMUDICT_DIR) ./scripts/fetch-cmudict.sh

.PHONY: fetch-madlad
fetch-madlad:
	OUT=$(MADLAD_DIR) ./scripts/fetch-madlad.sh $(MADLAD_LANGS)

.PHONY: fetch-storybooks
fetch-storybooks:
	OUT=$(STORYBOOK_DIR) ./scripts/fetch-storybooks.sh $(STORYBOOK_LANGS)

.PHONY: fetch-storyweaver
fetch-storyweaver:
	OUT=$(STORYWEAVER_DIR) ./scripts/fetch-storyweaver.sh $(STORYWEAVER_LANGS)

.PHONY: fetch-smol
fetch-smol:
	OUT=$(SMOL_DIR) ./scripts/fetch-smol.sh $(SMOL_LANGS)

.PHONY: fetch-ebible
fetch-ebible:
	OUT=$(EBIBLE_DIR) ./scripts/fetch-ebible.sh $(EBIBLE_LANGS)

.PHONY: fetch-glotcc
fetch-glotcc:
	OUT=$(GLOTCC_DIR) FINEWEB_OUT=$(FINEWEB_DIR) PYTHON=$(FINEWEB_PYTHON) ./scripts/fetch-glotcc.sh $(GLOTCC_LANGS)

# The word lists of the languages written without spaces between words
# (wordbreak/<lang>.txt, committed): ICU's word-break dictionaries, pinned
# by release and sha256 in the script. build-predict cuts their text into
# words with them, and so do the keyboard and eval-predict.
.PHONY: word-lists
word-lists:
	./scripts/fetch-word-lists.sh

# The languages cut into syllables (osk_data::wordbreak), no list of whose
# words is to be had: Shan, Mon, Sgaw Karen, Pa'O, Arakanese and Eastern
# Pwo Karen. Their word lists (wordbreak/<lang>.txt, committed) are the
# syllables their FineWeb-2 text writes twice or more (Arakanese's and
# Eastern Pwo Karen's, their wikis': SYLLABLE_WIKI_LANGS), made from it
# (fetch-fineweb, fetch-wikipedia) before their models are.
SYLLABLE_LANGS ?= shn mnw ksw blk rki kjp
SYLLABLE_WIKI_LANGS ?= rki kjp

.PHONY: syllable-lists
syllable-lists:
	@for lang in $(SYLLABLE_LANGS); do \
		dir=$(FINEWEB_DIR); \
		case " $(SYLLABLE_WIKI_LANGS) " in *" $$lang "*) dir=$(WIKIPEDIA_DIR) ;; esac; \
		$(TOOLS) build-syllables -- --lang $$lang --corpus $$dir/$$lang.txt \
			--out $(CURDIR)/wordbreak/$$lang.txt || exit 1; \
	done

# Rebuild every language's prefix lexicon and n-gram table. Drop a
# bigger corpus at predict/corpora/<lang>.txt and rerun to refresh one
# language without touching anything else. A language with a word list
# (wordbreak/<lang>.txt) is cut with it, and the list is an input.
.PHONY: predict-assets
predict-assets:
	@$(LOCKED); for lang in $(PREDICT_LANGS); do \
		vocab=$(PREDICT_VOCAB); ngram=$(PREDICT_NGRAM); \
		case " $(PREDICT_LARGE_LANGS) " in \
			*" $$lang "*) vocab=$(PREDICT_LARGE_VOCAB); ngram=$(PREDICT_LARGE_NGRAM) ;; \
		esac; \
		case " $(PREDICT_WIKI_LANGS) " in \
			*" $$lang "*) vocab=$(PREDICT_WIKI_VOCAB); ngram=$(PREDICT_WIKI_NGRAM) ;; \
		esac; \
		case " $(PREDICT_WIDE_LANGS) " in \
			*" $$lang "*) vocab=$(PREDICT_WIDE_VOCAB); ngram=$(PREDICT_WIDE_NGRAM) ;; \
		esac; \
		case " $(PREDICT_WIDER_LANGS) " in \
			*" $$lang "*) vocab=$(PREDICT_WIDER_VOCAB); ngram=$(PREDICT_WIDER_NGRAM) ;; \
		esac; \
		corpus=; corpus_in=; weight=; \
		case " $(DAKSHINA_ONLY_LANGS) $(WIKIPEDIA_LANGS) $(FINEWEB_LANGS) $(MADLAD_LANGS) $(STORYBOOK_LANGS) $(STORYWEAVER_LANGS) $(SMOL_LANGS) $(RESPELLED_LANGS) $(EBIBLE_LANGS) $(GLOTCC_LANGS) " in \
			*" $$lang "*) ;; \
			*) tw=$(TATOEBA_WEIGHT); case " $(TATOEBA_LIGHT_LANGS) " in \
				*" $$lang "*) tw=$(TATOEBA_LIGHT_WEIGHT) ;; \
			   esac; \
			   case " $(TATOEBA_HEAVY_LANGS) " in \
				*" $$lang "*) tw=$(TATOEBA_HEAVY_WEIGHT) ;; \
			   esac; \
			   case " $(WIKIPEDIA_PLUS_LANGS) " in \
				*" $$lang "*) tw=$(TATOEBA_WIKI_WEIGHT) ;; \
			   esac; \
			   case " $(DAKSHINA_LANGS) $(FINEWEB_PLUS_LANGS) $(WIKIPEDIA_PLUS_LANGS) " in \
				*" $$lang "*) corpus="--corpus $$tw:$(CURDIR)/$(PREDICT_CORPORA_DIR)/$$lang.txt"; \
				              weight="--recipe tatoeba_weight=$$tw" ;; \
				*) corpus="--corpus $(CURDIR)/$(PREDICT_CORPORA_DIR)/$$lang.txt" ;; \
			   esac; \
			   corpus_in="--input corpora/$$lang.txt=$(PREDICT_CORPORA_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(DAKSHINA_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $(DAKSHINA_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input dakshina/$$lang.txt=$(DAKSHINA_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(WIKIPEDIA_LANGS) $(WIKIPEDIA_PLUS_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $(WIKIPEDIA_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input wikipedia/$$lang.txt=$(WIKIPEDIA_DIR)/$$lang.txt" ;; \
		esac; \
		fw=; case " $(WIKIPEDIA_LANGS) $(EBIBLE_LANGS) " in \
			*" $$lang "*) case " $(FINEWEB_LANGS) $(FINEWEB_PLUS_LANGS) $(GLOTCC_LANGS) " in \
				*" $$lang "*) ww=$(WEB_WEIGHT); case " $(WEB_EVEN_LANGS) " in *" $$lang "*) ww=1 ;; esac; \
				              fw="$$ww:"; weight="$$weight --recipe web_weight=$$ww" ;; \
			   esac ;; \
		esac; \
		case " $(FINEWEB_LANGS) $(FINEWEB_PLUS_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $$fw$(FINEWEB_DIR)/$$lang.txt"; \
			              src=fineweb; case " $(FINEWEB_V1_LANGS) " in *" $$lang "*) src=fineweb-v1 ;; esac; \
			              corpus_in="$$corpus_in --input $$src/$$lang.txt=$(FINEWEB_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(MADLAD_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $(MADLAD_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input madlad/$$lang.txt=$(MADLAD_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(STORYBOOK_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $(STORYBOOK_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input storybooks/$$lang.txt=$(STORYBOOK_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(STORYWEAVER_LANGS) " in \
			*" $$lang "*) if [ ! -f $(STORYWEAVER_DIR)/$$lang.txt ]; then \
			                  echo "predict $$lang: keeps its model (no StoryWeaver stories: fetch-storyweaver needs an account)"; \
			                  continue; \
			              fi; \
			              corpus="$$corpus --corpus $(STORYWEAVER_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input storyweaver/$$lang.txt=$(STORYWEAVER_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(SMOL_LANGS) $(RESPELLED_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $(SMOL_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input smol/$$lang.txt=$(SMOL_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(RESPELLED_LANGS) " in \
			*" $$lang "*) corpus_in="$$corpus_in --input translit/$$lang.txt=translit/$$lang.txt" ;; \
		esac; \
		case " $(EBIBLE_LANGS) " in \
			*" $$lang "*) if [ ! -f $(EBIBLE_DIR)/$$lang.txt ]; then \
			                  echo "predict $$lang: keeps its model (its Bible not read: fetch-ebible)"; \
			                  continue; \
			              fi; \
			              corpus="$$corpus --corpus $(EBIBLE_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input ebible/$$lang.txt=$(EBIBLE_DIR)/$$lang.txt" ;; \
		esac; \
		case " $(GLOTCC_LANGS) " in \
			*" $$lang "*) corpus="$$corpus --corpus $$fw$(GLOTCC_DIR)/$$lang.txt"; \
			              corpus_in="$$corpus_in --input glotcc/$$lang.txt=$(GLOTCC_DIR)/$$lang.txt" ;; \
		esac; \
		words=; words_in=; \
		if [ -f wordbreak/$$lang.txt ]; then \
			words="--word-list $(CURDIR)/wordbreak/$$lang.txt"; \
			words_in="--input wordbreak/$$lang.txt=wordbreak/$$lang.txt"; \
		fi; \
		test -n "$(WORDS_GENERATION)" || { echo "no GENERATION in crates/osk-data/src/words.rs"; exit 1; }; \
		set -- predict/$$lang \
			$$corpus_in $$words_in $$weight \
			--recipe vocab_size=$$vocab --recipe ngram_keep=$$ngram \
			--recipe start_keep=$(PREDICT_START) \
			--recipe words=$$(words_gen $$lang) \
			--output $(PREDICT_OUT_DIR)/$$lang.fst --output $(PREDICT_OUT_DIR)/$$lang.ngram.bin \
			--output $(PREDICT_OUT_DIR)/$$lang.forms.fst; \
		stale "$$@" || continue; \
		echo "build-predict $$lang (vocab $$vocab, n-grams $$ngram)"; \
		$(TOOLS) build-predict -- \
			--lang $$lang \
			$$corpus \
			--out $(CURDIR)/$(PREDICT_OUT_DIR) \
			--vocab-size $$vocab \
			--ngram-keep $$ngram \
			--start-keep $(PREDICT_START) \
			$$words \
			|| exit 1; \
		record "$$@" || exit 1; \
	done

# The dialect flags: which varieties of a language use a word, and its
# spellings across them (osk_data::dialects), for the languages with a
# source. English's come from the English Speller Database (SCOWLv2) and
# Harper's dictionary (its Indian English words); Portuguese and Spanish
# from Wiktionary, as kaikki.org extracts it, read with the language's
# usual forms so that a name (`Tony`) is not taken for a regional word. A
# table keeps what the language's lexicon can use, so the lexicon is one
# of its inputs. French is left out: Wiktionary marks no French spelling
# as regional, and too few words for a table worth its share-alike terms.
DIALECT_LANGS ?= en pt es

.PHONY: dialect-sources dialect-assets
dialect-sources:
	OUT=$(SRC_DIR) ./scripts/fetch-dialect-sources.sh

dialect-assets: dialect-sources
	@$(LOCKED); for lang in $(DIALECT_LANGS); do \
		test -n "$(WORDS_GENERATION)" || { echo "no GENERATION in crates/osk-data/src/words.rs"; exit 1; }; \
		case $$lang in \
			en) inputs="--input esdb-scowl-pre.txt=$(SRC_DIR)/esdb-scowl-pre.txt \
			            --input harper-dictionary.dict=$(SRC_DIR)/harper-dictionary.dict"; \
			    flags="--esdb $(SRC_DIR)/esdb-scowl-pre.txt --harper $(SRC_DIR)/harper-dictionary.dict" ;; \
			pt|es) inputs="--input kaikki-$$lang.jsonl.gz=$(SRC_DIR)/kaikki-$$lang.jsonl.gz \
			               --input forms=$(PREDICT_OUT_DIR)/$$lang.forms.fst"; \
			    flags="--kaikki $(SRC_DIR)/kaikki-$$lang.jsonl.gz \
			           --forms $(CURDIR)/$(PREDICT_OUT_DIR)/$$lang.forms.fst" ;; \
			*)  echo "no dialect source for $$lang"; exit 1 ;; \
		esac; \
		set -- dialects/$$lang $$inputs --input lexicon=$(PREDICT_OUT_DIR)/$$lang.fst \
			--recipe words=$$(words_gen $$lang) \
			--output $(PREDICT_OUT_DIR)/$$lang.dialects.bin; \
		stale "$$@" || continue; \
		echo "build-dialects $$lang"; \
		$(TOOLS) build-dialects -- --lang $$lang $$flags \
			--lexicon $(CURDIR)/$(PREDICT_OUT_DIR)/$$lang.fst \
			--out $(CURDIR)/$(PREDICT_OUT_DIR)/$$lang.dialects.bin \
			|| exit 1; \
		record "$$@" || exit 1; \
	done

# Bring your own corpus: one language's prediction files from a corpus of
# your own, built as the release builds that language (its tier's caps,
# the sentence start's), into $(OUT)/predict/, with the text rules beside
# them in $(OUT)/rules/: a data tree ki-osk's eval-predict measures, and
# whose predict/ the keyboard reads. Not recorded in sources.lock, and
# nothing in this tree changes. TAG names the language, as LANG would but
# for being the locale's. See README, "Your own corpus".
.PHONY: own-corpus
own-corpus:
	@test -n "$(TAG)" && test -n "$(CORPUS)" && test -n "$(OUT)" || \
		{ echo "usage: make own-corpus TAG=<lang> CORPUS=<text file> OUT=<dir>"; exit 2; }
	@test -f "$(CORPUS)" || { echo "own-corpus: no file $(CORPUS)"; exit 2; }
	@lang=$(TAG); \
	vocab=$(PREDICT_VOCAB); ngram=$(PREDICT_NGRAM); \
	case " $(PREDICT_LARGE_LANGS) " in \
		*" $$lang "*) vocab=$(PREDICT_LARGE_VOCAB); ngram=$(PREDICT_LARGE_NGRAM) ;; \
	esac; \
	case " $(PREDICT_WIKI_LANGS) " in \
		*" $$lang "*) vocab=$(PREDICT_WIKI_VOCAB); ngram=$(PREDICT_WIKI_NGRAM) ;; \
	esac; \
	case " $(PREDICT_WIDE_LANGS) " in \
		*" $$lang "*) vocab=$(PREDICT_WIDE_VOCAB); ngram=$(PREDICT_WIDE_NGRAM) ;; \
	esac; \
	case " $(PREDICT_WIDER_LANGS) " in \
		*" $$lang "*) vocab=$(PREDICT_WIDER_VOCAB); ngram=$(PREDICT_WIDER_NGRAM) ;; \
	esac; \
	words=; \
	if [ -f wordbreak/$$lang.txt ]; then \
		words="--word-list $(CURDIR)/wordbreak/$$lang.txt"; \
		mkdir -p "$(OUT)/wordbreak" && cp wordbreak/$$lang.txt "$(OUT)/wordbreak/" || exit 1; \
	fi; \
	mkdir -p "$(OUT)/predict" "$(OUT)/rules" && \
	echo "build-predict $$lang from $(CORPUS) (vocab $$vocab, n-grams $$ngram) -> $(OUT)/predict" && \
	$(TOOLS) build-predict -- --lang $$lang --corpus "$(abspath $(CORPUS))" \
		--out "$(abspath $(OUT))/predict" --vocab-size $$vocab --ngram-keep $$ngram \
		--start-keep $(PREDICT_START) $$words && \
	cp rules/*.weir "$(OUT)/rules/"

# Regenerate the CJK dictionaries from the full upstream datasets — what
# the committed .bins are built from. See NOTICES.md for provenance and
# licences; several are share-alike. The kana filters keep the bundle on
# its size budget (mozc's full dump is ~750 k readings).
.PHONY: cjk-sources
cjk-sources:
	OUT=$(SRC_DIR) ./scripts/fetch-cjk-sources.sh

# Lock arguments per dictionary: inputs by stable name, recipe, outputs.
ZHFREQ_IN  = --input zh_cn_50k.txt=$(SRC_DIR)/zh_cn_50k.txt
CEDICT_IN  = --input cedict.txt=$(SRC_DIR)/cedict.txt
PINYIN_LOCK   = pinyin $(CEDICT_IN) $(ZHFREQ_IN) --output pinyin/cedict.bin
ZHUYIN_LOCK   = zhuyin $(CEDICT_IN) $(ZHFREQ_IN) --output zhuyin/cedict.bin
JYUTPING_LOCK = jyutping --input cccedict-canto-readings.txt=$(SRC_DIR)/cccedict-canto-readings.txt \
                $(ZHFREQ_IN) --output jyutping/cedict.bin
KANA_MAX_COST     ?= 7000
KANA_MAX_READINGS ?= 80000
KANJI_LOCK   = kana/mozc-kanji --input mozc-dict.tsv=$(SRC_DIR)/mozc-dict.tsv \
               --recipe max_cost=$(KANA_MAX_COST) --recipe max_readings=$(KANA_MAX_READINGS) \
               --output kana/mozc-kanji.bin
CONNECT_LOCK = kana/mozc-connection --input mozc-connection.txt=$(SRC_DIR)/mozc-connection.txt \
               --output kana/mozc-connection.bin

.PHONY: cjk-assets pinyin-assets zhuyin-assets jyutping-assets kana-assets
cjk-assets: pinyin-assets zhuyin-assets jyutping-assets kana-assets

pinyin-assets: cjk-sources
	@$(LOCKED); set -- $(PINYIN_LOCK); stale "$$@" || exit 0; \
	$(TOOLS) build-pinyin -- \
		--cedict $(SRC_DIR)/cedict.txt --freq $(SRC_DIR)/zh_cn_50k.txt \
		--out $(CURDIR)/pinyin/ \
	&& record "$$@"

# The Traditional twin of pinyin: same CC-CEDICT source, Traditional
# column, keyed by toneless Bopomofo.
zhuyin-assets: cjk-sources
	@$(LOCKED); set -- $(ZHUYIN_LOCK); stale "$$@" || exit 0; \
	$(TOOLS) build-zhuyin -- \
		--cedict $(SRC_DIR)/cedict.txt --freq $(SRC_DIR)/zh_cn_50k.txt \
		--out $(CURDIR)/zhuyin/ \
	&& record "$$@"

# Same story as zhuyin.
jyutping-assets: cjk-sources
	@$(LOCKED); set -- $(JYUTPING_LOCK); stale "$$@" || exit 0; \
	$(TOOLS) build-jyutping -- \
		--canto $(SRC_DIR)/cccedict-canto-readings.txt --freq $(SRC_DIR)/zh_cn_50k.txt \
		--out $(CURDIR)/jyutping/ \
	&& record "$$@"

kana-assets: cjk-sources
	@$(LOCKED); set -- $(KANJI_LOCK); stale "$$@" || exit 0; \
	$(TOOLS) build-kana -- \
		--mozc $(SRC_DIR)/mozc-dict.tsv \
		--max-cost $(KANA_MAX_COST) --max-readings $(KANA_MAX_READINGS) \
		--out $(CURDIR)/kana/ \
	&& record "$$@"
	@$(LOCKED); set -- $(CONNECT_LOCK); stale "$$@" || exit 0; \
	$(TOOLS) build-connection -- \
		--matrix $(SRC_DIR)/mozc-connection.txt --out $(CURDIR)/kana/ \
	&& record "$$@"

# Offline fallback: rebuild both dictionaries from the tiny curated
# seeds in seeds/, which the builders embed.
#
# DESTRUCTIVE: this OVERWRITES the committed full bundles with the seeds.
# mozc-kanji.bin goes from 4.4 MB / 80 000 readings to 4 KB / 191. That
# is the point of the target — it exists so a machine with no network can
# still produce a working dictionary — but running it by accident and
# committing the result would quietly gut CJK input. Check `git diff
# --stat` before committing after this.
#
# It does not touch the lock, so `make lock-verify` flags both files and
# the next `make refresh` rebuilds them from the real sources.
.PHONY: cjk-assets-seed
cjk-assets-seed:
	@test "$(CONFIRM)" = "yes" || { \
	  echo "cjk-assets-seed REPLACES the committed dictionaries with tiny seeds:"; \
	  echo ""; \
	  echo "    pinyin/cedict.bin     86 400 keys     ->  ~150"; \
	  echo "    kana/mozc-kanji.bin   80 000 readings ->   191"; \
	  echo ""; \
	  echo "It exists so a machine with no network can still produce a working"; \
	  echo "dictionary. If that is genuinely what you want:"; \
	  echo ""; \
	  echo "    make cjk-assets-seed CONFIRM=yes"; \
	  echo ""; \
	  echo "Otherwise you probably want 'make cjk-assets' (full, needs network)."; \
	  exit 1; }
	$(TOOLS) build-pinyin -- --seed --out $(CURDIR)/pinyin/
	$(TOOLS) build-kana -- --seed --out $(CURDIR)/kana/
	@echo ""
	@echo "NOTE: the full bundles are now seeds. ki-osk's"
	@echo "      crates/osk-core/tests/bundled_dicts.rs will fail until you"
	@echo "      restore them (git checkout) or rebuild with 'make cjk-assets'."


# Gate a rebuilt tree before it is committed: every output still there,
# with a valid header, none shrunk by more than CHECK_MAX_SHRINK.
# CHECK_BASE is the git revision to compare against.
CHECK_BASE         ?= HEAD
CHECK_MAX_SHRINK   ?= 0.10
CHECK_REPORT       ?=
# Hinglish: Hindi as it is typed in Latin letters, the hi-Latn model.
# scripts/build-hinglish.py respells Hindi's corpora word by word in the
# spellings Dakshina's romanization lexicons attest, as often as each was
# typed (the rest by rule), leaving out the romanized test sentences whose
# Latin side is eval/hi-Latn.txt; build-predict then counts Tatoeba's
# HINGLISH_TATOEBA_WEIGHT times. Its inputs are the corpora, the lexicons
# and the script. After fetch-corpora and fetch-dakshina.
HINGLISH_DIR = $(DAKSHINA_DIR)/hinglish
HINGLISH_TATOEBA_WEIGHT ?= 10
# Spelled many ways, Hinglish's words are many.
HINGLISH_VOCAB ?= 60000
HINGLISH_NGRAM ?= 60000
.PHONY: hinglish-assets
hinglish-assets:
	@$(LOCKED); d=$(DAKSHINA_DIR)/hi; \
	test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
	set -- predict/hi-Latn \
		--input corpora/hi.txt=$(PREDICT_CORPORA_DIR)/hi.txt \
		--input dakshina/hi.txt=$(DAKSHINA_DIR)/hi.txt \
		--input dakshina/hi.translit.sampled.train.tsv=$$d/lexicons/hi.translit.sampled.train.tsv \
		--input dakshina/hi.translit.sampled.dev.tsv=$$d/lexicons/hi.translit.sampled.dev.tsv \
		--input dakshina/hi.translit.sampled.test.tsv=$$d/lexicons/hi.translit.sampled.test.tsv \
		--input dakshina/hi.romanized.rejoined.test.native.txt=$$d/romanized/hi.romanized.rejoined.test.native.txt \
		--input scripts/build-hinglish.py=scripts/build-hinglish.py \
		--recipe tatoeba_weight=$(HINGLISH_TATOEBA_WEIGHT) \
		--recipe vocab_size=$(HINGLISH_VOCAB) --recipe ngram_keep=$(HINGLISH_NGRAM) \
		--recipe start_keep=$(PREDICT_START) --recipe words=$$(words_gen hi-Latn) \
		--output $(PREDICT_OUT_DIR)/hi-Latn.fst --output $(PREDICT_OUT_DIR)/hi-Latn.ngram.bin \
		--output $(PREDICT_OUT_DIR)/hi-Latn.forms.fst; \
	stale "$$@" || exit 0; \
	mkdir -p $(HINGLISH_DIR) && \
	$(PYTHON) scripts/build-hinglish.py --lexicons $$d/lexicons \
		$(PREDICT_CORPORA_DIR)/hi.txt $(HINGLISH_DIR)/tatoeba.txt && \
	$(PYTHON) scripts/build-hinglish.py --lexicons $$d/lexicons \
		--drop $$d/romanized/hi.romanized.rejoined.test.native.txt \
		$(DAKSHINA_DIR)/hi.txt $(HINGLISH_DIR)/wikipedia.txt && \
	echo "build-predict hi-Latn (vocab $(HINGLISH_VOCAB), n-grams $(HINGLISH_NGRAM))" && \
	$(TOOLS) build-predict -- --lang hi-Latn \
		--corpus $(HINGLISH_TATOEBA_WEIGHT):$(HINGLISH_DIR)/tatoeba.txt --corpus $(HINGLISH_DIR)/wikipedia.txt \
		--out $(CURDIR)/$(PREDICT_OUT_DIR) --vocab-size $(HINGLISH_VOCAB) \
		--ngram-keep $(HINGLISH_NGRAM) --start-keep $(PREDICT_START) && \
	record "$$@"

# The English words each language with a transliteration table writes in
# its script, which people type as English spells them
# (translit/<lang>.english.txt, osk_data::translit::Scheme::with_english):
# CMUdict's pronunciations spelled in Latin letters as the language's
# sounds are typed, read by its table, the likeliest reading its lexicon
# has kept (crates/osk-data-tools/src/bin/build_english.rs). A word that is
# not among English's ENGLISH_TOP commonest (a name, or a word of another
# language CMUdict has too) is left out where the table reads it as a word
# of the language already. Made anew where CMUdict, the table, the
# lexicons or the tool changed, so after predict-assets; after
# `make fetch-cmudict`.
ENGLISH_TOP ?= 20000
# Not Greek's, Persian's, Armenian's, Mongolian's, Santali's or Yiddish's:
# their measures (Greeklish, Wiktionary's headwords) hold no English words
# to gain on, and the readings English's add cost them; nor Lao's or
# Garo's in the Bengali script, which nothing measures; nor Vai's or
# Nuosu's, which have no lexicon to keep a reading.
ENGLISH_NOT_LANGS ?= el fa hy mn sat yi vai ii lo grt-Beng
ENGLISH_LANGS ?= $(filter-out $(ENGLISH_NOT_LANGS),$(sort $(patsubst translit/%.txt,%,$(filter-out %.english.txt,$(wildcard translit/*.txt)))))
.PHONY: english-assets
english-assets:
	@$(LOCKED); test -f $(CMUDICT_DIR)/cmudict.dict || { echo "no $(CMUDICT_DIR)/cmudict.dict: run make fetch-cmudict"; exit 1; }; \
	for lang in $(ENGLISH_LANGS); do \
		set -- english/$$lang \
			--input cmudict.dict=$(CMUDICT_DIR)/cmudict.dict \
			--input translit/$$lang.txt=translit/$$lang.txt \
			--input predict/$$lang.fst=$(PREDICT_OUT_DIR)/$$lang.fst \
			--input predict/en.fst=$(PREDICT_OUT_DIR)/en.fst \
			--input build_english.rs=crates/osk-data-tools/src/bin/build_english.rs \
			--recipe english_top=$(ENGLISH_TOP) \
			--output translit/$$lang.english.txt; \
		stale "$$@" || continue; \
		$(TOOLS) build-english -- --table translit/$$lang.txt \
			--lexicon $(PREDICT_OUT_DIR)/$$lang.fst --cmudict $(CMUDICT_DIR)/cmudict.dict \
			--english-words $(PREDICT_OUT_DIR)/en.fst --english-top $(ENGLISH_TOP) --out translit/$$lang.english.txt \
			--source "The English words $$lang writes in its script, as its table reads them (make english-assets): from CMUdict (cmusphinx/cmudict; its notice in NOTICES.md) and predict/$$lang.fst." && \
		record "$$@" || exit 1; \
	done

# How often each transliteration table (translit/<lang>.txt), with its
# language's lexicon, puts the word meant first, as the composer's strip
# offers them: on the test half of Dakshina's romanized Wikipedia
# sentences (every word once; scripts/dakshina-halves.py cuts the halves)
# and on its romanization lexicon's test words (each romanization as often
# as it was typed); and the keystrokes the strip saves, typing the test
# sentences' first 20 000 words a letter at a time, each sentence's words
# ranked after the words before them with the language's n-grams, as the
# keyboard ranks them. After `make fetch-dakshina`; the tables' costs are
# fitted on what these leave out (fit-translit, below). Then FIT_BORROWED's
# tables, on the related language's test sentences and words, of the words
# the two share. Then the tables Dakshina has nothing for, on Aksharantar's
# words romanized by hand (mostly rare words and names, so what the lexicon
# has is the measure): after `make fetch-aksharantar`. And Greek's, on
# people's Greeklish: after `make fetch-greeklish`. And Yiddish's, on
# Wiktionary's words and their romanizations, a reading right when it is
# the word but for its points (eval-translit --unpointed): after `make
# fetch-wiktionary-romanized`. Each table is read with the English words
# its language writes, where it has them (translit/<lang>.english.txt,
# english-assets).
TRANSLIT_EVAL_LANGS ?= bn gu hi kn ml mr pa sd si ta te ur
DAKSHINA_TEST = romanized/$$lang.romanized.rejoined.aligned.cased_nopunct.test.tsv
TRANSLIT_ENGLISH = $$(test -f translit/$$lang.english.txt && echo --english translit/$$lang.english.txt)
.PHONY: eval-translit
eval-translit:
	@for lang in $(TRANSLIT_EVAL_LANGS); do \
		d=$(DAKSHINA_DIR)/$$lang; \
		test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
		test -f $$d/$(DAKSHINA_TEST) || $(PYTHON) scripts/dakshina-halves.py $(DAKSHINA_DIR) $$lang || exit 1; \
		echo "$$lang, romanized sentences (test):"; \
		$(TOOLS) eval-translit -- --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lexicon predict/$$lang.fst \
			--ngrams predict/$$lang.ngram.bin --pairs $$d/$(DAKSHINA_TEST) | tail -n 1 || exit 1; \
		echo "$$lang, romanization lexicon (test):"; \
		$(TOOLS) eval-translit -- --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lexicon predict/$$lang.fst \
			--pairs $$d/lexicons/$$lang.translit.sampled.test.tsv | tail -n 1 || exit 1; \
		echo "$$lang, typed a letter at a time:"; \
		$(TOOLS) eval-translit -- --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lexicon predict/$$lang.fst \
			--ngrams predict/$$lang.ngram.bin --pairs $$d/$(DAKSHINA_TEST) \
			--keystrokes --limit 20000 | tail -n 1 || exit 1; \
	done
	@for pair in $(FIT_BORROWED); do \
		lang=$${pair%%:*}; from=$${pair##*:}; d=$(DAKSHINA_DIR)/$$from; \
		test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
		echo "$$lang, $$from's romanized sentences (test), the words they share:"; \
		$(TOOLS) eval-translit -- --known --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lang $$lang \
			--lexicon predict/$$lang.fst --ngrams predict/$$lang.ngram.bin \
			--pairs $$d/romanized/$$from.romanized.rejoined.aligned.cased_nopunct.test.tsv \
			| tail -n 1 || exit 1; \
		echo "$$lang, $$from's romanization lexicon (test), the words they share:"; \
		$(TOOLS) eval-translit -- --known --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lang $$lang \
			--lexicon predict/$$lang.fst --pairs $$d/lexicons/$$from.translit.sampled.test.tsv \
			| tail -n 1 || exit 1; \
	done
	@for lang in $(AKSHARANTAR_LANGS) $(AKSHARANTAR_RESPELLED); do \
		p=$(AKSHARANTAR_DIR)/$$lang.tsv; \
		test -f $$p || { echo "no $$p: run make fetch-aksharantar (and aksharantar-respelled)"; exit 1; }; \
		echo "$$lang, Aksharantar's words:"; \
		$(TOOLS) eval-translit -- --table translit/$$lang.txt $(TRANSLIT_ENGLISH) --lexicon predict/$$lang.fst \
			--pairs $$p | tail -n 1 || exit 1; \
	done
	@lang=el; p=$(GREEKLISH_DIR)/el.tsv; \
	test -f $$p || { echo "no $$p: run make fetch-greeklish"; exit 1; }; \
	echo "el, AUEB's Greeklish:"; \
	$(TOOLS) eval-translit -- --table translit/el.txt $(TRANSLIT_ENGLISH) --lexicon predict/el.fst \
		--pairs $$p | tail -n 1
	@for lang in $(WIKTIONARY_ROMANIZED_LANGS); do \
		p=$(WIKTIONARY_ROMANIZED_DIR)/$$lang.tsv; \
		test -f $$p || { echo "no $$p: run make fetch-wiktionary-romanized"; exit 1; }; \
		case $$lang in yi) u=--unpointed; but=", the words but for their points" ;; *) u=; but= ;; esac; \
		echo "$$lang, Wiktionary's romanized words$$but:"; \
		$(TOOLS) eval-translit -- $$u --table translit/$$lang.txt $(TRANSLIT_ENGLISH) \
			--lexicon predict/$$lang.fst --pairs $$p | tail -n 1 || exit 1; \
	done

# The costs of the Dakshina languages' tables (each way's after its
# colon, and an abugida's cluster, schwa, final and final-virama), fitted
# to the romanizations of its lexicons' training words, each held to the
# table's own (crates/osk-data-tools/src/bin/fit_translit.rs); of the
# rounds (the table's own costs the first), the one that puts the most
# of its dev words and dev sentences' words first is written into
# translit/<lang>.txt. Then the Aksharantar languages' tables, fitted to
# four fifths of the words its train and valid splits romanized by hand
# and of Wikidata's names, chosen by the other fifth. Then the tables of
# languages neither has, each fitted to a related language's Dakshina
# romanizations of the words the two share (FIT_BORROWED, lang:from;
# fit-translit --known). eval-translit's test sentences and words are
# left out. After `make fetch-dakshina` and `make fetch-aksharantar`. A
# table fitted before starts from its fitted costs.
FIT_TRANSLIT_LANGS ?= $(DAKSHINA_LANGS)
FIT_AKSHARANTAR_LANGS ?= $(AKSHARANTAR_LANGS) $(AKSHARANTAR_RESPELLED)
FIT_BORROWED ?= bho:hi awa:hi mag:hi hne:hi sd-Deva:hi gbm:hi raj:hi anp:hi dty:hi new:hi pnb:ur skr:ur brh:ur khw:ur tcy:kn wsg:te \
	ahr:mr bfy:hi bgq:hi bns:hi hlb:hi kfq:hi kfy:hi kru:hi mjl:hi noe:hi sjp:hi rkt:bn bpy:bn
DAKSHINA_DEV = romanized/$$lang.romanized.rejoined.aligned.cased_nopunct.dev.tsv
.PHONY: fit-translit
fit-translit:
	@for lang in $(FIT_TRANSLIT_LANGS); do \
		d=$(DAKSHINA_DIR)/$$lang; \
		test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
		test -f $$d/$(DAKSHINA_DEV) || $(PYTHON) scripts/dakshina-halves.py $(DAKSHINA_DIR) $$lang || exit 1; \
		$(TOOLS) fit-translit -- --table translit/$$lang.txt --lexicon predict/$$lang.fst \
			--train $$d/lexicons/$$lang.translit.sampled.train.tsv \
			--dev $$d/lexicons/$$lang.translit.sampled.dev.tsv --dev $$d/$(DAKSHINA_DEV) \
			--write || exit 1; \
	done
	@for lang in $(FIT_AKSHARANTAR_LANGS); do \
		p=$(AKSHARANTAR_DIR)/$$lang; \
		test -f $$p.fit.tsv || { echo "no $$p.fit.tsv: run make fetch-aksharantar (and aksharantar-respelled)"; exit 1; }; \
		$(TOOLS) fit-translit -- --table translit/$$lang.txt --lexicon predict/$$lang.fst \
			--train $$p.fit.tsv --dev $$p.choose.tsv --write || exit 1; \
	done
	@for pair in $(FIT_BORROWED); do \
		lang=$${pair%%:*}; from=$${pair##*:}; d=$(DAKSHINA_DIR)/$$from; \
		test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
		test -f $$d/romanized/$$from.romanized.rejoined.aligned.cased_nopunct.dev.tsv || \
			$(PYTHON) scripts/dakshina-halves.py $(DAKSHINA_DIR) $$from || exit 1; \
		$(TOOLS) fit-translit -- --known --table translit/$$lang.txt --lang $$lang \
			--lexicon predict/$$lang.fst --train $$d/lexicons/$$from.translit.sampled.train.tsv \
			--dev $$d/lexicons/$$from.translit.sampled.dev.tsv \
			--dev $$d/romanized/$$from.romanized.rejoined.aligned.cased_nopunct.dev.tsv \
			--write || exit 1; \
	done

# How much a learned ranking of the readings would do
# (crates/osk-data-tools/src/bin/fit_ranker.rs, osk_data::translit::Ranker:
# a weighed sum of each reading's likelihood, cost, context, ... and a few
# tanh units of them, held to the default): for each Dakshina language,
# how often the word meant is a reading at all, how often the default
# ranking puts it first, and how often a ranker learned from its training
# words and its even dev sentences does, chosen by its dev words and odd
# dev sentences. Nothing is written (fit-ranker --write would put it in
# the table's [ranker] section); no table has a ranker, as the default
# ranking does as well. After `make fetch-dakshina`.
FIT_RANKER_LANGS ?= $(DAKSHINA_LANGS)
.PHONY: fit-ranker
fit-ranker:
	@for lang in $(FIT_RANKER_LANGS); do \
		d=$(DAKSHINA_DIR)/$$lang; \
		test -d $$d || { echo "no $$d: run make fetch-dakshina"; exit 1; }; \
		test -f $$d/$(DAKSHINA_DEV) || $(PYTHON) scripts/dakshina-halves.py $(DAKSHINA_DIR) $$lang || exit 1; \
		$(TOOLS) fit-ranker -- --table translit/$$lang.txt --lexicon predict/$$lang.fst \
			--ngrams predict/$$lang.ngram.bin --train $$d/lexicons/$$lang.translit.sampled.train.tsv \
			--dev $$d/lexicons/$$lang.translit.sampled.dev.tsv --halve $$d/$(DAKSHINA_DEV) || exit 1; \
	done

# The transliteration layouts (layouts/<lang>-abc.json), one for each
# table in translit/: the US keys typing into the language's composer.
.PHONY: translit-layouts
translit-layouts:
	$(PYTHON) scripts/build-translit-layouts.py

# The layouts that are another language's keys under its own name
# (layouts/bho.json, mai.json and sa.json are Hindi's, pnb.json Urdu's
# and ݨ, yi.json Hebrew's and Yiddish's pointed letters).
.PHONY: derived-layouts
derived-layouts:
	$(PYTHON) scripts/build-derived-layouts.py

# The layouts made from Keyman's touch keyboards, for the languages
# xkeyboard-config has no keymap of (layouts/ksw.json, Sgaw Karen's;
# ojb.json, Northwestern Ojibwe's; thirteen of a script of their own,
# ccp.json to osa.json; hac.json to nod.json, Gorani's to Northern
# Thai's; and und-fonipa.json, the IPA's, on the US keys): the
# keyboards' files fetched at a pinned commit, sha256-checked.
.PHONY: keyman-layouts
keyman-layouts:
	$(PYTHON) scripts/build-keyman-layouts.py

# Vai's and Nuosu's keyboards, whose Keyman keyboards type each syllable
# as Latin letters: their transliteration tables (translit/vai.txt,
# translit/ii.txt), what each syllable is typed as, found by running the
# keyboards' rules, and the layouts that type through them
# (layouts/vai.json, ii.json); the files fetched at a pinned commit,
# sha256-checked.
.PHONY: keyman-composers
keyman-composers:
	$(PYTHON) scripts/build-keyman-composers.py

# The layouts of languages no text here predicts, their letters from
# CLDR's exemplar characters (layouts/nv.json, Navajo's): each language's
# CLDR file fetched at the release-49 commit, sha256-checked.
.PHONY: exemplar-layouts
exemplar-layouts:
	$(PYTHON) scripts/build-exemplar-layouts.py

.PHONY: check
check:
	$(PYTHON) scripts/build-translit-layouts.py --check
	$(PYTHON) scripts/build-derived-layouts.py --check
	$(PYTHON) scripts/check-assets.py --base $(CHECK_BASE) \
		--max-shrink $(CHECK_MAX_SHRINK) \
		$(if $(CHECK_REPORT),--report $(CHECK_REPORT))

.PHONY: lock-verify
lock-verify:
	$(LOCKTOOL) verify

# One release of language packs (packs.toml) in dist/packs/, every file a
# release asset: packs.json (each pack's manifest — paths, sizes, sha256,
# licences, upstream inputs from sources.lock — and the asset it is served
# in), each pack's files in one archive (pack.<id>.tar.gz), and NOTICES.md.
# Named after the crates' version. Refuses a data file that no pack
# claims, then reads the release back as a client would.
PACKS_OUT ?= dist/packs
.PHONY: packs
packs:
	$(TOOLS) make-packs -- --out $(PACKS_OUT)

# The release version: one number for the format crate and the data,
# tagged v$(VERSION) when it reaches the default branch (release.yml).
# PART=patch when the format and the crate's API stay as they are -- new
# data, the monthly refresh's bump; fixes; documentation -- and minor when
# either changes or the set of packs does. See scripts/version.py.
VERSION = $(shell python3 scripts/version.py get)
PART   ?= patch
.PHONY: version bump-version
version:
	@python3 scripts/version.py get
bump-version:
	python3 scripts/version.py bump $(PART)

# A released version names one content: refuse a tree that changes what
# v$(VERSION) contains while that release exists (ci.yml runs this).
.PHONY: check-version
check-version:
	python3 scripts/version.py check

# Every asset of release v$(VERSION), in dist/release/: the packs
# (packs.json, each pack's files in one archive, pack.<id>.tar.gz, and
# NOTICES.md), the all-languages bundle ki-osk-lang-$(VERSION).tar.xz and
# SHA256SUMS. The bundle is every pack installed from those assets as a
# client installs them:
# `tar -xJf ki-osk-lang-$(VERSION).tar.xz -C /usr/share/ki-osk`. The same
# commit gives the same bytes; the bundle's entries carry its time. GitHub
# keeps at most RELEASE_MAX_ASSETS in a release, and refuses the upload
# of one more, so a release with more is refused here, before any upload
# (a refresh adds its corpora, one asset more).
RELEASE_OUT       ?= dist/release
RELEASE_MAX_ASSETS = 1000
SOURCE_DATE_EPOCH ?= $(shell git log -1 --format=%ct 2>/dev/null || echo 0)
.PHONY: release
release:
	$(TOOLS) make-packs -- --out $(RELEASE_OUT) --bundle --mtime $(SOURCE_DATE_EPOCH)
	xz -9 -T1 -f $(RELEASE_OUT)/ki-osk-lang-$(VERSION).tar
	@$(MAKE) -s release-sums
	@n=$$(ls $(RELEASE_OUT) | wc -l); \
	if [ $$((n + 1)) -gt $(RELEASE_MAX_ASSETS) ]; then \
		echo "release v$(VERSION): $$n assets, and a refresh's corpora one more:" \
		     "GitHub keeps at most $(RELEASE_MAX_ASSETS) in a release"; exit 1; \
	fi; \
	echo "release v$(VERSION): $$n assets in $(RELEASE_OUT)"

# SHA256SUMS over every other asset in $(RELEASE_OUT), in C-locale name
# order so it does not depend on whose machine wrote it. Run again after
# adding an asset (release.yml adds a refresh's corpora).
.PHONY: release-sums
release-sums:
	cd $(RELEASE_OUT) && find . -maxdepth 1 -type f ! -name 'SHA256SUMS*' -printf '%P\0' \
	  | LC_ALL=C sort -z | xargs -0 sha256sum -- > SHA256SUMS.tmp && mv SHA256SUMS.tmp SHA256SUMS

# `make -s print-PREDICT_LANGS` — lets the workflows read a variable
# instead of keeping a second copy of it.
print-%:
	@echo $($*)
