# Notices

Attributions and licences for the data in this repository and the files
built from it. An installed system has the same files under
`/usr/share/ki-osk/`. `sources.lock` records the sha256 of the upstream
file each output was built from, and each pack's manifest names its own
sources and licences.

The code (the Makefile, `crates/`, `scripts/`, the workflows and
`packs.toml`) is MIT licensed (`LICENSE`), as are the text rules in
`rules/`, the Pinyin tables in `pinyin/` and the transliteration tables
in `translit/` except Vai's and Nuosu's. Everything else keeps the
licence of the data it was built from, below; the seeds in `seeds/` are
excerpts of the datasets they are listed under.

**Several licences are share-alike** (CC BY-SA): whoever redistributes
those files, or anything built from them, takes on their terms.

The prediction models (`predict/`) hold word lists and counts of words
and of word pairs and triples, made from the text named below: the text
is normalized, cut into sentences and words, and filtered to the
language. Only the held-out text in `eval/` is committed; the training
text is not.

## Dictionaries

- **CC-CEDICT** — CC BY-SA 4.0, share-alike.
  `pinyin/cedict.bin` (Pinyin → Simplified Hanzi), `zhuyin/cedict.bin`
  (Bopomofo → Traditional Hanzi) and `seeds/pinyin/seed.cedict.txt`.
  Source: https://www.mdbg.net/chinese/dictionary?page=cc-cedict
- **CC-Canto Cantonese readings for CC-CEDICT** — CC BY-SA 3.0,
  share-alike, © 2015 Pleco Software Incorporated, with CC-CEDICT's own
  portions as above. `jyutping/cedict.bin` (Jyutping → Traditional
  Hanzi) and `seeds/jyutping/seed.canto.txt`.
  Source: https://cantonese.org/download.html
- **FrequencyWords** — MIT, © 2016 Hermit Dave. Its Simplified Chinese
  list orders the Pinyin, Zhuyin and Jyutping candidates; none of it is
  redistributed. Source: https://github.com/hermitdave/FrequencyWords
- **mozc** — 3-clause BSD (Google), its dictionary data under the IPAdic
  licence (NAIST, with ICOT's conditions) and the Okinawa dictionary's
  public-domain dedication, below. `kana/mozc-kanji.bin` (kana → kanji,
  from the OSS system dictionary, with each word's cost and POS ids),
  `kana/mozc-connection.bin` (its POS connection-cost matrix) and
  `seeds/kana/seed.mozc.txt`. Source: https://github.com/google/mozc

mozc's notice (its `LICENSE`; "Files: src/data/dictionary*" are the
dictionary data these files are made from):

```text
Copyright 2010-2018, Google Inc.
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

  * Redistributions of source code must retain the above copyright
    notice, this list of conditions and the following disclaimer.
  * Redistributions in binary form must reproduce the above
    copyright notice, this list of conditions and the following disclaimer
    in the documentation and/or other materials provided with the
    distribution.
  * Neither the name of Google Inc. nor the names of its
    contributors may be used to endorse or promote products derived from
    this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

---

Files: src/data/dictionary*

Copyright 2000, 2001, 2002, 2003 Nara Institute of Science
and Technology.  All Rights Reserved.

Use, reproduction, and distribution of this software is permitted.
Any copy of this software, whether in its original form or modified,
must include both the above copyright notice and the following
paragraphs.

Nara Institute of Science and Technology (NAIST),
the copyright holders, disclaims all warranties with regard to this
software, including all implied warranties of merchantability and
fitness, in no event shall NAIST be liable for
any special, indirect or consequential damages or any damages
whatsoever resulting from loss of use, data or profits, whether in an
action of contract, negligence or other tortuous action, arising out
of or in connection with the use or performance of this software.

A large portion of the dictionary entries
originate from ICOT Free Software.  The following conditions for ICOT
Free Software applies to the current dictionary as well.

Each User may also freely distribute the Program, whether in its
original form or modified, to any third party or parties, PROVIDED
that the provisions of Section 3 ("NO WARRANTY") will ALWAYS appear
on, or be attached to, the Program, which is distributed substantially
in the same form as set out herein and that such intended
distribution, if actually made, will neither violate or otherwise
contravene any of the laws and regulations of the countries having
jurisdiction over the User or the intended distribution itself.

NO WARRANTY

The program was produced on an experimental basis in the course of the
research and development conducted during the project and is provided
to users as so produced on an experimental basis.  Accordingly, the
program is provided without any warranty whatsoever, whether express,
implied, statutory or otherwise.  The term "warranty" used herein
includes, but is not limited to, any warranty of the quality,
performance, merchantability and fitness for a particular purpose of
the program and the nonexistence of any infringement or violation of
any right of any third party.

Each user of the program will agree and understand, and be deemed to
have agreed and understood, that there is no warranty whatsoever for
the program and, accordingly, the entire risk arising from or
otherwise connected with the program is assumed by the user.

Therefore, neither ICOT, the copyright holder, or any other
organization that participated in or was otherwise related to the
development of the program and their respective officials, directors,
officers and other employees shall be held liable for any and all
damages, including, without limitation, general, special, incidental
and consequential damages, arising out of or otherwise in connection
with the use or inability to use the program or any product, material
or result produced or otherwise obtained by using the program,
regardless of whether they have been advised of, or otherwise had
knowledge of, the possibility of such damages at any time during the
project or thereafter.  Each user will be deemed to have agreed to the
foregoing by his or her commencement of use of the program.  The term
"use" as used herein includes, but is not limited to, the use,
modification, copying and distribution of the program and the
production of secondary products from the program.

In the case where the program, whether in its original form or
modified, was distributed or delivered to or received by a user from
any person, organization or entity other than ICOT, unless it makes or
grants independently of ICOT any specific warranty to the user in
writing, such person, organization or entity, will also be exempted
from and not be held liable to the user for any such damages as noted
above as far as the program is concerned.

---

Files: src/data/dictionary*

Public Domain Dataです。使用・変更・配布に関しては一切の制限をつけません。
商品などに組み込むことも自由に行なってください。すでにいくつかの辞書には沖縄辞書が採用されています。
勝手ながら、沖縄辞書に寄贈された辞書も in the Public Domain' 扱いとさせていただきます。
```

Source: https://github.com/google/mozc/blob/add20269d1d3ad433139364dd6f5444c0f3a6c92/LICENSE

## Prediction corpora

### Tatoeba

**Tatoeba's sentences are CC BY 2.0 FR**
(https://downloads.tatoeba.org/exports/per_language/). Most models learn
from them, alone or beside the text below. Every 20th sentence by id, and
any sentence with the same text, is held out; the first 1 500 are
`eval/<lang>.txt`. The models and that held-out text carry Tatoeba's
terms, and attribution to the Tatoeba project goes with any
redistribution.

### The Dakshina dataset

**CC BY-SA 4.0**, share-alike, Google Research
(https://github.com/google-research-datasets/dakshina). Its Wikipedia
text trains the models of Gujarati, Kannada, Malayalam, Punjabi, Sindhi,
Sinhala, Tamil, Telugu and Urdu, and of Hindi, Bengali and Marathi beside
Tatoeba's; its held-out text is their `eval/<lang>.txt`. Hinglish
(`hi-Latn`) is Hindi's text respelled as its romanization lexicons spell
it. Its romanizations fit and measure the transliteration tables (below).
Those packs, models and held-out text carry its terms. Its authors ask
that it be cited: Brian Roark, Lawrence Wolf-Sonkin, Christo Kirov,
Sabrina J. Mielke, Cibu Johny, Işın Demirşahin and Keith Hall,
"Processing South Asian Languages Written in the Latin Script: the
Dakshina Dataset", LREC 2020.

### Wikipedia and the Wikimedia Incubator

**CC BY-SA 4.0**, share-alike, by each wiki's contributors (each
article's history, at its wiki, names them). Some models learn from their
language's Wikipedia or Incubator test wiki: Wikimedia's CirrusSearch
dumps, pinned by sha256 in `scripts/fetch-wikipedia.sh`, cut into
sentences by `scripts/wikipedia-text.py`, with words in other scripts and
bot-written stubs left out. Part of each wiki's articles is held out, and
the first 500 of their sentences are `eval/<lang>.txt`. Those packs,
models and held-out text carry these terms.

### FineWeb-2 and FineWeb

Contains information from [FineWeb-2](https://huggingface.co/datasets/HuggingFaceFW/fineweb-2)
which is made available under the [ODC Attribution License](https://opendatacommons.org/licenses/by/1-0/).

Contains information from [FineWeb](https://huggingface.co/datasets/HuggingFaceFW/fineweb)
which is made available under the [ODC Attribution License](https://opendatacommons.org/licenses/by/1-0/).

Both are Hugging Face's text from Common Crawl's crawls (Penedo et al.,
"FineWeb2: One Pipeline to Scale Them All", arXiv 2506.20920; "The
FineWeb Datasets: Decanting the Web for the Finest Text Data at Scale",
arXiv 2406.17557), **their use subject to [Common Crawl's Terms of
Use](https://commoncrawl.org/terms-of-use)**. FineWeb-2's files, and the
part of FineWeb's English read, are pinned by sha256 in
`scripts/fetch-fineweb.sh`; `scripts/fineweb-text.py` keeps the
documents that read as their language. The text is not here: the models
are. Each pack with such a model names the dataset among its sources,
with this licence.

No document from bible.is, whose terms allow only personal,
non-commercial use, is read from any source.

### MADLAD-400

Google; Kudugunta et al., "MADLAD-400: A Multilingual And Document-Level
Large Audited Dataset", arXiv 2309.04662
(https://huggingface.co/datasets/allenai/MADLAD-400). **Its card releases
it under CC BY 4.0** (its metadata says ODC-By 1.0), **its use subject to
Common Crawl's Terms of Use**. Its files are pinned by sha256 in
`scripts/fetch-madlad.sh`. The text is not here: the models are, and each
names MADLAD-400 among its sources, with that licence.

### GlotCC

Kargaran, Yvon and Schütze, "GlotCC: An Open Broad-Coverage CommonCrawl
Corpus and Pipeline for Minority Languages", NeurIPS 2024
(https://huggingface.co/datasets/cis-lmu/GlotCC-V1). **Its card licenses
its packaging, metadata and annotations CC0 1.0, the text being under
[Common Crawl's Terms of Use](https://commoncrawl.org/terms-of-use)**.
Its files are pinned by sha256 in `scripts/fetch-glotcc.sh`. The text is
not here: the models are, and each names GlotCC among its sources.

### The African Storybook

Picture books for children published at
[africanstorybook.org](https://www.africanstorybook.org/) (an initiative
of Saide), read as the Global African Storybook Project's
[asp-raw-db](https://github.com/global-asp/asp-raw-db) keeps them, at a
commit pinned by sha256 in `scripts/fetch-storybooks.sh`. Only the
stories under **CC BY 3.0 or CC BY 4.0** are read. Each story's author
and illustrator are named in its file there and on its page at
africanstorybook.org, with its licence. The stories are not here: the
models are, and each names the African Storybook among its sources, with
those licences. Bukusu's and Malawi Lomwe's keyboards take their letters
from their stories there.

### StoryWeaver

Picture books for children published at
[storyweaver.org.in](https://storyweaver.org.in/) by Pratham Books,
**each under CC BY 4.0**. The stories read are listed in
`scripts/storyweaver-stories.tsv` by id and slug, each pinned by the
sha256 of its text; each story's page,
`https://storyweaver.org.in/en/stories/<slug>`, names its author,
translator, illustrator and publisher, the story it was translated from,
and its licence. The stories are not here: the models are, and each
names StoryWeaver among its sources, with that licence.

### SMOL

Caswell et al., "SMOL: Professionally translated parallel data for 115
under-represented languages", 2025
([google/smol](https://huggingface.co/datasets/google/smol)): English
text translated by professional translators, **released by Google
Research under CC BY 4.0**. Its files are pinned by sha256 in
`scripts/fetch-smol.sh`. The translations are not here: the models are,
and each names SMOL among its sources, with that licence. Garo's model
in the Bengali script learns from SMOL's Garo spelled by its
transliteration table; Pulaar's keyboard takes its letters from SMOL's
Pulaar sentences.

### eBible.org

Bible translations read from [eBible.org](https://ebible.org/), each
**made available by its holders under the [Creative Commons
Attribution-ShareAlike 4.0](https://creativecommons.org/licenses/by-sa/4.0/)
licence**, as its about page says:

- Southern Oromo's: *Kitaaba Woyyuu*, the Bible in Oromo,
  Borana-Arsi-Guji, copyright © 2025 The Word for the World
  International; contributor: Bible Society of Ethiopia
  ([eBible.org: gax](https://ebible.org/find/details.php?id=gax)).
- Kituba's, of the Congo Republic: *Mambu ya Nzambi*, the Bible in
  Kituba, copyright © 2025 Wycliffe Bible Translators, Inc.; contributor:
  Wycliffe USA ([eBible.org: mkw](https://ebible.org/find/details.php?id=mkw)).
- Yaka's: *Yaka NT*, the New Testament in the Yaka language of the
  Democratic Republic of the Congo, copyright © 2022 The Seed Company in
  coordination with Forum Communautaire des Traducteurs de la Bible et
  Alphabétisation ([eBible.org: yaf](https://ebible.org/find/details.php?id=yaf)).
- Gamo's, beside its FineWeb-2 text: *Geeshsha Mexaafa*, the Bible in the
  Gamo language of Ethiopia, Latin script, copyright © 2024 The Word for
  the World International ([eBible.org:
  gmvl](https://ebible.org/find/details.php?id=gmvl)), and *Gamo Geesha
  Maxxafa New Testament*, the New Testament in the Gamo language of
  Ethiopia, copyright © 2017 The Word for the World International;
  contributor: The Word for the World Ethiopia ([eBible.org:
  gmvggm](https://ebible.org/find/details.php?id=gmvggm)), **made
  available under the [Creative Commons Attribution
  4.0](https://creativecommons.org/licenses/by/4.0/) licence**.

Each translation's verses (`<id>_vpl.txt`) are pinned by sha256 in
`scripts/fetch-ebible.sh`. **What was done to them**
(`scripts/ebible-text.py`): each chapter's verses read as running text,
without their references, footnote marks and brackets; cut into
sentences; normalized to NFC, an apostrophe written ’ or ‘ between
letters read as '; every 10th chapter held out to measure the model on.
The text is not here: the models are. The holders endorse neither the
models nor this repository. **The packs of those four languages carry
the same licence, share-alike** (Gamo's CC BY 4.0 too), and each names
its Bibles and their holders among its sources.

## Transliteration tables

`translit/<lang>.txt` were written here, MIT licensed, except Vai's and
Nuosu's (under Keyboard layouts, below). Their costs are fitted
(`make fit-translit`) to romanizations from the Dakshina dataset (above)
and from AI4Bharat's Aksharantar dataset (its card: the manually
collected data CC BY, the mined and existing data CC0; "Aksharantar:
Towards Building Open Transliteration Tools for the Next Billion Users",
arXiv 2205.03018); no word of either is in the tables, and the packs of
the tables fitted so name the dataset (`packs.toml`,
`[[translit.fitted]]`). They are measured (`make eval-translit`) on
romanizations nothing here ships: Dakshina's and Aksharantar's test
words; AUEB's Greeklish (Toumazatos, Pavlopoulos, Androutsopoulos and
Vassos, "Still All Greeklish to Me: Greeklish to Greek Transliteration",
LREC-COLING 2024; github.com/nlpaueb/greeklish, Apache-2.0); and
Wiktionary's romanized words as kaikki.org extracts them (CC BY-SA 4.0).
Their layouts, `layouts/<lang>-abc.json`, are the US layout's keys, under
the keyboard layouts' notices below.

### English words (CMUdict)

`translit/<lang>.english.txt`, the English words a language writes in
its script, are made from the Carnegie Mellon University Pronouncing
Dictionary (https://github.com/cmusphinx/cmudict, pinned by sha256 in
`scripts/fetch-cmudict.sh`): each pronunciation spelled as the language's
sounds are typed and read by its table, the likeliest reading its
lexicon has kept (`make english-assets`). Under CMUdict's notice:

```text
Copyright (C) 1993-2015 Carnegie Mellon University. All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions
are met:

1. Redistributions of source code must retain the above copyright
   notice, this list of conditions and the following disclaimer.
   The contents of this file are deemed to be source code.

2. Redistributions in binary form must reproduce the above copyright
   notice, this list of conditions and the following disclaimer in
   the documentation and/or other materials provided with the
   distribution.

This work was supported in part by funding from the Defense Advanced
Research Projects Agency, the Office of Naval Research and the National
Science Foundation of the United States of America, and by member
companies of the Carnegie Mellon Sphinx Speech Consortium. We acknowledge
the contributions of many volunteers to the expansion and improvement of
this dictionary.

THIS SOFTWARE IS PROVIDED BY CARNEGIE MELLON UNIVERSITY ``AS IS'' AND
ANY EXPRESSED OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
PURPOSE ARE DISCLAIMED.  IN NO EVENT SHALL CARNEGIE MELLON UNIVERSITY
NOR ITS EMPLOYEES BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

## Word lists

`wordbreak/th.txt`, `lo.txt`, `km.txt` and `my.txt` are ICU 79.1's
word-break dictionaries (`thaidict.txt`, `laodict.txt`, `khmerdict.txt`,
`burmesedict.txt`), as ICU has them, pinned by sha256 in
`scripts/fetch-word-lists.sh`. Their copyright lines:

- Thai: "Copyright (C) 2016 and later: Unicode, Inc. and others. License
  & terms of use: http://www.unicode.org/copyright.html. Copyright (c)
  2006-2015 International Business Machines Corporation, Apple Inc., and
  others. All Rights Reserved."
- Lao: "Copyright (C) 2016 and later: Unicode, Inc. and others. License &
  terms of use: http://www.unicode.org/copyright.html. Copyright (c) 2015
  International Business Machines Corporation and others. All Rights
  Reserved."
- Khmer: "Copyright (C) 2016 and later: Unicode, Inc. and others. License
  & terms of use: http://www.unicode.org/copyright.html. Copyright (c)
  2011-2015 International Business Machines Corporation and others. All
  Rights Reserved."
- Burmese: "Copyright (C) 2016 and later: Unicode, Inc. and others.
  License & terms of use: http://www.unicode.org/copyright.html.
  Copyright (c) 2015 International Business Machines Corporation and
  others. All Rights Reserved."

ICU's licence, from ICU's `LICENSE`:

```text
UNICODE LICENSE V3

COPYRIGHT AND PERMISSION NOTICE

Copyright © 1991-2026 Unicode, Inc.

NOTICE TO USER: Carefully read the following legal agreement. BY
DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.

Permission is hereby granted, free of charge, to any person obtaining a
copy of data files and any associated documentation (the "Data Files") or
software and any associated documentation (the "Software") to deal in the
Data Files or Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, and/or sell
copies of the Data Files or Software, and to permit persons to whom the
Data Files or Software are furnished to do so, provided that either (a)
this copyright and permission notice appear with all copies of the Data
Files or Software, or (b) this copyright and permission notice appear in
associated Documentation.

THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
THIRD PARTY RIGHTS.

IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
FILES OR SOFTWARE.

Except as contained in this notice, the name of a copyright holder shall
not be used in advertising or otherwise to promote the sale, use or other
dealings in these Data Files or Software without prior written
authorization of the copyright holder.

SPDX-License-Identifier: Unicode-3.0
```

and, for what was written before ICU 58:

```text
ICU License - ICU 1.8.1 to ICU 57.1

COPYRIGHT AND PERMISSION NOTICE

Copyright (c) 1995-2016 International Business Machines Corporation and others
All rights reserved.

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, and/or sell copies of the Software, and to permit persons
to whom the Software is furnished to do so, provided that the above
copyright notice(s) and this permission notice appear in all copies of
the Software and that both the above copyright notice(s) and this
permission notice appear in supporting documentation.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT
OF THIRD PARTY RIGHTS. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR
HOLDERS INCLUDED IN THIS NOTICE BE LIABLE FOR ANY CLAIM, OR ANY
SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES, OR ANY DAMAGES WHATSOEVER
RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF
CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

Except as contained in this notice, the name of a copyright holder
shall not be used in advertising or otherwise to promote the sale, use
or other dealings in this Software without prior written authorization
of the copyright holder.

All trademarks and registered trademarks mentioned herein are the
property of their respective owners.
```

Source: https://github.com/unicode-org/icu/tree/release-79.1/icu4c/source/data/brkitr/dictionaries

Lao's list is ICU's copy of the **Lao Word List** of Brian Eugene Wilson
and Robert Martin Campbell, "with special thanks to Erik Mundall, Arlyta
Keosamone, and Bualong Nyoukmai", under its notice:

```text
Copyright (C) 2013 Brian Eugene Wilson, Robert Martin Campbell.
All rights reserved.

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

	Redistributions of source code must retain the above copyright notice, this
	list of conditions and the following disclaimer. Redistributions in binary
	form must reproduce the above copyright notice, this list of conditions and
	the following disclaimer in the documentation and/or other materials
	provided with the distribution.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR
ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

Burmese's list is ICU's copy of LeRoy Benjamin Sharon's Burmese word
list, "with special thanks to Robert Martin Campbell"
(github.com/kanyawtech/myanmar-karen-word-lists), under its notice:

```text
Copyright (c) 2013, LeRoy Benjamin Sharon
All rights reserved.

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

  Redistributions of source code must retain the above copyright notice, this
  list of conditions and the following disclaimer.

  Redistributions in binary form must reproduce the above copyright notice, this
  list of conditions and the following disclaimer in the documentation and/or
  other materials provided with the distribution.

  Neither the name Myanmar Karen Word Lists, nor the names of its
  contributors may be used to endorse or promote products derived from
  this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR
ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

`wordbreak/shn.txt`, `mnw.txt`, `ksw.txt` and `blk.txt` are the
syllables FineWeb-2's text of Shan, Mon, Sgaw Karen and Pa'O writes
twice or more (`make syllable-lists`), under FineWeb-2's ODC-By 1.0.
`wordbreak/rki.txt` and `kjp.txt` are those of Arakanese's Wikipedia and
Eastern Pwo Karen's Incubator wiki, under CC BY-SA 4.0, share-alike.

## Dialect flags

`predict/en.dialects.bin` (which varieties of English write a word, and
its spellings across them) is built from:

- **English Speller Database (ESDB)** by Kevin Atkinson,
  <https://github.com/en-wl/wordlist>: its spelling codes and variant
  levels. Its notice, which goes with the file:

  > Copyright 2000-2026 by Kevin Atkinson
  >
  > Permission to use, copy, modify, distribute, and sell any part of the
  > English Speller Database (ESDB, previously known as SCOWLv2), or word
  > lists created from it, is hereby granted without fee, provided that
  > the above copyright notice appears in all copies and that both the
  > above copyright notice and this notice appear in supporting
  > documentation. Kevin Atkinson makes no representations about the
  > suitability of this database for any purpose. It is provided "as is"
  > without express or implied warranty.

- **Harper's English dictionary** (`dictionary.dict` of the `harper-core`
  crate, <https://github.com/automattic/harper>), Apache License 2.0
  (<https://www.apache.org/licenses/LICENSE-2.0>): the words it marks as
  Indian English alone.

`predict/pt.dialects.bin` and `predict/es.dialects.bin` are built from
**Wiktionary**'s Portuguese and Spanish entries (<https://en.wiktionary.org/>),
by the Wiktionary contributors, as **kaikki.org** extracts them
(<https://kaikki.org/dictionary/Portuguese/>,
<https://kaikki.org/dictionary/Spanish/>; Tatu Ylonen, "Wiktextract:
Wiktionary as Machine-Readable Structured Data", LREC 2022). Wiktionary's
text is under the Creative Commons Attribution-ShareAlike 4.0 licence
(<https://creativecommons.org/licenses/by-sa/4.0/>), and so are these two
tables, which are adaptations of it: **share-alike**.

## Keyboard layouts

`layouts/<id>.json`: which keys a layout has and what each types. The
national layouts' letters are those **xkeyboard-config**'s keymaps
produce, read through libxkbcommon (`scripts/build-layout.py` and the
relabel scripts); the structure around them (rows, widths, symbol
views, the control row) was written here, under MIT. A layout made from
another language's keys (`scripts/build-derived-layouts.py`) carries that
layout's notices. xkeyboard-config's notices (its `COPYING`):

```text
Copyright 1996 by Joseph Moss
Copyright (C) 2002-2007 Free Software Foundation, Inc.
Copyright (C) Dmitry Golubev <lastguru@mail.ru>, 2003-2004
Copyright (C) 2004, Gregory Mokhin <mokhin@bog.msu.ru>
Copyright (C) 2006 Erdal Ronahî

Permission to use, copy, modify, distribute, and sell this software and its
documentation for any purpose is hereby granted without fee, provided that
the above copyright notice appear in all copies and that both that
copyright notice and this permission notice appear in supporting
documentation, and that the name of the copyright holder(s) not be used in
advertising or publicity pertaining to distribution of the software without
specific, written prior permission.  The copyright holder(s) makes no
representations about the suitability of this software for any purpose.  It
is provided "as is" without express or implied warranty.

THE COPYRIGHT HOLDER(S) DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE,
INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS, IN NO
EVENT SHALL THE COPYRIGHT HOLDER(S) BE LIABLE FOR ANY SPECIAL, INDIRECT OR
CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE,
DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER
TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR
PERFORMANCE OF THIS SOFTWARE.


Copyright (c) 1996  Digital Equipment Corporation

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be included
in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS
OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL DIGITAL EQUIPMENT CORPORATION BE LIABLE FOR ANY CLAIM,
DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR
THE USE OR OTHER DEALINGS IN THE SOFTWARE.

Except as contained in this notice, the name of the Digital Equipment
Corporation shall not be used in advertising or otherwise to promote
the sale, use or other dealings in this Software without prior written
authorization from Digital Equipment Corporation.


Copyright 1996, 1998  The Open Group

Permission to use, copy, modify, distribute, and sell this software and its
documentation for any purpose is hereby granted without fee, provided that
the above copyright notice appear in all copies and that both that
copyright notice and this permission notice appear in supporting
documentation.

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE OPEN GROUP BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

Except as contained in this notice, the name of The Open Group shall
not be used in advertising or otherwise to promote the sale, use or
other dealings in this Software without prior written authorization
from The Open Group.


Copyright 2004-2005 Sun Microsystems, Inc.  All rights reserved.

Permission is hereby granted, free of charge, to any person obtaining a
copy of this software and associated documentation files (the "Software"),
to deal in the Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, sublicense,
and/or sell copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice (including the next
paragraph) shall be included in all copies or substantial portions of the
Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
DEALINGS IN THE SOFTWARE.


Copyright (c) 1996 by Silicon Graphics Computer Systems, Inc.

Permission to use, copy, modify, and distribute this
software and its documentation for any purpose and without
fee is hereby granted, provided that the above copyright
notice appear in all copies and that both that copyright
notice and this permission notice appear in supporting
documentation, and that the name of Silicon Graphics not be
used in advertising or publicity pertaining to distribution
of the software without specific prior written permission.
Silicon Graphics makes no representation about the suitability
of this software for any purpose. It is provided "as is"
without any express or implied warranty.

SILICON GRAPHICS DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS
SOFTWARE, INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY
AND FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT SHALL SILICON
GRAPHICS BE LIABLE FOR ANY SPECIAL, INDIRECT OR CONSEQUENTIAL
DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE,
DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE
OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION  WITH
THE USE OR PERFORMANCE OF THIS SOFTWARE.


Copyright (c) 1996  X Consortium

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE X CONSORTIUM BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

Except as contained in this notice, the name of the X Consortium shall
not be used in advertising or otherwise to promote the sale, use or
other dealings in this Software without prior written authorization
from the X Consortium.


Copyright (C) 2004, 2006 Ævar Arnfjörð Bjarmason <avarab@gmail.com>

Permission to use, copy, modify, distribute, and sell this software and its
documentation for any purpose is hereby granted without fee, provided that
the above copyright notice appear in all copies and that both that
copyright notice and this permission notice appear in supporting
documentation.

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE OPEN GROUP BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

Except as contained in this notice, the name of a copyright holder shall
not be used in advertising or otherwise to promote the sale, use or
other dealings in this Software without prior written authorization of
the copyright holder.


Copyright (C) 1999, 2000, 2007, 2009 by Anton Zinoviev <anton@lml.bas.bg>

This software may be used, modified, copied, distributed, and sold,
both in source and binary form provided that the above copyright
notice and these terms are retained. The name of the author may not
be used to endorse or promote products derived from this software
without prior permission. THIS SOFTWARE IS PROVIDED "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES ARE DISCLAIMED. IN NO EVENT
SHALL THE AUTHOR BE LIABLE FOR ANY DAMAGES ARISING IN ANY WAY OUT
OF THE USE OF THIS SOFTWARE.


Copyright (C) 2002-2004 Soós Péter <sp@osb.hu>
Copyright (C) 2010 Andras Timar <timar@fsf.hu>

Permission is granted to anyone to use, distribute and modify
this file in any way, provided that the above copyright notice
is left intact and the author of the modification summarizes
the changes in this header.

This file is distributed without any expressed or implied warranty.
```

Source: https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config

Some layouts are **Keyman's** touch keyboards, their letter rows as
their rules type them (`scripts/build-keyman-layouts.py`, their files
pinned by sha256), each under the MIT licence it carries.

`layouts/ksw.json`, Sgaw Karen's, is sil_sgaw_karen 1.1.3 (SIL Global):

```text
The MIT License (MIT)

Copyright © 2020-2025 SIL Global

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

Source: https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_sgaw_karen

`layouts/ojb.json`, Northwestern Ojibwe's, is fv_ojibwa 10.1.1
(FirstVoices, SIL Global and the First Peoples' Cultural Foundation):

```text
The MIT License (MIT)

Copyright (c) 2015-2025 FirstVoices, SIL Global, 2015 First Peoples' Cultural Foundation

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

Source: https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/fv/fv_ojibwa

These are under the same text, each with its own copyright line:

| Layout | Keyman keyboard | Copyright | Source |
|---|---|---|---|
| `layouts/ccp.json`, Chakma's | easy_chakma 2.0.1 | Copyright (c) 2015-2025 Bivuti Chakma | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/e/easy_chakma |
| `layouts/rhg.json`, Rohingya's | hanifi_rohingya 1.0 | Copyright © 2024 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/h/hanifi_rohingya |
| `layouts/blt.json`, Tai Dam's | sil_tai_dam 2.3 | Copyright (c) 2007-2024 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_tai_dam |
| `layouts/kyu.json`, Western Kayah's | sil_kayah_kali 1.3.1 | Copyright (c) 2007-2025 SIL Global | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_kayah_kali |
| `layouts/lis.json`, Lisu's | sil_lisu_standard 1.1.1 | Copyright (c) 2018-2024 SIL Global | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_lisu_standard |
| `layouts/lep.json`, Lepcha's | sil_lepcha 1.1.1 | Copyright (c) 2010-2025 SIL Global | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_lepcha |
| `layouts/kjg.json`, Khmu's | sil_kmhmu 1.8 | Copyright (c) 2008-2021 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_kmhmu |
| `layouts/saz.json`, Saurashtra's | saurashtra_inscript 1.0 | Copyright © 2024 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/s/saurashtra_inscript |
| `layouts/bax.json`, Bamum's | bamum 1.0 | Copyright © 2024 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/b/bamum |
| `layouts/cjm.json`, Eastern Cham's | sil_cham_phonetic 1.3 | Copyright © 2024-2025 SIL Global | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_cham_phonetic |
| `layouts/tdd.json`, Tai Nuea's | tainua 1.0.5 | Copyright (c) 2016-2023 Sai Ai Wong | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/t/tainua |
| `layouts/khb.json`, Tai Lue's | ntl_onekey 1.4 | Copyright (c) 2015-2019 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/n/ntl_onekey |
| `layouts/osa.json`, Osage's | osage_nation 1.2.4 | Copyright (c) 2018-2023 Osage Nation | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/o/osage_nation |

`layouts/cja.json`, Western Cham's, is Eastern Cham's keys, renamed.

```text
The MIT License (MIT)

Copyright (c) 2015-2025 Bivuti Chakma
Copyright © 2024 SIL International
Copyright (c) 2007-2024 SIL International
Copyright (c) 2007-2025 SIL Global
Copyright (c) 2018-2024 SIL Global
Copyright (c) 2010-2025 SIL Global
Copyright (c) 2008-2021 SIL International
Copyright © 2024 SIL International
Copyright © 2024 SIL International
Copyright © 2024-2025 SIL Global
Copyright (c) 2016-2023 Sai Ai Wong
Copyright (c) 2015-2019 SIL International
Copyright (c) 2018-2023 Osage Nation

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

These are under the same text too, each with its own copyright line.
Northern Thai's is among Keyman's experimental keyboards, which its
maintainers have not reviewed.

| Layout | Keyman keyboard | Copyright | Source |
|---|---|---|---|
| `layouts/hac.json`, Gorani's | horami 2.0.2 | Copyright © 2024-2026 SIL Global | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/h/horami |
| `layouts/psi.json`, Southeastern Pashayi's | pashai 1.1.1 | Copyright © 2024-2026 SIL Global | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/p/pashai |
| `layouts/hnd.json`, Southern Hindko's | rac_hindko 1.0.1 | Copyright (c) 2018-2026 Rehmat Aziz Chitrali | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/rac/rac_hindko |
| `layouts/cld.json`, Chaldean Neo-Aramaic's | east_syriac_qwerty 2.0 | Copyright © 2025 Esho Marcus | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/e/east_syriac_qwerty |
| `layouts/nod.json`, Northern Thai's | tai_lanna_thai 1.1 | Copyright © 2025-2026 Jayasiri Jayasāro Bhikkhu | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/experimental/t/tai_lanna_thai |
| `layouts/syl-sylo.json`, Sylheti's in Syloti Nagri | sylheti_nagri 1.1.1 | Copyright © 2019-2023 Sylheti Translation And Research | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/s/sylheti_nagri |
| `layouts/und-fonipa.json`, the International Phonetic Alphabet's | sil_ipa 2.0.2 | Copyright (c) 2002-2025 SIL Global | https://github.com/keymanapp/keyboards/tree/c9a2da84df94cc0acb5b0a684615e5e91ca95a0a/release/sil/sil_ipa |

`layouts/psh.json`, Southwestern Pashayi's, is Southeastern Pashayi's
keys, renamed.

```text
The MIT License (MIT)

Copyright © 2024-2026 SIL Global
Copyright © 2024-2026 SIL Global
Copyright (c) 2018-2026 Rehmat Aziz Chitrali
Copyright © 2025 Esho Marcus
Copyright © 2025-2026 Jayasiri Jayasāro Bhikkhu
Copyright © 2019-2023 Sylheti Translation And Research
Copyright (c) 2002-2025 SIL Global

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

Vai's and Nuosu's layouts and transliteration tables are made from the
Keyman keyboards that type the two scripts' syllables as Latin letters
(`scripts/build-keyman-composers.py`, their files pinned by sha256): each
table is what each syllable is typed as, found by running the keyboard's
rules; each layout the Latin letters they read and, Nuosu's, the
punctuation its rules type. Each is under the MIT licence its keyboard
carries, with its own copyright line:

| Files | Keyman keyboard | Copyright | Source |
|---|---|---|---|
| `layouts/vai.json` and `translit/vai.txt`, Vai's | athinkra_vai 1.3 | Copyright © 2008-2024 Athinkra, LLC | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/athinkra/athinkra_vai |
| `layouts/ii.json` and `translit/ii.txt`, Nuosu's | sil_yi 1.3.1 | Copyright (C) 2000-2022 SIL International | https://github.com/keymanapp/keyboards/tree/7225701d383cf8317f595bfd73481fcd87524f44/release/sil/sil_yi |

```text
The MIT License (MIT)

Copyright © 2008-2024 Athinkra, LLC
Copyright (C) 2000-2022 SIL International

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

`layouts/sgw.json`, Sebat Bet Gurage's, is Amharic's keys, its letters
and its name from SIL's Locale Data Repository (`sldr/s/sgw.xml`,
https://github.com/silnrsi/sldr/tree/6ce8c0702dc61f395ada7a0dd098d420e59ec07d),
whose notice (its `LICENSE`) is:

```text
The MIT License (MIT)

Copyright (c) 2014-2023 SIL International

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Emoji

`emoji/catalogue.json` (every fully-qualified emoji with its CLDR short
name, keywords, category and skin-tone variants) and `layouts/emoji.json`
(the picker's grid) are built by `scripts/build-emoji.py` and
`scripts/gen-emoji-layout.py` from the **Unicode emoji data**
(`emoji-test.txt`, Emoji 16.0) and the **CLDR** English annotations
(`annotations/en.xml`, `annotationsDerived/en.xml`), both under the
Unicode License v3:

```text
UNICODE LICENSE V3

COPYRIGHT AND PERMISSION NOTICE

Copyright © 1991-2023 Unicode, Inc.

NOTICE TO USER: Carefully read the following legal agreement. BY
DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.

Permission is hereby granted, free of charge, to any person obtaining a
copy of data files and any associated documentation (the "Data Files") or
software and any associated documentation (the "Software") to deal in the
Data Files or Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, and/or sell
copies of the Data Files or Software, and to permit persons to whom the
Data Files or Software are furnished to do so, provided that either (a)
this copyright and permission notice appear with all copies of the Data
Files or Software, or (b) this copyright and permission notice appear in
associated Documentation.

THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
THIRD PARTY RIGHTS.

IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
FILES OR SOFTWARE.

Except as contained in this notice, the name of a copyright holder shall
not be used in advertising or otherwise to promote the sale, use or other
dealings in these Data Files or Software without prior written
authorization of the copyright holder.
```

Sources: https://unicode.org/Public/emoji/16.0/emoji-test.txt,
https://github.com/unicode-org/cldr

## Keyboards from CLDR's exemplar characters

The layouts `scripts/build-exemplar-layouts.py` makes take their letters
from **CLDR**'s exemplar characters, release 49 (`common/main/<lang>.xml`
and `exemplars/main/<lang>.xml`), under the Unicode License v3 above.

Source: https://github.com/unicode-org/cldr/tree/96e54b273d2da4ec6fbad350ba19ff23fa24a588

## Offensive-word lists

`offensive/<lang>.txt`, used only to keep words off the suggestion strip
(`--filter-offensive`); they never restrict what can be typed.

- **LDNOOBW** ("List of Dirty, Naughty, Obscene and Otherwise Bad
  Words"), © 2012–2020 Shutterstock, Inc. — Creative Commons
  Attribution 4.0 International
  (https://creativecommons.org/licenses/by/4.0/): the lists for those
  languages. Source:
  https://github.com/LDNOOBW/List-of-Dirty-Naughty-Obscene-and-Otherwise-Bad-Words
- **AOSP LatinIME wordlist** (its English `flags=offensive` entries,
  merged into `offensive/en.txt`) — Apache License 2.0
  (https://www.apache.org/licenses/LICENSE-2.0), © 2008 The Android Open
  Source Project. Source:
  https://android.googlesource.com/platform/packages/inputmethods/LatinIME/

## Pinyin tables

Written here, MIT licensed.

- **Mandarin syllable inventory** (`pinyin/syllables.txt`): the toneless
  Pinyin syllables of CC-CEDICT's readings that split into a standard
  initial and final. It is the language's phonological inventory and
  holds no headword, gloss or Hanzi from CC-CEDICT.
- **Double-Pinyin scheme tables** (`pinyin/double-pinyin.json`): the
  published key mappings of 小鹤双拼, 微软双拼, 自然码, 智能ABC, 紫光拼音 and
  拼音加加, checked by an encode/decode round trip over the syllable
  inventory (`crates/osk-data/tests/pinyin.rs`). No libpinyin code,
  structure or generated file is copied.
