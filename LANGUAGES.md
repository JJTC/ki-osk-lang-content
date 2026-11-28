# Languages and layouts

Every layout in the packs, with its pack, language, keymap, text
direction, prediction, swipe and composer. A layout is
`layouts/<id>.json` in its language's pack (`packs.toml`, `[layouts]`).
A device has the layouts, models and composers of the packs it installs.

**Prediction**: `Full` = lexicon and n-gram model · `IME` = the
composer's candidates · `—` = none.
**Swipe**: `✓` on · `—` off (no model, a non-Latin script, a composer).

| Layout (id) | Pack | Language | Keymap (xkb) | Dir | Prediction | Swipe¹ | IME / composer |
|---|---|---|---|---|---|---|---|
| `us` | `en` | English (US) | us | LTR | **Full** (en)⁷ | ✓ | — |
| `us-intl` | `en` | English (US, intl) | us · intl | LTR | **Full** (en)⁷ | ✓ | — |
| `gb` | `en` | English (UK) | gb | LTR | **Full** (en)⁷ | ✓ | — |
| `de` | `de` | German | de | LTR | **Full** (de)⁷ | ✓ | — |
| `es` | `es` | Spanish | es | LTR | **Full** (es)⁷ | ✓ | — |
| `fr-azerty` | `fr` | French | fr | LTR | **Full** (fr)⁷ | ✓ | — |
| `it` | `it` | Italian | it | LTR | **Full** (it)⁷ | ✓ | — |
| `nl` | `nl` | Dutch | nl | LTR | **Full** (nl)⁷ | ✓ | — |
| `pl` | `pl` | Polish | pl | LTR | **Full** (pl)⁷ | ✓ | — |
| `pt-br` | `pt` | Portuguese (BR) | br | LTR | **Full** (pt)⁷ | ✓ | — |
| `se` | `sv` | Swedish | se | LTR | **Full** (sv)⁷ | ✓ | — |
| `no` | `no` | Norwegian | no | LTR | **Full** (no)⁷ | ✓ | — |
| `dk` | `da` | Danish | dk | LTR | **Full** (da)⁷ | ✓ | — |
| `fi` | `fi` | Finnish | fi | LTR | **Full** (fi)⁷ | ✓ | — |
| `cz` | `cs` | Czech | cz | LTR | **Full** (cs)⁷ | ✓ | — |
| `tr` | `tr` | Turkish | tr | LTR | **Full** (tr)⁷ | ✓ | — |
| `vi` | `vi` | Vietnamese | vn | LTR | **Full** (vi)⁷ | ✓ | — |
| `el` | `el` | Greek | gr | LTR | **Full** (el)⁷ | — | — |
| `ru` | `ru` | Russian | ru | LTR | **Full** (ru)⁷ | — | — |
| `uk` | `uk` | Ukrainian | ua | LTR | **Full** (uk)⁷ | — | — |
| `th` | `th` | Thai | th | LTR | **Full** (th)² ⁷ | — | — |
| `ar` | `ar` | Arabic | ara | **RTL** | **Full** (ar)⁷ | — | — |
| `he` | `he` | Hebrew | il | **RTL** | **Full** (he)⁷ | — | — |
| `yi` | `yi` | Yiddish ייִדיש | il + long-press אַ אָ בֿ וּ װ ױ יִ ײ ײַ כּ פּ פֿ שׂ תּ | **RTL** | **Full** (yi)⁶ | — | — |
| `fa` | `fa` | Persian (Farsi) | ir | **RTL** | **Full** (fa)⁶ | — | — |
| `pt` | `pt` | Portuguese (PT) | pt | LTR | **Full** (pt)⁷ | ✓ | — |
| `ro` | `ro` | Romanian | ro · std | LTR | **Full** (ro)⁷ | ✓ | — |
| `hu` | `hu` | Hungarian | hu | LTR | **Full** (hu)⁷ | ✓ | — |
| `sk` | `sk` | Slovak | sk | LTR | **Full** (sk)⁷ | ✓ | — |
| `sl` | `sl` | Slovenian | si | LTR | **Full** (sl)⁷ | ✓ | — |
| `hr` | `hr` | Croatian | hr | LTR | **Full** (hr)⁷ | ✓ | — |
| `bs` | `bs` | Bosnian | ba | LTR | **Full** (bs)⁷ | ✓ | — |
| `sr-latn` | `sr-Latn` | Serbian (Latin) | rs · latin | LTR | **Full** (sr-Latn)⁷ | ✓ | — |
| `et` | `et` | Estonian | ee | LTR | **Full** (et)⁷ | ✓ | — |
| `ga` | `ga` | Irish | ie | LTR | **Full** (ga)⁷ | ✓ | — |
| `mt` | `mt` | Maltese | mt | LTR | **Full** (mt)⁷ | ✓ | — |
| `is` | `is` | Icelandic | is | LTR | **Full** (is)⁷ | ✓ | — |
| `fo` | `fo` | Faroese | fo | LTR | **Full** (fo)⁷ | ✓ | — |
| `sq` | `sq` | Albanian | al | LTR | **Full** (sq)⁷ | ✓ | — |
| `ca` | `ca` | Catalan | es · cat | LTR | **Full** (ca)⁷ | ✓ | — |
| `eo` | `eo` | Esperanto | epo | LTR | **Full** (eo)⁷ | ✓ | — |
| `bg` | `bg` | Bulgarian | bg | LTR | **Full** (bg)⁷ | — | — |
| `sr` | `sr` | Serbian | rs | LTR | **Full** (sr)⁷ | — | — |
| `mk` | `mk` | Macedonian | mk | LTR | **Full** (mk)⁷ | — | — |
| `be` | `be` | Belarusian | by | LTR | **Full** (be)⁷ | — | — |
| `id` | `id` | Indonesian | id | LTR | **Full** (id)⁷ | ✓ | — |
| `fil` | `fil` | Filipino | ph | LTR | **Full** (fil)⁷ | ✓ | — |
| `az` | `az` | Azerbaijani | az | LTR | **Full** (az)⁷ | ✓ | — |
| `ku` | `ku` | Kurdish (Kurmanji) | iq · ku | LTR | **Full** (ku)⁷ | ✓ | — |
| `ckb` | `ckb` | Central Kurdish (Sorani) کوردیی ناوەندی | iq · ku_ara + long-press ێ ڵ ڕ | **RTL** | **Full** (ckb)⁷ | — | — |
| `ur` | `ur` | Urdu | pk | **RTL** | **Full** (ur)³ | — | — |
| `brh` | `brh` | Brahui براہوئی | pk + long-press ۺ | **RTL** | **Full** (brh)⁷ | — | — |
| `khw` | `khw` | Khowar کھوار | pk + long-press ځ ݮ څ ݯ ݰ ݱ | **RTL** | **Full** (khw)⁶ | — | — |
| `pnb` | `pnb` | Western Punjabi پنجابی | pk + long-press ݨ | **RTL** | **Full** (pnb)⁶ | — | — |
| `skr` | `skr` | Saraiki سرائیکی | pk + long-press ٻ ڄ ݙ ڳ ݨ | **RTL** | **Full** (skr)⁶ | — | — |
| `ks` | `ks` | Kashmiri کٲشُر | pk + long-press ٲ ۄ ۆ ؠ ۍ and the vowel marks ٕ ٟ ٖ ٗ ٚ ٛ | **RTL** | **Full** (ks)⁶ | — | — |
| `ps` | `ps` | Pashto | af · ps + long-press ۀ | **RTL** | **Full** (ps)⁶ | — | — |
| `sd` | `sd` | Sindhi | pk · snd | **RTL** | **Full** (sd)³ | — | — |
| `sd-deva` | `sd-Deva` | Sindhi सिंधी (Devanagari) | in + long-press ॻ ॼ ॾ ॿ | LTR | **Full** (sd-Deva)⁷ | — | — |
| `ug` | `ug` | Uyghur | cn · ug | **RTL** | **Full** (ug)⁷ | — | — |
| `kk` | `kk` | Kazakh | kz | LTR | **Full** (kk)⁷ | — | — |
| `ky` | `ky` | Kyrgyz | kg | LTR | **Full** (ky)⁷ | — | — |
| `mn` | `mn` | Mongolian | mn | LTR | **Full** (mn)⁶ | — | — |
| `tg` | `tg` | Tajik | tj | LTR | **Full** (tg)⁷ | — | — |
| `lt` | `lt` | Lithuanian | lt | LTR | **Full** (lt)⁷ | ✓ | — |
| `lv` | `lv` | Latvian | lv | LTR | **Full** (lv)⁷ | ✓ | — |
| `ka` | `ka` | Georgian | ge | LTR | **Full** (ka)⁷ | — | — |
| `hy` | `hy` | Armenian | am | LTR | **Full** (hy)⁶ | — | — |
| `hi` | `hi` | Hindi | in | LTR | **Full** (hi)³ | — | — |
| `brx` | `brx` | Bodo बड़ो | in | LTR | **Full** (brx)⁷ | — | — |
| `doi` | `doi` | Dogri डोगरी | in | LTR | **Full** (doi)⁷ | — | — |
| `hne` | `hne` | Chhattisgarhi छत्तीसगढ़ी | in | LTR | **Full** (hne)⁷ | — | — |
| `mag` | `mag` | Magahi मगही | in | LTR | **Full** (mag)⁶ ⁷ | — | — |
| `gbm` | `gbm` | Garhwali गढ़वाली | in (+ ळ long-press) | LTR | **Full** (gbm)⁸ | — | — |
| `raj` | `raj` | Rajasthani (Marwari) राजस्थानी | in (+ ळ long-press) | LTR | **Full** (raj)⁸ | — | — |
| `hi-latn` | `hi-Latn` | Hinglish (Hindi in Latin letters) | us | LTR | **Full** (hi-Latn)⁵ | ✓ | — |
| `trp` | `trp` | Kokborok | us | LTR | **Full** (trp)⁷ | ✓ | — |
| `lus` | `lus` | Mizo | us + long-press â ê î ô û ṭ | LTR | **Full** (lus)⁷ | ✓ | — |
| `kha` | `kha` | Khasi | us + long-press ï ñ | LTR | **Full** (kha)⁷ | ✓ | — |
| `pcm` | `pcm` | Nigerian Pidgin (Naijá) | us | LTR | **Full** (pcm)⁷ | ✓ | — |
| `mww` | `mww` | Hmong Daw (White Hmong) Hmoob Dawb | us | LTR | **Full** (mww)⁷ | ✓ | — |
| `cnh` | `cnh` | Hakha Chin Laiholh | us + long-press ṭ | LTR | **Full** (cnh)⁷ | ✓ | — |
| `kac` | `kac` | Jingpho (Kachin) Jinghpaw | us | LTR | **Full** (kac)⁷ | ✓ | — |
| `hil` | `hil` | Hiligaynon | us + long-press ñ | LTR | **Full** (hil)⁷ | ✓ | — |
| `ilo` | `ilo` | Iloko (Ilocano) Ilokano | us + long-press ñ | LTR | **Full** (ilo)⁷ | ✓ | — |
| `bcl` | `bcl` | Central Bikol Bikol Sentral | us + long-press ñ | LTR | **Full** (bcl)⁷ | ✓ | — |
| `pag` | `pag` | Pangasinan | us + long-press ñ | LTR | **Full** (pag)⁷ | ✓ | — |
| `pam` | `pam` | Kapampangan | us + long-press ñ | LTR | **Full** (pam)⁷ | ✓ | — |
| `krj` | `krj` | Kinaray-a | us + long-press ñ | LTR | **Full** (krj)⁷ | ✓ | — |
| `iba` | `iba` | Iban Jaku Iban | us | LTR | **Full** (iba)⁷ | ✓ | — |
| `bbc` | `bbc` | Batak Toba Hata Batak Toba | us | LTR | **Full** (bbc)⁷ | ✓ | — |
| `btx` | `btx` | Karo (Batak Karo) Cakap Karo | us | LTR | **Full** (btx)⁷ | ✓ | — |
| `bts` | `bts` | Batak Simalungun Sahap Simalungun | us | LTR | **Full** (bts)⁷ | ✓ | — |
| `ace` | `ace` | Acehnese Bahsa Acèh | us + long-press é ë è ô ö | LTR | **Full** (ace)⁷ | ✓ | — |
| `ban` | `ban` | Balinese Basa Bali | us + long-press é | LTR | **Full** (ban)⁷ | ✓ | — |
| `bjn` | `bjn` | Banjar Bahasa Banjar | us | LTR | **Full** (bjn)⁷ | ✓ | — |
| `dtp` | `dtp` | Kadazandusun | us | LTR | **Full** (dtp)⁷ | ✓ | — |
| `tet` | `tet` | Tetum Tetun | us + long-press ñ | LTR | **Full** (tet)⁷ | ✓ | — |
| `ium` | `ium` | Iu Mien Iu Mienh | us | LTR | **Full** (ium)⁷ | ✓ | — |
| `nn` | `nn` | Norwegian Nynorsk Norsk nynorsk | no | LTR | **Full** (nn)⁷ | ✓ | — |
| `ast` | `ast` | Asturian Asturianu | es | LTR | **Full** (ast)⁷ | ✓ | — |
| `an` | `an` | Aragonese Aragonés | es | LTR | **Full** (an)⁷ | ✓ | — |
| `lad` | `lad` | Ladino (Judaeo-Spanish) Ladino | es | LTR | **Full** (lad)⁷ | ✓ | — |
| `gsw` | `gsw` | Alemannic (Swiss German, Alsatian) Alemannisch | de + long-press è é à ì ò ù | LTR | **Full** (gsw)⁷ | ✓ | — |
| `bar` | `bar` | Bavarian Boarisch | de + long-press å | LTR | **Full** (bar)⁷ | ✓ | — |
| `nds` | `nds` | Low German Plattdüütsch | de | LTR | **Full** (nds)⁷ | ✓ | — |
| `pfl` | `pfl` | Palatine German Pälzisch | de | LTR | **Full** (pfl)⁷ | ✓ | — |
| `ksh` | `ksh` | Kölsch | de | LTR | **Full** (ksh)⁷ | ✓ | — |
| `li` | `li` | Limburgish Limburgs | nl + long-press è ë é ê ö ó ô ò | LTR | **Full** (li)⁷ | ✓ | — |
| `hsb` | `hsb` | Upper Sorbian Hornjoserbsce | de + long-press ć č ě ł ń ó ř š ž ź | LTR | **Full** (hsb)⁷ | ✓ | — |
| `dsb` | `dsb` | Lower Sorbian Dolnoserbski | de + long-press ć č ě ł ń ó ŕ ś š ž ź | LTR | **Full** (dsb)⁷ | ✓ | — |
| `nap` | `nap` | Neapolitan Napulitano | it | LTR | **Full** (nap)⁷ | ✓ | — |
| `scn` | `scn` | Sicilian Sicilianu | it + long-press à â è ê ì î ò ô ù û | LTR | **Full** (scn)⁷ | ✓ | — |
| `sc` | `sc` | Sardinian Sardu | it | LTR | **Full** (sc)⁷ | ✓ | — |
| `fur` | `fur` | Friulian Furlan | it + long-press â à ê è î ì ô ò û ù ç | LTR | **Full** (fur)⁷ | ✓ | — |
| `pms` | `pms` | Piedmontese Piemontèis | it + long-press ë é è ė ò ö ù ü | LTR | **Full** (pms)⁷ | ✓ | — |
| `lij` | `lij` | Ligurian Ligure | it + long-press â à æ é è ê ç ò ô ö ù û ü | LTR | **Full** (lij)⁷ | ✓ | — |
| `wa` | `wa` | Walloon Walon | fr-azerty + long-press å â à | LTR | **Full** (wa)⁷ | ✓ | — |
| `ltg` | `ltg` | Latgalian Latgalīšu | lv + long-press ō | LTR | **Full** (ltg)⁷ | ✓ | — |
| `vro` | `vro` | Võro | et + long-press š ž | LTR | **Full** (vro)⁷ | ✓ | — |
| `csb` | `csb` | Kashubian Kaszëbsczi | pl + long-press ë é ę ò ô ó ã ą ù | LTR | **Full** (csb)⁷ | ✓ | — |
| `szl` | `szl` | Silesian Ślōnski | pl + long-press ō ŏ ô ó ů ã | LTR | **Full** (szl)⁷ | ✓ | — |
| `crh` | `crh` | Crimean Tatar Qırımtatarca | tr + long-press ñ â | LTR | **Full** (crh)⁷ | ✓ | — |
| `sco` | `sco` | Scots | gb | LTR | **Full** (sco)⁷ | ✓ | — |
| `rue` | `rue` | Rusyn Русиньскый | uk + long-press ы ъ ё | LTR | **Full** (rue)⁷ | — | — |
| `cv` | `cv` | Chuvash Чӑвашла | ru + long-press ӑ ӗ ҫ ӳ | LTR | **Full** (cv)⁷ | — | — |
| `sah` | `sah` | Sakha (Yakut) Саха тыла | ru + long-press ҕ ҥ ө һ ү | LTR | **Full** (sah)⁷ | — | — |
| `kpv` | `kpv` | Komi-Zyrian Коми кыв | ru + long-press і ӧ | LTR | **Full** (kpv)⁷ | — | — |
| `koi` | `koi` | Komi-Permyak Перым коми кыв | ru + long-press і ӧ | LTR | **Full** (koi)⁷ | — | — |
| `mhr` | `mhr` | Meadow Mari Олык марий | ru + long-press ӓ ҥ ӧ ӱ | LTR | **Full** (mhr)⁷ | — | — |
| `mrj` | `mrj` | Hill Mari Кырык мары | ru + long-press ӓ ӧ ӱ ӹ | LTR | **Full** (mrj)⁷ | — | — |
| `tyv` | `tyv` | Tuvan Тыва дыл | ru + long-press ң ө ү | LTR | **Full** (tyv)⁷ | — | — |
| `bxr` | `bxr` | Buryat Буряад хэлэн | ru + long-press ө ү һ | LTR | **Full** (bxr)⁷ | — | — |
| `xal` | `xal` | Kalmyk Хальмг келн | ru + long-press ә җ ң ө ү һ | LTR | **Full** (xal)⁷ | — | — |
| `myv` | `myv` | Erzya Эрзянь кель | ru | LTR | **Full** (myv)⁷ | — | — |
| `mdf` | `mdf` | Moksha Мокшень кяль | ru | LTR | **Full** (mdf)⁷ | — | — |
| `krl` | `krl` | Karelian Karjala | fi + long-press č š ž | LTR | **Full** (krl)⁷ | ✓ | — |
| `olo` | `olo` | Livvi-Karelian Livvi | fi + long-press č š ž | LTR | **Full** (olo)⁷ | ✓ | — |
| `vep` | `vep` | Veps Vepsän kel’ | et + long-press č š ž | LTR | **Full** (vep)⁷ | ✓ | — |
| `sme` | `sme` | Northern Sami Davvisámegiella | no · smi | LTR | **Full** (sme)⁷ | ✓ | — |
| `azb` | `azb` | South Azerbaijani تۆرکجه | fa + long-press ۆ ۇ ې | **RTL** | **Full** (azb)⁷ | — | — |
| `mzn` | `mzn` | Mazandarani مازرونی | fa | **RTL** | **Full** (mzn)⁷ | — | — |
| `kiu` | `kiu` | Kirmanjki (Northern Zazaki) Kirmanckî | tr + long-press ê î û | LTR | **Full** (kiu)⁷ | ✓ | — |
| `diq` | `diq` | Zazaki (Southern Zaza) Zazakî | tr + long-press ê î û | LTR | **Full** (diq)⁷ | ✓ | — |
| `tly` | `tly` | Talysh Tolışə zıvon | az | LTR | **Full** (tly)⁷ | ✓ | — |
| `kaa` | `kaa` | Karakalpak Qaraqalpaqsha | us + long-press á ǵ ı ń ó ú | LTR | **Full** (kaa)⁷ | ✓ | — |
| `ce` | `ce` | Chechen Нохчийн | ru + key Ӏ | LTR | **Full** (ce)⁷ | — | — |
| `inh` | `inh` | Ingush ГӀалгӀай | ru + key Ӏ | LTR | **Full** (inh)⁷ | — | — |
| `av` | `av` | Avar Авар мацӀ | ru + key Ӏ | LTR | **Full** (av)⁷ | — | — |
| `kbd` | `kbd` | Kabardian Къэбэрдейбзэ | ru + key Ӏ | LTR | **Full** (kbd)⁷ | — | — |
| `ady` | `ady` | Adyghe Адыгабзэ | ru + key Ӏ | LTR | **Full** (ady)⁷ | — | — |
| `lez` | `lez` | Lezgian Лезги чӀал | ru + key Ӏ | LTR | **Full** (lez)⁷ | — | — |
| `lbe` | `lbe` | Lak Лакку маз | ru + key Ӏ | LTR | **Full** (lbe)⁷ | — | — |
| `tab` | `tab` | Tabasaran Табасаран чӀал | ru + key Ӏ | LTR | **Full** (tab)⁷ | — | — |
| `dar` | `dar` | Dargwa Дарган мез | ru + key Ӏ | LTR | **Full** (dar)⁷ | — | — |
| `kum` | `kum` | Kumyk Къумукъ тил | ru | LTR | **Full** (kum)⁷ | — | — |
| `krc` | `krc` | Karachay-Balkar Къарачай-малкъар тил | ru | LTR | **Full** (krc)⁷ | — | — |
| `ab` | `ab` | Abkhaz Аԥсшәа | ru + long-press ә қ ҟ ԥ ҭ ҳ ҵ ҿ ҽ ҷ ҩ ӡ џ ҕ ӷ | LTR | **Full** (ab)⁷ | — | — |
| `xmf` | `xmf` | Mingrelian მარგალური | ka + long-press ჷ ჲ ჸ | LTR | **Full** (xmf)⁷ | — | — |
| `crs` | `crs` | Seychellois Creole Kreol Seselwa | us | LTR | **Full** (crs)⁷ | ✓ | — |
| `nd` | `nd` | Northern Ndebele Sindebele | us | LTR | **Full** (nd)⁷ | ✓ | — |
| `ng` | `ng` | Ndonga Oshindonga | us | LTR | **Full** (ng)⁷ | ✓ | — |
| `efi` | `efi` | Efik Efịk | us + long-press ọ ẹ ụ ị | LTR | **Full** (efi)⁷ | ✓ | — |
| `sg` | `sg` | Sango Sängö | us + long-press ë ê é â ä ô ö û ï î | LTR | **Full** (sg)⁷ | ✓ | — |
| `kj` | `kj` | Kwanyama Oshikwanyama | us | LTR | **Full** (kj)⁷ | ✓ | — |
| `lua` | `lua` | Luba-Kasai Tshiluba | us | LTR | **Full** (lua)⁷ | ✓ | — |
| `lu` | `lu` | Luba-Katanga Kiluba | us + long-press ā ū ō ē ñ | LTR | **Full** (lu)⁷ | ✓ | — |
| `kea` | `kea` | Cape Verdean Creole Kabuverdianu | us + long-press á ã â à é ê ó ô ç | LTR | **Full** (kea)⁷ | ✓ | — |
| `mos` | `mos` | Mossi Mòoré | us + long-press ã ẽ ɛ ɩ ĩ ʋ ũ õ | LTR | **Full** (mos)⁷ | ✓ | — |
| `rcf` | `rcf` | Réunion Creole Kréol rényoné | us + long-press é è | LTR | **Full** (rcf)⁷ | ✓ | — |
| `kg` | `kg` | Kongo Kikongo | us | LTR | **Full** (kg)⁷ | ✓ | — |
| `wal` | `wal` | Wolaytta Wolayttatto | us | LTR | **Full** (wal)⁷ | ✓ | — |
| `luo` | `luo` | Luo Dholuo | us | LTR | **Full** (luo)⁷ | ✓ | — |
| `tiv` | `tiv` | Tiv | us + long-press ô é | LTR | **Full** (tiv)⁷ | ✓ | — |
| `iso` | `iso` | Isoko | us + long-press ọ ẹ | LTR | **Full** (iso)⁷ | ✓ | — |
| `bem` | `bem` | Bemba Ichibemba | us | LTR | **Full** (bem)⁷ | ✓ | — |
| `fon` | `fon` | Fon Fɔngbè | us + long-press ɔ ó ò ɛ é è ě ɖ í ǐ ú ǔ á ǎ | LTR | **Full** (fon)⁷ | ✓ | — |
| `ach` | `ach` | Acholi Acoli | us + long-press ŋ | LTR | **Full** (ach)⁷ | ✓ | — |
| `bci` | `bci` | Baoulé Wawle | us + long-press ɛ ɔ ɲ | LTR | **Full** (bci)⁷ | ✓ | — |
| `dyu` | `dyu` | Jula Julakan | us + long-press ɛ ɔ ɲ ŋ | LTR | **Full** (dyu)⁷ | ✓ | — |
| `ki` | `ki` | Kikuyu Gĩkũyũ | us + long-press ĩ ũ | LTR | **Full** (ki)⁷ | ✓ | — |
| `kmb` | `kmb` | Kimbundu | us | LTR | **Full** (kmb)⁷ | ✓ | — |
| `umb` | `umb` | Umbundu | us + long-press ã ẽ ĩ ũ õ ñ | LTR | **Full** (umb)⁷ | ✓ | — |
| `la` | `la` | Latin Latina | us | LTR | **Full** (la)⁷ | ✓ | — |
| `pap` | `pap` | Papiamento Papiamentu | us + long-press ñ | LTR | **Full** (pap)⁷ | ✓ | — |
| `yua` | `yua` | Yucatec Maya Maaya tʼaan | us + key ʼ | LTR | **Full** (yua)⁷ | ✓ | — |
| `quc` | `quc` | Kʼicheʼ | us + key ʼ + long-press ä | LTR | **Full** (quc)⁷ | ✓ | — |
| `kek` | `kek` | Qʼeqchiʼ | us + key ʼ | LTR | **Full** (kek)⁷ | ✓ | — |
| `quz` | `quz` | Cusco Quechua Qusqu runasimi | us + key ʼ + long-press ñ | LTR | **Full** (quz)⁷ | ✓ | — |
| `qug` | `qug` | Kichwa (Chimborazo) Kichwa | us + long-press ñ | LTR | **Full** (qug)⁷ | ✓ | — |
| `srn` | `srn` | Sranan Tongo Sranantongo | us | LTR | **Full** (srn)⁷ | ✓ | — |
| `gcf` | `gcf` | Guadeloupean Creole Kréyòl gwadloupéyen | us + long-press é è ò | LTR | **Full** (gcf)⁷ | ✓ | — |
| `bi` | `bi` | Bislama | us | LTR | **Full** (bi)⁷ | ✓ | — |
| `ia` | `ia` | Interlingua | us | LTR | **Full** (ia)⁷ | ✓ | — |
| `tpi` | `tpi` | Tok Pisin | us | LTR | **Full** (tpi)⁷ | ✓ | — |
| `gil` | `gil` | Kiribati Taetae ni Kiribati | us | LTR | **Full** (gil)⁷ | ✓ | — |
| `tvl` | `tvl` | Tuvaluan Te Ggana Tuuvalu | us + long-press ā ē ī ō ū | LTR | **Full** (tvl)⁷ | ✓ | — |
| `ho` | `ho` | Hiri Motu | us | LTR | **Full** (ho)⁷ | ✓ | — |
| `ch` | `ch` | Chamorro Finuʼ Chamoru | us + long-press å ñ | LTR | **Full** (ch)⁷ | ✓ | — |
| `jam` | `jam` | Jamaican Patois Patwa | us | LTR | **Full** (jam)⁷ | ✓ | — |
| `kri` | `kri` | Krio | us + long-press ɛ ɔ ŋ | LTR | **Full** (kri)⁸ | ✓ | — |
| `tdx` | `tdx` | Tandroy-Mahafaly Malagasy | mg + long-press à è é ò ì ỳ, ' key | LTR | **Full** (tdx)⁸ | ✓ | — |
| `hvn` | `hvn` | Hawu | us + long-press è, ꞌ key | LTR | **Full** (hvn)⁸ | ✓ | — |
| `ktu` | `ktu` | Kituba | us | LTR | **Full** (ktu)⁸ | ✓ | — |
| `quy` | `quy` | Ayacucho Quechua Runa Simi | Quechua's keys (ñ) + long-press á é | LTR | **Full** (quy)⁸ | ✓ | — |
| `myx` | `myx` | Masaaba Lumasaaba | us + long-press ŋ, ' key | LTR | **Full** (myx)¹³ | ✓ | — |
| `tuv` | `tuv` | Turkana Ng’aturkana | us, ' key | LTR | **Full** (tuv)¹³ | ✓ | — |
| `kbp` | `kbp` | Kabiye Kabɩyɛ | us + long-press ɛ ɩ ɔ ʊ ɖ ɣ ŋ ñ, ɛ ɩ keys, ʊ ɔ on q x | LTR | **Full** (kbp)⁷ | ✓ | — |
| `dag` | `dag` | Dagbani Dagbanli | us + long-press ɛ ɔ ŋ ɣ ʒ | LTR | **Full** (dag)⁷ | ✓ | — |
| `seh` | `seh` | Sena Cisena | us | LTR | **Full** (seh)⁷ | ✓ | — |
| `ada` | `ada` | Dangme | us + long-press ɛ ɔ | LTR | **Full** (ada)⁷ | ✓ | — |
| `nyn` | `nyn` | Nkore Runyankore | us | LTR | **Full** (nyn)⁷ | ✓ | — |
| `kwy` | `kwy` | Koongo Kisikongo | us | LTR | **Full** (kwy)⁷ | ✓ | — |
| `sid` | `sid` | Sidamo Sidaamu Afoo | us | LTR | **Full** (sid)⁷ | ✓ | — |
| `koo` | `koo` | Konzo Olukonzo | us | LTR | **Full** (koo)⁷ | ✓ | — |
| `kam` | `kam` | Kamba Kĩkamba | us + long-press ĩ ũ | LTR | **Full** (kam)⁷ | ✓ | — |
| `sop` | `sop` | Songe Kisonge | us | LTR | **Full** (sop)⁷ | ✓ | — |
| `vmw` | `vmw` | Makhuwa Emakhuwa | us | LTR | **Full** (vmw)⁷ | ✓ | — |
| `ndc` | `ndc` | Ndau ChiNdau | us | LTR | **Full** (ndc)⁷ | ✓ | — |
| `gur` | `gur` | Farefare Gurenɛ | us + long-press ɛ ɔ ŋ | LTR | **Full** (gur)⁷ | ✓ | — |
| `bum` | `bum` | Bulu | us + long-press é ô ñ | LTR | **Full** (bum)⁷ | ✓ | — |
| `bin` | `bin` | Edo Ẹdo | us + long-press ẹ ọ | LTR | **Full** (bin)⁷ | ✓ | — |
| `teo` | `teo` | Teso Ateso | us + long-press ŋ | LTR | **Full** (teo)⁷ | ✓ | — |
| `sgc` | `sgc` | Kipsigis | us | LTR | **Full** (sgc)⁷ | ✓ | — |
| `mfq` | `mfq` | Moba | us + long-press ɛ ɔ ŋ | LTR | —¹⁹ | — | — |
| `yao` | `yao` | Yao Chiyao | us + long-press ŵ | LTR | **Full** (yao)⁷ | ✓ | — |
| `dik` | `dik` | Dinka Thuɔŋjäŋ | us + long-press ä ë ï ö ɛ ɔ ɛ̈ ɔ̈ ŋ ɣ | LTR | **Full** (dik)⁷ | ✓ | — |
| `min` | `min` | Minangkabau Baso Minang | us | LTR | **Full** (min)⁷ | ✓ | — |
| `war` | `war` | Waray Winaray | us | LTR | **Full** (war)⁷ | ✓ | — |
| `nia` | `nia` | Nias Li Niha | us + long-press ö ŵ | LTR | **Full** (nia)⁷ | ✓ | — |
| `mad` | `mad` | Madurese Basa Madhura | us + long-press â è é ḍ ṭ | LTR | **Full** (mad)⁷ | ✓ | — |
| `cor` | `cor` | Cornish Kernewek | gb + long-press à â ê ë è î ò ô ù û ü ÿ | LTR | **Full** (cor)⁷ | ✓ | — |
| `glv` | `glv` | Manx Gaelg | gb + long-press ç á é í ó ú | LTR | **Full** (glv)⁷ | ✓ | — |
| `ext` | `ext` | Extremaduran Estremeñu | es + long-press ç | LTR | **Full** (ext)⁷ | ✓ | — |
| `pcd` | `pcd` | Picard | fr-azerty + long-press ò | LTR | **Full** (pcd)⁷ | ✓ | — |
| `sgs` | `sgs` | Samogitian Žemaitėška | lt + long-press ā ē ī ō | LTR | **Full** (sgs)⁷ | ✓ | — |
| `pnt` | `pnt` | Pontic Greek Ποντιακά | el | LTR | **Full** (pnt)⁷ | — | — |
| `vec` | `vec` | Venetian Vèneto | it + long-press ł | LTR | **Full** (vec)⁷ | ✓ | — |
| `vls` | `vls` | West Flemish West-Vlams | nl + long-press ê è ë é ô | LTR | **Full** (vls)⁷ | ✓ | — |
| `lmo` | `lmo` | Lombard Lumbard | it + long-press ò ö ó ü ù | LTR | **Full** (lmo)⁷ | ✓ | — |
| `lld` | `lld` | Ladin | it + long-press ë é è ê ö ò ó ô ü ù ć à á ś | LTR | **Full** (lld)⁷ | ✓ | — |
| `gag` | `gag` | Gagauz Gagauzça | tr + long-press ä ê ţ | LTR | **Full** (gag)⁷ | ✓ | — |
| `bn` | `bn` | Bengali | in · ben + long-press ৎ ঃ | LTR | **Full** (bn)³ | — | — |
| `ta` | `ta` | Tamil | in · tam | LTR | **Full** (ta)³ | — | — |
| `te` | `te` | Telugu | in · tel | LTR | **Full** (te)³ | — | — |
| `kn` | `kn` | Kannada | in · kan | LTR | **Full** (kn)³ | — | — |
| `tcy` | `tcy` | Tulu ತುಳು | in · kan | LTR | **Full** (tcy)⁶ | — | — |
| `wsg` | `wsg` | Gondi గోండి (Adilabad) | in · tel | LTR | **Full** (wsg)⁶ | — | — |
| `ml` | `ml` | Malayalam | in · mal | LTR | **Full** (ml)³ | — | — |
| `gu` | `gu` | Gujarati | in · guj | LTR | **Full** (gu)³ | — | — |
| `pa` | `pa` | Punjabi | in · guru | LTR | **Full** (pa)³ | — | — |
| `or` | `or` | Odia | in · ori + long-press ୟ ୱ | LTR | **Full** (or)⁶ | — | — |
| `si` | `si` | Sinhala | lk · sin_phonetic | LTR | **Full** (si)³ | — | — |
| `km` | `km` | Khmer | kh | LTR | **Full** (km)⁷ | — | — |
| `lo` | `lo` | Lao | la | LTR | **Full** (lo)⁷ | — | — |
| `my` | `my` | Burmese | mm | LTR | **Full** (my)⁷ | — | — |
| `shn` | `shn` | Shan တႆး | mm · shn | LTR | **Full** (shn)⁷ | — | — |
| `mnw` | `mnw` | Mon မန် | mm · mnw | LTR | **Full** (mnw)⁷ | — | — |
| `ksw` | `ksw` | Sgaw Karen ကညီ | Keyman's sil_sgaw_karen | LTR | **Full** (ksw)⁷ | — | — |
| `blk` | `blk` | Pa'O ပအိုဝ်ႏ | mm, ꩻ ႏ for ဩ ၏ | LTR | **Full** (blk)⁷ | — | — |
| `nan` | `nan` | Southern Min Bân-lâm-gú | us + long-press á â ā à a̍ ê ē… o͘ ⁿ | LTR | **Full** (nan)⁷ | ✓ | — |
| `hak` | `hak` | Hakka Hak-kâ-ngî | us + long-press â à á a̍ ê è… ṳ | LTR | **Full** (hak)⁷ | ✓ | — |
| `ami` | `ami` | Amis Pangcah | us, ' key | LTR | **Full** (ami)⁷ | ✓ | — |
| `za` | `za` | Zhuang Vahcuengh | us | LTR | **Full** (za)⁷ | ✓ | — |
| `zne` | `zne` | Zande Pazande | us + long-press ã á ẽ ĩ í õ ũ ú | LTR | **Full** (zne)⁷ | ✓ | — |
| `alz` | `alz` | Alur | us, ' key | LTR | **Full** (alz)⁷ | ✓ | — |
| `cce` | `cce` | Chopi | us + long-press ñ | LTR | **Full** (cce)⁷ | ✓ | — |
| `skg` | `skg` | Sakalava Malagasy Sakalava | us + long-press à è é ì ò | LTR | **Full** (skg)⁷ | ✓ | — |
| `bss` | `bss` | Akoose | us + long-press á â ǎ ā é ɛ ɛ́ ē ê ə…, é á keys, ɛ ʼ on q x | LTR | **Full** (bss)⁷ | ✓ | — |
| `men` | `men` | Mende Mɛnde | us + long-press ɛ ɔ ŋ | LTR | **Full** (men)⁷ | ✓ | — |
| `lgg` | `lgg` | Lugbara Lugbarati | us + long-press ᴜ ᴜ́ ú ɨ ɨ́ ɨ̀ í ì á à…, ' key | LTR | **Full** (lgg)⁷ | ✓ | — |
| `xon` | `xon` | Konkomba | us + long-press ɔ ŋ | LTR | **Full** (xon)⁷ | ✓ | — |
| `dnj` | `dnj` | Dan | us + long-press ë ɛ ö ɔ ü ʋ̈ ʋ ɩ | LTR | **Full** (dnj)⁷ | ✓ | — |
| `gbo` | `gbo` | Northern Grebo Grebo | us + long-press à ǎ ä ɛ ě è ɛ̌ ɛ̀ ɛ̈ ǐ…, ɛ ɔ keys, ǒ ě on q x | LTR | —¹⁹ | — | — |
| `heh` | `heh` | Hehe Kihehe | us | LTR | **Full** (heh)⁷ | ✓ | — |
| `gux` | `gux` | Gourmanché Gulmancema | us + long-press ŋ ñ | LTR | **Full** (gux)⁷ | ✓ | — |
| `gmv` | `gmv` | Gamo | us | LTR | **Full** (gmv)⁷ ¹⁸ | ✓ | — |
| `suk` | `suk` | Sukuma Kisukuma | us + long-press ī ū, ' key | LTR | **Full** (suk)⁷ | ✓ | — |
| `spp` | `spp` | Supyire | us + long-press à á â ɛ è ɛ̀ é ê ɛ̂ ɛ́…, ' key | LTR | **Full** (spp)⁷ | ✓ | — |
| `bas` | `bas` | Basaa | us + long-press é è ñ ô à | LTR | **Full** (bas)⁷ | ✓ | — |
| `hay` | `hay` | Haya Ekihaya | us, ' key | LTR | —¹⁹ | — | — |
| `kbr` | `kbr` | Kafa | us, ' key | LTR | —¹⁹ | — | — |
| `ngl` | `ngl` | Lomwe Elomwe | us + long-press á à ã é ó ò | LTR | **Full** (ngl)⁷ | ✓ | — |
| `gog` | `gog` | Gogo Cigogo | us | LTR | —¹⁹ | — | — |
| `chw` | `chw` | Chuwabu Echuwabo | us + long-press á ã ç é í ñ ó | LTR | **Full** (chw)⁷ | ✓ | — |
| `fat` | `fat` | Fante Mfantse | us + long-press ɛ ɔ õ ã ũ | LTR | **Full** (fat)⁷ | ✓ | — |
| `tsc` | `tsc` | Tswa Xitshwa | us | LTR | **Full** (tsc)⁷ | ✓ | — |
| `bud` | `bud` | Ntcham Ncam | us + long-press á à ā b́ b̀ é è ē í ì… | LTR | —¹⁹ | — | — |
| `kao` | `kao` | Xaasongaxango | us + long-press ɲ ŋ ń í é, ' key | LTR | —¹⁹ | — | — |
| `gvl` | `gvl` | Gulay | us + long-press è é ê à á ɓ ɗ m̂ ɔ ò…, ' key | LTR | **Full** (gvl)⁷ | ✓ | — |
| `nnb` | `nnb` | Nande Kinande | us + long-press ĩ í į ũ ú ų á é ó, ĩ ' keys, ũ on q | LTR | —¹⁹ | — | — |
| `nyo` | `nyo` | Nyoro Runyoro | us, ' key | LTR | —¹⁹ | — | — |
| `niu` | `niu` | Niuean Vagahau Niuē | us + long-press ā ē ō ū | LTR | **Full** (niu)⁷ | ✓ | — |
| `hwc` | `hwc` | Hawaiian Pidgin Pidgin | us | LTR | **Full** (hwc)⁷ | ✓ | — |
| `acf` | `acf` | Saint Lucian Creole Kwéyòl | us + long-press é è ò | LTR | **Full** (acf)⁷ | ✓ | — |
| `mrw` | `mrw` | Maranao Meranaw | us + long-press ā ū ī | LTR | **Full** (mrw)⁷ | ✓ | — |
| `nij` | `nij` | Ngaju | us | LTR | **Full** (nij)⁷ | ✓ | — |
| `guc` | `guc` | Wayuu Wayuunaiki | us + long-press ü ú á é í ó ñ, ü ' keys | LTR | **Full** (guc)⁷ | ✓ | — |
| `ljp` | `ljp` | Lampung Api Lampung | us | LTR | **Full** (ljp)⁷ | ✓ | — |
| `sas` | `sas` | Sasak Basa Sasak | us + long-press ẽ | LTR | **Full** (sas)⁷ | ✓ | — |
| `gor` | `gor` | Gorontalo Hulontalo | us, ' key | LTR | **Full** (gor)⁷ | ✓ | — |
| `itv` | `itv` | Itawit | us | LTR | —¹⁹ | — | — |
| `bku` | `bku` | Buhid | us | LTR | —¹⁹ | — | — |
| `bpr` | `bpr` | Koronadal Blaan Blaan | us + long-press à é è ê ì ò ù | LTR | **Full** (bpr)⁷ | ✓ | — |
| `quh` | `quh` | South Bolivian Quechua Qhichwa | us + long-press ñ á é í ó ú, ʼ key | LTR | **Full** (quh)⁷ | ✓ | — |
| `gcr` | `gcr` | Guianan Creole Kriyòl | us + long-press é è ò à ï | LTR | **Full** (gcr)⁷ | ✓ | — |
| `tum` | `tum` | Tumbuka Chitumbuka | us + long-press ŵ | LTR | **Full** (tum)⁷ | ✓ | — |
| `tll` | `tll` | Tetela Otetela | us + long-press ɛ ɔ, ' key | LTR | **Full** (tll)⁷ | ✓ | — |
| `guz` | `guz` | Gusii Ekegusii | us, ' key | LTR | **Full** (guz)⁷ | ✓ | — |
| `kde` | `kde` | Makonde Chimakonde | us + long-press á à â é ê è í î ì ô… | LTR | **Full** (kde)⁷ | ✓ | — |
| `nyy` | `nyy` | Nyakyusa Ikinyakyusa | us + long-press ị í ị̄ ī ụ ū ụ̄ ú ā ē… | LTR | **Full** (nyy)⁷ | ✓ | — |
| `mas` | `mas` | Maasai Maa | us + long-press á â é ê í ó ô ú | LTR | **Full** (mas)⁷ | ✓ | — |
| `mnk` | `mnk` | Mandinka | us + long-press ŋ ñ ǹ ì à é m̀ | LTR | **Full** (mnk)⁷ | ✓ | — |
| `mer` | `mer` | Meru Kĩmĩĩrũ | us + long-press ĩ ũ | LTR | **Full** (mer)⁷ | ✓ | — |
| `dga` | `dga` | Dagaare | us + long-press ɛ ē é ɛ̃ ŋ ɔ õ ɔ̃ ã ŭ… | LTR | **Full** (dga)⁷ | ✓ | — |
| `lhu` | `lhu` | Lahu Laˇhuˍ | us, its tones on keys: ˬ ˇ at the home row's end, ꞈ ' ˍ on q x z, long-press ˆ ˉ | LTR | **Full** (lhu)⁷ | ✓ | — |
| `hrx` | `hrx` | Hunsrik | us + long-press ë ã á ó ç | LTR | **Full** (hrx)⁷ | ✓ | — |
| `crk` | `crk` | Plains Cree nēhiyawēwin | us + long-press ā ē ī ō, ā ē keys | LTR | **Full** (crk)⁷ | ✓ | — |
| `csw` | `csw` | Swampy Cree Ininîmowin | us + long-press â ê î ô š, â ê keys | LTR | **Full** (csw)⁷ | ✓ | — |
| `otw` | `otw` | Ottawa Nishnaabemwin | us, ' key | LTR | **Full** (otw)⁷ | ✓ | — |
| `tkl` | `tkl` | Tokelauan Gagana Tokelau | us + long-press ā ē ī ō ū | LTR | **Full** (tkl)⁷ | ✓ | — |
| `kne` | `kne` | Kankanaey | us | LTR | **Full** (kne)⁷ | ✓ | — |
| `mqj` | `mqj` | Mamasa | us, ' key | LTR | **Full** (mqj)⁷ | ✓ | — |
| `liv` | `liv` | Livonian Līvõ kēļ | lv + long-press õ ō ȯ ȭ ȱ ä ǟ ḑ ț ŗ, õ key | LTR | **Full** (liv)⁷ | ✓ | — |
| `abs` | `abs` | Ambonese Malay Bahasa Ambon | us | LTR | **Full** (abs)⁷ | ✓ | — |
| `ajg` | `ajg` | Aja Ajagbe | us + long-press ɛ é è ɔ ó ɖ ŋ í ì ʒ…, ɔ ɛ keys | LTR | **Full** (ajg)⁷ | ✓ | — |
| `yrk` | `yrk` | Nenets Ненэцяˮ вада | ru, ӈ in place of ъ, ' ˮ keys | LTR | **Full** (yrk)⁷ | — | — |
| `dng` | `dng` | Dungan Хуэйзў йүян | ru + long-press ү ў, ә in place of ъ, җ key | LTR | **Full** (dng)⁷ | — | — |
| `tsg` | `tsg` | Tausug Bahasa Sūg | us + long-press ī ā ū, ' key | LTR | **Full** (tsg)⁷ | ✓ | — |
| `ewo` | `ewo` | Ewondo | us + long-press é ë è ə ê á à ò ó ô ɔ í ï ú ñ ŋ ṅ | LTR | **Full** (ewo)⁷ | ✓ | — |
| `ttj` | `ttj` | Tooro Rutooro | us + long-press ŋ, ' key | LTR | **Full** (ttj)⁷ | ✓ | — |
| `mgh` | `mgh` | Makhuwa-Meetto Emeetto | us | LTR | **Full** (mgh)⁷ | ✓ | — |
| `knc` | `knc` | Kanuri | us + long-press ə, ə key | LTR | **Full** (knc)⁷ | ✓ | — |
| `nyf` | `nyf` | Giryama Kigiryama | us + long-press v̱, ' key | LTR | **Full** (nyf)⁷ | ✓ | — |
| `laj` | `laj` | Lango Lëblaŋo | us + long-press ŋ | LTR | **Full** (laj)⁷ | ✓ | — |
| `hnn` | `hnn` | Hanunoo Hanunuo | us + long-press ê | LTR | **Full** (hnn)⁷ | ✓ | — |
| `sda` | `sda` | Toraja-Sa'dan Basa Toraya | us, ' key | LTR | **Full** (sda)⁷ | ✓ | — |
| `lew` | `lew` | Ledo Kaili Kaili Ledo | us | LTR | **Full** (lew)⁷ | ✓ | — |
| `sdc` | `sdc` | Sassarese Sassaresu | it, ' key | LTR | **Full** (sdc)⁷ | ✓ | — |
| `rmy` | `rmy` | Vlax Romani Romani čhib (Vlax) | us + long-press š č ć ž đ | LTR | **Full** (rmy)⁷ | ✓ | — |
| `rmn` | `rmn` | Balkan Romani Romani čhib (Balkan) | rs · latin | LTR | **Full** (rmn)⁷ | ✓ | — |
| `ojb` | `ojb` | Northwestern Ojibwe ᐊᓂᔑᓇᐯᒧᐎᓐ | Keyman's fv_ojibwa, long-press its long vowels and w-dots | LTR | **Full** (ojb)⁷ | — | — |
| `cnr` | `cnr` | Montenegrin Crnogorski | rs · latin + long-press ś ź | LTR | **Full** (cnr)⁶ | ✓ | — |
| `cnr-cyrl` | `cnr` | Montenegrin Црногорски (Cyrillic) | rs + long-press с́ з́ | LTR | — | — | — |
| `bto` | `bto` | Rinconada Bikol | us + long-press ñ | LTR | **Full** (bto)⁶ | ✓ | — |
| `jax` | `jax` | Jambi Malay Bahaso Jambi | us | LTR | **Full** (jax)⁶ | ✓ | — |
| `mfp` | `mfp` | Makassar Malay Bahasa Melayu Makassar | us | LTR | **Full** (mfp)⁶ | ✓ | — |
| `xmm` | `xmm` | Manado Malay Bahasa Manado | us | LTR | **Full** (xmm)⁶ | ✓ | — |
| `mui` | `mui` | Musi Baso Pelémbang | us + long-press é è ó | LTR | **Full** (mui)⁶ | ✓ | — |
| `mfa` | `mfa` | Kelantan-Pattani Malay Kècèk Nnayu Klatae-Ttaning | us + long-press è é ó ũ | LTR | **Full** (mfa)⁶ | ✓ | — |
| `mak` | `mak` | Makassarese Basa Mangkasarak | us, ' key | LTR | **Full** (mak)⁶ | ✓ | — |
| `pmf` | `pmf` | Pamona Basa Pamona | us, ' key | LTR | **Full** (pmf)⁶ | ✓ | — |
| `ibb` | `ibb` | Ibibio | us + long-press ọ ñ n̄ ị ẹ ụ ʌ | LTR | **Full** (ibb)⁶ | ✓ | — |
| `vmf` | `vmf` | East Franconian Fränggisch | de + long-press â ô | LTR | **Full** (vmf)⁶ | ✓ | — |
| `sdh` | `sdh` | Southern Kurdish کوردی خوارین | iq · ku_ara + long-press ێ ڵ ڕ ۊ | **RTL** | **Full** (sdh)⁶ | — | — |
| `bgn` | `bgn` | Western Balochi بلوچی رخشانی | ir + long-press ے ں ٹ ڈ ڑ ہ ھ ګ | **RTL** | **Full** (bgn)⁶ | — | — |
| `rkt` | `rkt` | Rangpuri (Bengali script) | in · ben, Assamese's keys (ৰ ৱ, ৎ ঃ long-press) | LTR | **Full** (rkt)⁶ | — | — |
| `abr` | `abr` | Abron Bono | us + long-press ɛ ɔ, Akan's keys | LTR | **Full** (abr)⁶ | ✓ | — |
| `cdo` | `cdo` | Eastern Min Mìng-dĕ̤ng-ngṳ̄ | us + long-press á â ă ā à, ā̤ â̤…, ṳ̄ ṳ̆… | LTR | **Full** (cdo)⁶ | ✓ | — |
| `hif` | `hif` | Fiji Hindi | us | LTR | **Full** (hif)⁶ | ✓ | — |
| `egl` | `egl` | Emilian | it + long-press ś ṡ ṅ ō ē ū ć ṿ ł ǵ ż | LTR | **Full** (egl)⁶ | ✓ | — |
| `cu` | `cu` | Church Slavonic Словѣньскъ | ru, є ѣ ꙑ ꙁ ꙗ for е э ы з я, keys for ѥ and its accent marks + long-press ѧ ѫ ѡ ї і ѵ… | LTR | **Full** (cu)⁶ | — | — |
| `zea` | `zea` | Zeelandic Zeêuws | nl + long-press ê ô first, ' key | LTR | **Full** (zea)⁶ | ✓ | — |
| `btm` | `btm` | Batak Mandailing Saro Mandailing | us | LTR | **Full** (btm)⁶ | ✓ | — |
| `gpe` | `gpe` | Ghanaian Pidgin | us | LTR | **Full** (gpe)⁶ | ✓ | — |
| `igl` | `igl` | Igala | us + long-press ẹ ọ first, é è ó ò í ì á à ú ù, ñ, ' key | LTR | **Full** (igl)⁶ | ✓ | — |
| `rki` | `rki` | Arakanese ရခိုင် | mm, Burmese's keys | LTR | **Full** (rki)⁶ | — | — |
| `vel` | `vel` | Veluws | nl + long-press ö ä å ü first, ' key | LTR | **Full** (vel)⁶ | ✓ | — |
| `tbw` | `tbw` | Aborlan Tagbanwa Tagbanwa | us, ꞌ key | LTR | —⁹ | — | — |
| `aa` | `aa` | Afar Qafar | us | LTR | —⁹ | — | — |
| `bom` | `bom` | Berom | us + long-press ɛ é è ê ē ě ɛ́ ɛ̀ ɛ̂ ɛ̄ ɔ ó ò ô ō ɔ́ ɔ̀ ɔ̂ á à â ā í î ī û | LTR | —⁹ | — | — |
| `bew` | `bew` | Betawi | us + long-press é è ĕ, ' key | LTR | **Full** (bew)⁶ | ✓ | — |
| `sef` | `sef` | Cebaara Senoufo Cebaara | us + long-press ɛ ŋ ɔ, ˀ key | LTR | —⁹ | — | — |
| `cbk` | `cbk` | Chavacano | us + long-press ñ á é í ó ú | LTR | —⁹ | — | — |
| `cho` | `cho` | Choctaw Chahta | us + long-press a̱ á i̱ í o̱ ó ʋ u̱ | LTR | —⁹ | — | — |
| `dzg` | `dzg` | Dazaga | us + long-press ẹ ə ɛ ŋ ọ ɔ š | LTR | —⁹ | — | — |
| `mvp` | `mvp` | Duri | us, ' key | LTR | —⁹ | — | — |
| `igb` | `igb` | Ebira | us + long-press á à â ā é è ê ē ẹ ệ í ì î ī ị ó ò ô ō ọ ộ ú ù û ū ụ | LTR | —⁹ | — | — |
| `fan` | `fan` | Fang | us + long-press ñ ŋ ɔ ô ò é è ê â à î ï | LTR | —⁹ | — | — |
| `gqr` | `gqr` | Gor | us + long-press ɓ ɗ ə ɨ ɔ, ɨ ' keys, ə ɔ on q x | LTR | —⁹ | — | — |
| `pov` | `pov` | Guinea-Bissau Creole Kriol | us + long-press á â ã é ê í ñ ŋ ó ô õ ŝ ú ẑ ç | LTR | —⁹ | — | — |
| `cgg` | `cgg` | Kiga Rukiga | us, ' key | LTR | —⁹ | — | — |
| `mkw` | `mkw` | Kituba | us⁹ | LTR | **Full** (mkw)¹⁸ | ✓ | — |
| `lkt` | `lkt` | Lakota Lakȟólʼiyapi | us + long-press á č ʼ é ǧ ȟ í ŋ ó š ú ž, ŋ á keys, č é on q x | LTR | —⁹ | — | — |
| `las` | `las` | Lama | us + long-press ɖ ǝ ɛ ɨ ɩ ñ ŋ ɔ ʋ | LTR | —⁹ | — | — |
| `led` | `led` | Lendu | us + long-press ɨ ø ʉ, ʼ key | LTR | —⁹ | — | — |
| `jbo` | `jbo` | Lojban | us, ' key | LTR | —⁹ | — | — |
| `mnb` | `mnb` | Muna | us, ꞌ key | LTR | —⁹ | — | — |
| `mua` | `mua` | Mundang Mundaŋ | us + long-press ã ɓ ɗ ë ǝ ẽ ĩ ŋ õ ṽ, ǝ ' keys | LTR | —⁹ | — | — |
| `nv` | `nv` | Navajo Diné Bizaad | us + long-press á ą ą́ é ę ę́ í į į́ ł ó ǫ ǫ́ ń, ʼ í keys, á é on q x | LTR | —⁹ | — | — |
| `sba` | `sba` | Ngambay | us + long-press ɛ ə é è ḛ ɔ ó o̰ ə́ ə̰ ɓ ɗ ŋ á à a̰ í ḭ, ə ' keys, é ɔ on q x | LTR | —⁹ | — | — |
| `nup` | `nup` | Nupe | us | LTR | **Full** (nup)⁶ | ✓ | — |
| `pmy` | `pmy` | Papuan Malay Melayu Papua | us | LTR | —⁹ | — | — |
| `srr` | `srr` | Serer Seereer | us + long-press ɓ ƈ ɗ ñ ŋ ƥ ƭ ƴ é, ' key | LTR | —⁹ | — | — |
| `xog` | `xog` | Soga Olusoga | us, ' key | LTR | —⁹ | — | — |
| `fub-latn` | `fub` | Adamawa Fulfulde (Latin) | us + long-press ɓ ɗ ŋ ƴ, ’ key | LTR | —⁹ | — | — |
| `bcq-latn` | `bcq` | Bench (Latin) | us, ʼ key | LTR | —⁹ | — | — |
| `snk` | `snk` | Soninke Sooninkanxanne | us + long-press ŋ | LTR | —⁹ | — | — |
| `tem` | `tem` | Temne | us + long-press ə ɛ ŋ ɔ ʌ ȧ å, ɔ ŋ keys, ə ɛ on q x | LTR | —⁹ | — | — |
| `dje` | `dje` | Zarma Zarmaciine | us + long-press ã ẽ ɲ ŋ õ š ž, ' key | LTR | **Full** (dje)¹⁴ | ✓ | — |
| `bft` | `bft` | Balti بلتی | pk + long-press ڃ ڇ ڗ ݜ ݨ ݩ | **RTL** | —⁹ | — | — |
| `gju` | `gju` | Gujari گوجری | pk + long-press څ ڵ ݩ | **RTL** | —⁹ | — | — |
| `mvy` | `mvy` | Indus Kohistani کوہستانی | pk + long-press ڇ څ ڙ ݜ ݨ | **RTL** | —⁹ | — | — |
| `gwc` | `gwc` | Kalam Kohistani گاؤری | pk + long-press ٞ ڄ څ ݫ ݭ ݪ | **RTL** | —⁹ | — | — |
| `hno` | `hno` | Northern Hindko ہندکو | pk | **RTL** | —⁹ | — | — |
| `phr` | `phr` | Pahari-Pothwari پوٹھواری | pk + long-press ؐ ؑ ؓ ؔ ة ݨ ه ي | **RTL** | —⁹ | — | — |
| `scl` | `scl` | Shina شینا | pk + long-press ࣿ ٗ ڇ څ ڙ ݜ ݨ | **RTL** | —⁹ | — | — |
| `trw` | `trw` | Torwali توروالی | pk + long-press ٶ ڇ څ ݲ ڙ ݜ | **RTL** | —⁹ | — | — |
| `bal` | `bal` | Balochi بلۆچی | pk + long-press ۆ ه ێ | **RTL** | —⁹ | — | — |
| `haz` | `haz` | Hazaragi هزارگی | pk + long-press ه ي | **RTL** | —⁹ | — | — |
| `mki` | `mki` | Dhatki ڍاٽڪي | pk · snd + long-press ۯ | **RTL** | —⁹ | — | — |
| `kvx` | `kvx` | Parkari Koli پارڪري | pk · snd + long-press ٰ ؤ ۮ ۯ ۿ | **RTL** | —⁹ | — | — |
| `bqi` | `bqi` | Bakhtiari لوری بختیاری | ir | **RTL** | —⁹ | — | — |
| `glk` | `glk` | Gilaki گیلکی | ir, ۊ ؤ keys in place of ذ ظ + long-press ٚ ى ذ ظ | **RTL** | **Full** (glk)⁶ | — | — |
| `lrc` | `lrc` | Northern Luri لۊری شومالی | iq · ku_ara + long-press ٙ ٛ ھ ۉ ۊ ؽ | **RTL** | —⁹ | — | — |
| `mde` | `mde` | Maba Bura Mabang | ara + long-press ٚ ٛ پ ڃ چ ڊ ڔ ڗ ژ ڠ ݦ ݧ | **RTL** | —⁹ | — | — |
| `bfy` | `bfy` | Bagheli बघेली | in | LTR | **Full** (bfy)¹⁴ | — | — |
| `bgq` | `bgq` | Bagri बागड़ी | in | LTR | **Full** (bgq)¹⁴ | — | — |
| `taj` | `taj` | Eastern Tamang तामाङ | in | LTR | —⁹ | — | — |
| `bgc` | `bgc` | Haryanvi हरियाणवी | in + long-press ॅ | LTR | —⁹ | — | — |
| `xnr` | `xnr` | Kangri कांगड़ी | in + long-press ॐ ऍ ऽ ॅ | LTR | **Full** (xnr)¹⁴ | — | — |
| `lif` | `lif` | Limbu लिम्बू | in + long-press ॽ | LTR | —⁹ | — | — |
| `xsr` | `xsr` | Sherpa शेर्पा | in | LTR | —⁹ | — | — |
| `sgj` | `sgj` | Surgujia सरगुजिया | in | LTR | **Full** (sgj)¹⁴ | — | — |
| `syl` | `syl` | Sylheti সিলেটি (Bengali script) | in · ben + long-press ঃ ৎ ৗ ʼ | LTR | —⁹ | — | — |
| `syl-sylo` | `syl-Sylo` | Sylheti ꠍꠤꠟꠐꠤ (Syloti Nagri) | Keyman's sylheti_nagri¹⁰ | LTR | **Full** (syl-Sylo)⁶ ⁷ | — | — |
| `ccp` | `ccp` | Chakma 𑄌𑄋𑄴𑄟𑄳𑄦 | Keyman's easy_chakma | LTR | —¹⁰ | — | — |
| `rhg` | `rhg` | Rohingya 𐴌𐴗𐴥𐴝𐴙𐴚𐴒𐴙𐴝 (Hanifi script) | Keyman's hanifi_rohingya, long-press 𐴗 on 𐴖 | **RTL** | —¹⁰ | — | — |
| `blt` | `blt` | Tai Dam ꪼꪕꪒꪾ | Keyman's sil_tai_dam, long-press its second taps (ꪂ on ꪀ) | LTR | —¹⁰ | — | — |
| `kyu` | `kyu` | Western Kayah (Kayah Li script) | Keyman's sil_kayah_kali | LTR | —¹⁰ | — | — |
| `lis` | `lis` | Lisu (Fraser script) | Keyman's sil_lisu_standard | LTR | —¹⁰ | — | — |
| `lep` | `lep` | Lepcha | Keyman's sil_lepcha, long-press its aspirates and l clusters (ᰂ ᰁ on ᰀ) | LTR | —¹⁰ | — | — |
| `kjg` | `kjg` | Khmu (Lao script) | Keyman's sil_kmhmu | LTR | —¹⁰ | — | — |
| `saz` | `saz` | Saurashtra | Keyman's saurashtra_inscript | LTR | —¹⁰ | — | — |
| `bax` | `bax` | Bamum | Keyman's bamum, its two marks beside the space bar | LTR | —¹⁰ | — | — |
| `cjm` | `cjm` | Eastern Cham (Cham script) | Keyman's sil_cham_phonetic, long-press its AltGr letters | LTR | —¹⁰ | — | — |
| `tdd` | `tdd` | Tai Nuea (Tai Le script) | Keyman's tainua¹⁰ | LTR | **Full** (tdd)⁶ | — | — |
| `khb` | `khb` | Tai Lue (New Tai Lue script) | Keyman's ntl_onekey | LTR | —¹⁰ | — | — |
| `osa` | `osa` | Osage 𐓏𐓘𐓻𐓘𐓻𐓟 | Keyman's osage_nation, its acute and double acute beside the space bar | LTR | —¹⁰ | — | — |
| `hac` | `hac` | Gorani | Keyman's horami¹⁰ | **RTL** | **Full** (hac)⁷ | — | — |
| `psi` | `psi` | Southeastern Pashayi | Keyman's pashai, long-press its AltGr letters | **RTL** | —¹⁰ | — | — |
| `hnd` | `hnd` | Southern Hindko | Keyman's rac_hindko, long-press ݨ | **RTL** | —¹⁰ | — | — |
| `cld` | `cld` | Chaldean Neo-Aramaic (Syriac script) | Keyman's east_syriac_qwerty, its vowel points and marks on Shift | **RTL** | —¹⁰ | — | — |
| `nod` | `nod` | Northern Thai (Tai Tham script) | Keyman's tai_lanna_thai (experimental), long-press its AltGr letters and ᩀ | LTR | —¹⁰ | — | — |
| `und-fonipa` | `und-fonipa` | International Phonetic Alphabet (IPA) | us + Keyman's sil_ipa: IPA letters and modifier letters on long presses, ː ˈ ˌ and diacritics on the symbol views | LTR | —¹⁰ | — | — |
| `nod-thai` | `nod` | Northern Thai (Thai script) | th, Thai's keys | LTR | —¹² | — | — |
| `adx` | `adx` | Amdo Tibetan (Tibetan script) | cn · tib, Tibetan's keys | LTR | —¹² | — | — |
| `khg` | `khg` | Khams Tibetan (Tibetan script) | cn · tib, Tibetan's keys | LTR | —¹² | — | — |
| `sck` | `sck` | Sadri (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `knn` | `knn` | Maharashtrian Konkani (Devanagari) | in · marathi, Marathi's keys | LTR | —¹² | — | — |
| `kfr` | `kfr` | Kutchi (Gujarati script) | in · guj, Gujarati's keys | LTR | —¹² | — | — |
| `kjp` | `kjp` | Eastern Pwo Karen (Myanmar script) | mm, ႋ ၜ ၠ for ဩ ၏ ၒ + long-press ၮ ၯ ၰ ၞ ၟ ၚ ဴ¹² | LTR | **Full** (kjp)⁶ | — | — |
| `tyz` | `tyz` | Tày | vn + long-press its two tones Vietnamese lacks (a̱ ȁ, e̱ ȅ…) | LTR | —¹² | — | — |
| `mnp` | `mnp` | Northern Min Mâing-bă̤-ngṳ̌ | us + long-press â̤ á a̿ ă ǎ…, ṳ in its tones | LTR | —¹² | — | — |
| `sty` | `sty` | Siberian Tatar Себер татар | ru · bak, Bashkir's keys + long-press ё | LTR | —¹² | — | — |
| `tts` | `tts` | Isan อีสาน (Thai script) | th, Thai's keys | LTR | —¹² | — | — |
| `mdh` | `mdh` | Maguindanao Magindanawn | us | LTR | —¹² | — | — |
| `cps` | `cps` | Capiznon | us | LTR | —¹² | — | — |
| `meo` | `meo` | Kedah Malay | us, Malay's keys + long-press å | LTR | —¹² | — | — |
| `qxq` | `qxq` | Qashqai قشقایی | ir, South Azerbaijani's keys + long-press ێ | **RTL** | —¹² | — | — |
| `rej` | `rej` | Rejang Baso Jang | us + long-press ê | LTR | —¹² | — | — |
| `bbj` | `bbj` | Ghomala' | us + long-press ə ɛ ɔ ʉ ŋ ƴ and their tones | LTR | —¹² | — | — |
| `bug` | `bug` | Buginese Basa Ugi | us + long-press é | LTR | —¹² | — | — |
| `lki` | `lki` | Laki لەکی | iq · ku_ara, Sorani's keys | **RTL** | —¹² | — | — |
| `bcc` | `bcc` | Southern Balochi بلۏچی | pk, Balochi's keys + long-press ۏ ݔ ګ | **RTL** | —¹² | — | — |
| `ahr` | `ahr` | Ahirani अहिराणी | in · marathi, Marathi's keys | LTR | **Full** (ahr)¹⁴ | — | — |
| `hoj` | `hoj` | Harauti हाड़ौती | in, Hindi's keys | LTR | —¹² | — | — |
| `bjj` | `bjj` | Kannauji कन्नौजी | in, Hindi's keys | LTR | —¹² | — | — |
| `ctg` | `ctg` | Chittagonian চাটগাঁইয়া | in · ben, Bengali's keys + long-press ৱ ৰ | LTR | —¹² | — | — |
| `hni` | `hni` | Hani Haqniqdoq | us | LTR | —¹² | — | — |
| `niq` | `niq` | Nandi | us + long-press ñ ā ē ĩ ō, ' key | LTR | —¹² | — | — |
| `max` | `max` | North Moluccan Malay | us + long-press à á é è í ò ó ù ú ŭ | LTR | —¹² | — | — |
| `mfb` | `mfb` | Bangka Malay | us | LTR | —¹² | — | — |
| `bgz` | `bgz` | Banggai | us | LTR | —¹² | — | — |
| `cyo` | `cyo` | Cuyonon | us + long-press ñ | LTR | —¹² | — | — |
| `zyj` | `zyj` | Youjiang Zhuang | us | LTR | —¹² | — | — |
| `mog` | `mog` | Mongondow | us + long-press ḷ ḻ, ' key | LTR | —¹² | — | — |
| `pko` | `pko` | Pokot | us | LTR | —¹² | — | — |
| `kmz` | `kmz` | Khorasani Turkic | ir, South Azerbaijani's keys | **RTL** | —¹² | — | — |
| `kxm` | `kxm` | Northern Khmer (Thai script) | th, Thai's keys | LTR | —¹² | — | — |
| `mqy` | `mqy` | Manggarai | us + long-press é, ’ key | LTR | —¹² | — | — |
| `mhy` | `mhy` | Ma'anyan | us | LTR | —¹² | — | — |
| `prs` | `prs` | Dari دری | ir, Persian's keys + long-press ټ ځ څ ډ ړ ږ ښ ګ ڼ ى | **RTL** | —¹² | — | — |
| `ca-valencia` | `ca-valencia` | Valencian Valencià | es · cat, Catalan's keys | LTR | —¹² | — | — |
| `bhb` | `bhb` | Bhili (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `kfy` | `kfy` | Kumaoni (Devanagari) | in, Hindi's keys | LTR | **Full** (kfy)¹⁴ | — | — |
| `kru` | `kru` | Kurukh (Devanagari) | in, Hindi's keys + long-press ' | LTR | **Full** (kru)¹⁴ | — | — |
| `mtr` | `mtr` | Mewari (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `noe` | `noe` | Nimadi (Devanagari) | in, Hindi's keys + long-press ऽ | LTR | **Full** (noe)¹⁴ | — | — |
| `swv` | `swv` | Shekhawati (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `wbr` | `wbr` | Wagdi (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `unr` | `unr` | Mundari (Devanagari) | in, Hindi's keys | LTR | **Full** (unr)¹⁴ | — | — |
| `bns` | `bns` | Bundeli (Devanagari) | in, Hindi's keys | LTR | **Full** (bns)¹⁴ | — | — |
| `dhd` | `dhd` | Dhundhari (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `kfq` | `kfq` | Korku (Devanagari) | in, Hindi's keys | LTR | **Full** (kfq)¹⁷ | — | — |
| `mup` | `mup` | Malvi (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `wry` | `wry` | Merwari (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `bfz` | `bfz` | Mahasu Pahari (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `hlb` | `hlb` | Halbi (Devanagari) | in, Hindi's keys | LTR | **Full** (hlb)¹⁷ | — | — |
| `lmn` | `lmn` | Lambadi (Telugu script) | in · tel, Telugu's keys | LTR | —¹² | — | — |
| `sou` | `sou` | Southern Thai | th, Thai's keys | LTR | —¹² | — | — |
| `dcc` | `dcc` | Dakhini (Urdu script) | pk, Urdu's keys | **RTL** | —¹² | — | — |
| `bpy` | `bpy` | Bishnupriya Manipuri বিষ্ণুপ্রিয়া মণিপুরী | in · ben, Bengali's keys + long-press ৱ | LTR | **Full** (bpy)⁶ | — | — |
| `gax` | `gax` | Southern Oromo | us, Oromo's keys, ' key¹² | LTR | **Full** (gax)¹⁸ | ✓ | — |
| `yaf` | `yaf` | Yaka | us + long-press á é í ó ú¹² | LTR | **Full** (yaf)¹⁸ | ✓ | — |
| `ymm` | `ymm` | Maay | us, Somali's keys, ' key | LTR | —¹² | — | — |
| `nym` | `nym` | Nyamwezi Kinyamwezi | us, ' key | LTR | —¹² | — | — |
| `cjk` | `cjk` | Chokwe | us | LTR | —¹² | — | — |
| `hea` | `hea` | Northern Qiandong Miao Hmu | us | LTR | —¹² | — | — |
| `grt` | `grt` | Garo A·chik | us, · key | LTR | **Full** (grt)¹⁴ | ✓ | — |
| `grt-beng` | `grt-Beng` | Garo গারো (Bengali script) | in · ben, Bengali's keys, · on ঋ's | LTR | **Full** (grt-Beng)¹⁴ | — | — |
| `mdr` | `mdr` | Mandar | us | LTR | —¹² | — | — |
| `pcc` | `pcc` | Bouyei Haausqyaix | us | LTR | —¹² | — | — |
| `mtq` | `mtq` | Muong Thiểng Mường | vn, Vietnamese's keys | LTR | —¹² | — | — |
| `kxu` | `kxu` | Kui (Odia script) | in · ori, Odia's keys (+ long-press ୟ ୱ), ୕ key | LTR | —¹² | — | — |
| `pse` | `pse` | Central Malay Baso Melayu Tenga | us | LTR | —¹² | — | — |
| `kge` | `kge` | Komering Basa Kumoring | us | LTR | —¹² | — | — |
| `vkt` | `vkt` | Kutai Malay | us | LTR | —¹² | — | — |
| `gdx` | `gdx` | Godwari गोड़वाड़ी | in, Hindi's keys | LTR | —¹² | — | — |
| `mjl` | `mjl` | Mandeali मंडयाली | in, Hindi's keys | LTR | **Full** (mjl)¹⁴ | — | — |
| `sjp` | `sjp` | Surjapuri सुरजापुरी | in, Hindi's keys | LTR | **Full** (sjp)¹⁴ | — | — |
| `vah` | `vah` | Varhadi वऱ्हाडी | in · marathi, Marathi's keys | LTR | —¹² | — | — |
| `vas` | `vas` | Vasavi वासवी (Devanagari) | in, Hindi's keys | LTR | —¹² | — | — |
| `vas-gujr` | `vas` | Vasavi વસાવી (Gujarati script) | in · guj, Gujarati's keys | LTR | —¹² | — | — |
| `gjk` | `gjk` | Kachi Koli કચ્છી કોળી (Gujarati script) | in · guj, Gujarati's keys | LTR | —¹² | — | — |
| `uum` | `uum` | Urum Урум | ru + long-press ӧ ӱ ґ, ʼ key | LTR | —¹² | — | — |
| `bxk` | `bxk` | Bukusu Lubukusu | us, ' key | LTR | —¹³ | — | — |
| `lon` | `lon` | Malawi Lomwe Ellomwe | us, ' key | LTR | —¹³ | — | — |
| `fuc` | `fuc` | Pulaar | us + long-press ñ ŋ ɲ ɓ ɗ ƴ, Fula's keys with ñ first | LTR | —¹⁴ | — | — |
| `gya` | `gya` | Northwest Gbaya | us + long-press á à ɛ é í ì ɔ ó ò ú ù ŋ ɓ ɗ, ɛ ' keys (long-press ɛ́ ɛ̀), ɔ and the nasal cedilla on x q | LTR | —¹² | — | — |
| `mwm` | `mwm` | Sar | us + long-press ɓ, ə ɔ on q x, macron and acute keys (long-press the tilde below) | LTR | —¹² | — | — |
| `mcn` | `mcn` | Masana | us + long-press ɗ ŋ ɓ ɦ, ' key | LTR | —¹² | — | — |
| `mpg` | `mpg` | Marba | us + long-press â á ä à î ï ì ê ô û, ’ key | LTR | —¹² | — | — |
| `rim` | `rim` | Nyaturu Kinyaturu | us + long-press ë ü, ë ' keys | LTR | —¹² | — | — |
| `hae` | `hae` | Eastern Oromo | us, Oromo's keys, ’ key | LTR | —¹² | — | — |
| `luz` | `luz` | Southern Luri | ir, Persian's keys, ة ە ݖ ۿ keys in place of ث ذ ظ ض + long-press ۊ ۋ ۏ ڤ ڍ ڌ ڲ ݩ ھ ٛ | **RTL** | —¹² | — | — |
| `nau` | `nau` | Nauruan Dorerin Naoero | us + long-press â ñ | LTR | —¹² | — | — |
| `mel` | `mel` | Central Melanau | us, Malay's keys | LTR | —¹² | — | — |
| `msi` | `msi` | Sabah Malay | us, Malay's keys | LTR | —¹² | — | — |
| `gyn` | `gyn` | Guyanese Creole Creolese | us | LTR | —¹² | — | — |
| `prk` | `prk` | Parauk Lox Vax | us + long-press á ā é ē í ī ó ō ú ū first, : key | LTR | —¹² | — | — |
| `gay` | `gay` | Gayo | id, Indonesian's keys + long-press é è ö first | LTR | —¹² | — | — |
| `ijc` | `ijc` | Izon Ịzọn | us, Igbo's keys + long-press ẹ and the tones á à é è í ì ó ò ú ù | LTR | —¹² | — | — |
| `bgx` | `bgx` | Balkan Gagauz Turkish Rumelice | tr, Turkish's keys | LTR | —¹² | — | — |
| `lrl` | `lrl` | Lari اچمی | ir, Persian's keys | **RTL** | —¹² | — | — |
| `btz` | `btz` | Batak Alas-Kluet | id, Indonesian's keys | LTR | —¹² | — | — |
| `nut` | `nut` | Nung Nùng | vn, Vietnamese's keys | LTR | —¹² | — | — |
| `plk` | `plk` | Kohistani Shina ݜݨیاٗ کستِین٘و | pk, Shina's keys + long-press ڦ ڱ ٗ first | **RTL** | —¹² | — | — |
| `fay` | `fay` | Kuhmareyi کوهمَره‌ای (Southwestern Fars) | ir, Persian's keys + long-press ڌ ۊ ۆ ۉ ٱ ێ ؽ ݩ ٛ first | **RTL** | —¹² | — | — |
| `wne` | `wne` | Wanetsi وڼېڅي | af · ps, Pashto's keys + long-press ۀ ں first | **RTL** | —¹² | — | — |
| `gdq` | `gdq` | Mehri مهريّت | ara, Arabic's keys | **RTL** | —¹² | — | — |
| `tks` | `tks` | Takestani تاتی | ir, Persian's keys | **RTL** | —¹² | — | — |
| `bgp` | `bgp` | Eastern Balochi بلوچی | pk, Balochi's keys | **RTL** | —¹² | — | — |
| `psh` | `psh` | Southwestern Pashayi | Southeastern Pashayi's keys (Keyman's pashai) | **RTL** | —¹² | — | — |
| `cja` | `cja` | Western Cham ꨌꩌ ꨚꨭꩉ (Cham script) | Eastern Cham's keys (Keyman's sil_cham_phonetic) | LTR | —¹² | — | — |
| `cja-latn` | `cja` | Western Cham Cam pur (Latin letters) | us + long-press â ă first | LTR | —¹² | — | — |
| `mmr` | `mmr` | Xong Dut Xongb | us | LTR | —¹² | — | — |
| `wes` | `wes` | Cameroon Pidgin Kamtok | us | LTR | —¹² | — | — |
| `bah` | `bah` | Bahamian Creole Bahamian | us | LTR | —¹² | — | — |
| `trf` | `trf` | Trinidadian Creole | us | LTR | —¹² | — | — |
| `sxu` | `sxu` | Upper Saxon Obersächsisch | de, German's keys | LTR | —¹² | — | — |
| `bxg` | `bxg` | Bangala Ngala | us, Lingala's keys + long-press á ɓ first | LTR | —¹² | — | — |
| `anw` | `anw` | Anaang Anaañ | us + long-press ñ ö ü first | LTR | —¹² | — | — |
| `haq` | `haq` | Ha Igiha | us, ' key | LTR | —¹² | — | — |
| `bmm` | `bmm` | Northern Betsimisaraka Malagasy Betsimisaraka Avaratra | us, Malagasy's keys + long-press n̈ ỳ à ê ì ï first, ' key | LTR | —¹² | — | — |
| `bzc` | `bzc` | Southern Betsimisaraka Malagasy Betsimisaraka Atsimo | us, Malagasy's keys + long-press à é ỳ ì first, ' key | LTR | —¹² | — | — |
| `syr` | `syr` | Syriac | sy · syc | **RTL** | **Full** (syr)⁷ | — | — |
| `ber` | `ber` | Tamazight | ma · tifinagh | LTR | **Full** (ber)⁷ | — | — |
| `cop` | `cop` | Coptic Ⲙⲉⲧⲣⲉⲙⲛ̀ⲭⲏⲙⲓ (Bohairic) | eg · cop, a jinkim key (long-press the overline) | LTR | **Full** (cop)⁷ | — | — |
| `kab` | `kab` | Kabyle | us | LTR | **Full** (kab)⁷ | ✓ | — |
| `qu` | `qu` | Quechua | es | LTR | **Full** (qu)⁷ | ✓ | — |
| `gn` | `gn` | Guaraní | es + long-press á ã é ẽ í ĩ ó õ ú ũ ý ỹ g̃, ' key | LTR | **Full** (gn)⁷ | ✓ | — |
| `ay` | `ay` | Aymara | es | LTR | **Full** (ay)⁷ | ✓ | — |
| `sw` | `sw` | Swahili | us | LTR | **Full** (sw)⁷ | ✓ | — |
| `ms` | `ms` | Malay | us | LTR | **Full** (ms)⁷ | ✓ | — |
| `so` | `so` | Somali | us | LTR | **Full** (so)⁷ | ✓ | — |
| `zu` | `zu` | Zulu | us | LTR | **Full** (zu)⁷ | ✓ | — |
| `xh` | `xh` | Xhosa | us | LTR | **Full** (xh)⁷ | ✓ | — |
| `af` | `af` | Afrikaans | us | LTR | **Full** (af)⁷ | ✓ | — |
| `jv` | `jv` | Javanese | us | LTR | **Full** (jv)⁷ | ✓ | — |
| `su` | `su` | Sundanese | us | LTR | **Full** (su)⁷ | ✓ | — |
| `om` | `om` | Oromo | us, ' key | LTR | **Full** (om)⁷ | ✓ | — |
| `ceb` | `ceb` | Cebuano | es | LTR | **Full** (ceb)⁷ | ✓ | — |
| `ha` | `ha` | Hausa | us + long-press ɓ ɗ ƙ ƴ | LTR | **Full** (ha)⁷ | ✓ | — |
| `yo` | `yo` | Yoruba | us + long-press dot/tone | LTR | **Full** (yo)⁷ | ✓ | — |
| `ig` | `ig` | Igbo | us + long-press ị ọ ụ ṅ | LTR | **Full** (ig)⁷ | ✓ | — |
| `uz` | `uz` | Uzbek | us + long-press oʻ gʻ | LTR | **Full** (uz)⁷ | ✓ | — |
| `tk` | `tk` | Turkmen | us + long-press ä ç ž ň ö ş ü ý | LTR | **Full** (tk)⁷ | ✓ | — |
| `mr` | `mr` | Marathi | in · marathi | LTR | **Full** (mr)³ | — | — |
| `kok` | `kok` | Konkani कोंकणी | in · marathi | LTR | **Full** (kok)⁶ | — | — |
| `ne` | `ne` | Nepali | np | LTR | **Full** (ne)⁶ | — | — |
| `dty` | `dty` | Dotyali डोटेली | np | LTR | **Full** (dty)⁶ | — | — |
| `new` | `new` | Newari नेपाल भाषा | np | LTR | **Full** (new)⁶ | — | — |
| `bho` | `bho` | Bhojpuri भोजपुरी | in | LTR | **Full** (bho)⁶ | — | — |
| `mai` | `mai` | Maithili मैथिली | in | LTR | **Full** (mai)⁶ | — | — |
| `anp` | `anp` | Angika अंगिका | in | LTR | **Full** (anp)⁶ | — | — |
| `sa` | `sa` | Sanskrit संस्कृतम् | in + long-press ऽ ॐ | LTR | **Full** (sa)⁶ | — | — |
| `awa` | `awa` | Awadhi अवधी | in | LTR | **Full** (awa)⁶ | — | — |
| `as` | `as` | Assamese | in · ben (+ ৰ ৱ, ৎ ঃ long-press) | LTR | **Full** (as)⁷ | — | — |
| `bo` | `bo` | Tibetan བོད་ཡིག | cn · tib | LTR | **Full** (bo)⁷ | — | — |
| `dv` | `dv` | Dhivehi ދިވެހި | mv | RTL | **Full** (dv)⁷ | — | — |
| `sat` | `sat` | Santali ᱥᱟᱱᱛᱟᱲᱤ | in · sat | LTR | **Full** (sat)⁶ | — | — |
| `cy` | `cy` | Welsh Cymraeg | us + long-press ŵ ŷ â ê î ô û | LTR | **Full** (cy)⁷ | ✓ | — |
| `gd` | `gd` | Scottish Gaelic Gàidhlig | us | LTR | **Full** (gd)⁷ | ✓ | — |
| `eu` | `eu` | Basque Euskara | es | LTR | **Full** (eu)⁷ | ✓ | — |
| `gl` | `gl` | Galician Galego | es | LTR | **Full** (gl)⁷ | ✓ | — |
| `oc` | `oc` | Occitan | us + long-press ç à á è é í ï ò ó ú ü | LTR | **Full** (oc)⁷ | ✓ | — |
| `br` | `br` | Breton Brezhoneg | us + long-press ñ ç â ê î ô û ù | LTR | **Full** (br)⁷ | ✓ | — |
| `co` | `co` | Corsican Corsu | us | LTR | **Full** (co)⁷ | ✓ | — |
| `lb` | `lb` | Luxembourgish Lëtzebuergesch | us + long-press ä ë é ï ö ü | LTR | **Full** (lb)⁷ | ✓ | — |
| `rm` | `rm` | Romansh Rumantsch | us | LTR | **Full** (rm)⁷ | ✓ | — |
| `fy` | `fy` | Frisian Frysk | us + long-press â ê ë î ï ô û ú | LTR | **Full** (fy)⁷ | ✓ | — |
| `tt` | `tt` | Tatar Татарча | ru · tt | LTR | **Full** (tt)⁷ | — | — |
| `ba` | `ba` | Bashkir Башҡортса | ru · bak | LTR | **Full** (ba)⁷ | — | — |
| `os` | `os` | Ossetian Ирон | ru · os_winkeys | LTR | **Full** (os)⁷ | — | — |
| `udm` | `udm` | Udmurt Удмурт | ru · udm | LTR | **Full** (udm)⁷ | — | — |
| `wo` | `wo` | Wolof | us + long-press ñ ŋ ë ó | LTR | **Full** (wo)⁷ | ✓ | — |
| `ln` | `ln` | Lingala Lingála | us + long-press ɛ ɔ | LTR | **Full** (ln)⁷ | ✓ | — |
| `rw` | `rw` | Kinyarwanda | us, ' key | LTR | **Full** (rw)⁷ | ✓ | — |
| `rn` | `rn` | Kirundi | us, ' key | LTR | **Full** (rn)⁷ | ✓ | — |
| `sn` | `sn` | Shona chiShona | us | LTR | **Full** (sn)⁷ | ✓ | — |
| `ny` | `ny` | Chichewa | us + long-press ŵ | LTR | **Full** (ny)⁷ | ✓ | — |
| `mg` | `mg` | Malagasy | us + long-press ñ ô à ì, ' key | LTR | **Full** (mg)⁷ | ✓ | — |
| `st` | `st` | Sesotho | us | LTR | **Full** (st)⁷ | ✓ | — |
| `tn` | `tn` | Setswana | us + long-press š | LTR | **Full** (tn)⁷ | ✓ | — |
| `nso` | `nso` | Sepedi | us + long-press š ê ô | LTR | **Full** (nso)⁷ | ✓ | — |
| `lg` | `lg` | Luganda | us + long-press ŋ ɲ | LTR | **Full** (lg)⁷ | ✓ | — |
| `ak` | `ak` | Akan | us + long-press ɛ ɔ | LTR | **Full** (ak)⁷ | ✓ | — |
| `ee` | `ee` | Ewe Eʋegbe | us + long-press ɖ ɛ ƒ ɣ ɔ ʋ ŋ | LTR | **Full** (ee)⁷ | ✓ | — |
| `bm` | `bm` | Bambara Bamanankan | us + long-press ɛ ɔ ɲ ŋ | LTR | **Full** (bm)⁷ | ✓ | — |
| `ff` | `ff` | Fula Fulfulde | us + long-press ɓ ɗ ƴ ŋ ñ ɲ | LTR | **Full** (ff)⁷ | ✓ | — |
| `ts` | `ts` | Tsonga Xitsonga | us | LTR | **Full** (ts)⁷ | ✓ | — |
| `ve` | `ve` | Venda Tshivenḓa | us + long-press ḓ ḽ ṋ ṱ | LTR | **Full** (ve)⁷ | ✓ | — |
| `ss` | `ss` | Swati siSwati | us | LTR | **Full** (ss)⁷ | ✓ | — |
| `nr` | `nr` | Ndebele isiNdebele | us | LTR | **Full** (nr)⁷ | ✓ | — |
| `mi` | `mi` | Māori | us + long-press ā ē ī ō ū | LTR | **Full** (mi)⁷ | ✓ | — |
| `haw` | `haw` | Hawaiian ʻŌlelo Hawaiʻi | us + key ʻ + long-press ā ē ī ō ū | LTR | **Full** (haw)⁷ | ✓ | — |
| `sm` | `sm` | Samoan Gagana Sāmoa | us + key ʻ + long-press ā ē ī ō ū | LTR | **Full** (sm)⁷ | ✓ | — |
| `to` | `to` | Tongan Lea faka-Tonga | us + key ʻ + long-press ā ē ī ō ū | LTR | **Full** (to)⁷ | ✓ | — |
| `fj` | `fj` | Fijian Vosa Vakaviti | us + long-press ā ē ī ō ū | LTR | **Full** (fj)⁷ | ✓ | — |
| `ty` | `ty` | Tahitian Reo Tahiti | us + key ʻ + long-press ā ē ī ō ū | LTR | **Full** (ty)⁷ | ✓ | — |
| `ht` | `ht` | Haitian Creole Kreyòl | us | LTR | **Full** (ht)⁷ | ✓ | — |
| `nah` | `nah` | Nahuatl Nāhuatl | us + long-press ā ē ī ō | LTR | **Full** (nah)¹⁷ | ✓ | — |
| `kl` | `kl` | Greenlandic Kalaallisut | us | LTR | **Full** (kl)⁷ | ✓ | — |
| `chr` | `chr` | Cherokee ᏣᎳᎩ | us · chr | LTR | — | — | — |
| `iu` | `iu` | Inuktitut ᐃᓄᒃᑎᑐᑦ | ca · ike | LTR | **Full** (iu)⁷ | — | — |
| `mni` | `mni` | Meitei ꯃꯤꯇꯩ ꯂꯣꯟ | in · mni | LTR | **Full** (mni)⁶ | — | — |
| `mni-beng` | `mni-Beng` | Meitei মণিপুরী (Bengali script) | in · ben + long-press ৱ ৎ ঃ | LTR | **Full** (mni-Beng)⁷ | — | — |
| `dz` | `dz` | Dzongkha རྫོང་ཁ | bt (+ ་ key) | LTR | **Full** (dz)⁷ | — | — |
| `cn-pinyin` | `zh-Hans` | Chinese 中文 (拼音) | — | LTR | IME | — | **Pinyin** (CC-CEDICT) |
| `tw-zhuyin` | `zh-Hant` | Chinese 中文 (注音) | — | LTR | IME | — | **Zhuyin** Bopomofo → Traditional (CC-CEDICT) |
| `yue-jyutping` | `yue` | Cantonese 粵語 (粵拼) | — | LTR | IME | — | **Jyutping** Latin → Traditional (CC-Canto) |
| `jp-romaji` | `ja` | Japanese 日本語 | — | LTR | IME | — | **Kana→Kanji** (mozc, connection-cost lattice) |
| `kr-2set` | `ko` | Korean 한국어 (두벌식) | — | LTR | IME | — | **Hangul** (algorithmic) |
| `am` | `am` | Amharic አማርኛ | — | LTR | **Full** (am)⁷ | — | **Ge'ez** (phonetic Latin→fidel, its words on the strip¹⁶ and the last syllable's homophones in its last slot; capitals on the Shift view for the ejectives ጠ ጨ ጰ ጸ and ዸ, the 5th order and the 6th (I: እ alone); ። ፣ keys) |
| `ti` | `ti` | Tigrinya ትግርኛ | — | LTR | **Full** (ti)⁷ | — | **Ge'ez** (shares the Amharic composer; its words on the strip¹⁶) |
| `gez` | `gez` | Ge'ez ግዕዝ | — | LTR | IME | — | **Ge'ez** (shares the Amharic composer) |
| `drs` | `drs` | Gedeo (Ge'ez script) | — | LTR | IME | — | **Ge'ez** (shares the Amharic composer; its ዸ as D) |
| `hdy` | `hdy` | Hadiyya (Ge'ez script) | — | LTR | IME | — | **Ge'ez** (shares the Amharic composer) |
| `ktb` | `ktb` | Kambaata (Ge'ez script) | — | LTR | IME | — | **Ge'ez** (shares the Amharic composer; its ኧ as A) |
| `stv` | `stv` | Silt'e (Ge'ez script) | — | LTR | IME | — | **Ge'ez** (shares the Amharic composer; its -wa forms ሏ ሟ ቧ…) |
| `sgw` | `sgw` | Sebat Bet Gurage ሰባት ቤት ጉራጌ | — | LTR | —¹⁹ | — | **Ge'ez** (shares the Amharic composer; ʷ and ʸ keys for its labialised bilabials ᎀ ᎄ ᎈ ᎌ and palatalised velars ⷀ ⷈ ⷐ ⷘ, in place of v and the hyphen¹⁵) |
| `vai` | `vai` | Vai ꕙꔤ | — | LTR | **Full** (vai)⁶ | — | **Translit** Latin → Vai syllables, as Keyman's athinkra_vai types them (ka ꕪ, ka~ ꕫ), its words on the strip¹¹; ɛ ɔ ~ keys, long-press ŋ þ ð ʒ ꘌ |
| `ii` | `ii` | Nuosu ꆈꌠꉙ (Yi) | — | LTR | **Full** (ii)⁶ ⁷ | — | **Translit** Yi pinyin → syllables, as Keyman's sil_yi types them (bit ꀖ), the syllables its letters begin on the strip¹¹; Space adds no space; ， 。 keys |
| `hi-abc` | `hi` | Hindi हिन्दी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the hi lexicon choosing |
| `bn-abc` | `bn` | Bengali বাংলা (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali, the bn lexicon choosing |
| `mr-abc` | `mr` | Marathi मराठी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the mr lexicon choosing |
| `gu-abc` | `gu` | Gujarati ગુજરાતી (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Gujarati, the gu lexicon choosing |
| `pa-abc` | `pa` | Punjabi ਪੰਜਾਬੀ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Gurmukhi, the pa lexicon choosing |
| `ta-abc` | `ta` | Tamil தமிழ் (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Tamil, the ta lexicon choosing |
| `te-abc` | `te` | Telugu తెలుగు (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Telugu, the te lexicon choosing |
| `kn-abc` | `kn` | Kannada ಕನ್ನಡ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Kannada, the kn lexicon choosing |
| `ml-abc` | `ml` | Malayalam മലയാളം (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Malayalam, the ml lexicon choosing |
| `ur-abc` | `ur` | Urdu اردو (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the ur lexicon choosing |
| `fa-abc` | `fa` | Persian فارسی (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the fa lexicon choosing |
| `el-abc` | `el` | Greek Ελληνικά (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Greek, the el lexicon choosing |
| `hy-abc` | `hy` | Armenian Հայերեն (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Armenian, the hy lexicon choosing |
| `as-abc` | `as` | Assamese অসমীয়া (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali script, the as lexicon choosing |
| `sd-abc` | `sd` | Sindhi سنڌي (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the sd lexicon choosing |
| `sd-deva-abc` | `sd-Deva` | Sindhi सिंधी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the sd-Deva lexicon choosing |
| `si-abc` | `si` | Sinhala සිංහල (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Sinhala, the si lexicon choosing |
| `ne-abc` | `ne` | Nepali नेपाली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the ne lexicon choosing |
| `dty-abc` | `dty` | Dotyali डोटेली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the dty lexicon choosing |
| `new-abc` | `new` | Newari नेपाल भाषा (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the new lexicon choosing |
| `anp-abc` | `anp` | Angika अंगिका (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the anp lexicon choosing |
| `or-abc` | `or` | Odia ଓଡ଼ିଆ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Odia, the or lexicon choosing |
| `ps-abc` | `ps` | Pashto پښتو (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the ps lexicon choosing |
| `mn-abc` | `mn` | Mongolian Монгол (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Cyrillic, the mn lexicon choosing |
| `bho-abc` | `bho` | Bhojpuri भोजपुरी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the bho lexicon choosing |
| `mai-abc` | `mai` | Maithili मैथिली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the mai lexicon choosing |
| `pnb-abc` | `pnb` | Western Punjabi پنجابی (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic (Shahmukhi), the pnb lexicon choosing |
| `sa-abc` | `sa` | Sanskrit संस्कृतम् (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the sa lexicon choosing |
| `sat-abc` | `sat` | Santali ᱥᱟᱱᱛᱟᱲᱤ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Ol Chiki, the sat lexicon choosing |
| `yi-abc` | `yi` | Yiddish ייִדיש (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Hebrew script, the yi lexicon choosing |
| `kok-abc` | `kok` | Konkani कोंकणी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the kok lexicon choosing |
| `awa-abc` | `awa` | Awadhi अवधी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the awa lexicon choosing |
| `tcy-abc` | `tcy` | Tulu ತುಳು (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Kannada script, the tcy lexicon choosing |
| `skr-abc` | `skr` | Saraiki سرائیکی (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic (Shahmukhi), the skr lexicon choosing |
| `ks-abc` | `ks` | Kashmiri کٲشُر (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the ks lexicon choosing |
| `mni-abc` | `mni` | Meitei ꯃꯤꯇꯩ ꯂꯣꯟ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Meetei Mayek, the mni lexicon choosing |
| `mni-beng-abc` | `mni-Beng` | Meitei মণিপুরী (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali script, the mni-Beng lexicon choosing |
| `brx-abc` | `brx` | Bodo बड़ो (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the brx lexicon choosing |
| `doi-abc` | `doi` | Dogri डोगरी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the doi lexicon choosing |
| `hne-abc` | `hne` | Chhattisgarhi छत्तीसगढ़ी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the hne lexicon choosing |
| `mag-abc` | `mag` | Magahi मगही (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the mag lexicon choosing |
| `brh-abc` | `brh` | Brahui براہوئی (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the brh lexicon choosing |
| `gbm-abc` | `gbm` | Garhwali गढ़वाली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the gbm lexicon choosing |
| `raj-abc` | `raj` | Rajasthani राजस्थानी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the raj lexicon choosing |
| `khw-abc` | `khw` | Khowar کھوار (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Perso-Arabic, the khw lexicon choosing |
| `wsg-abc` | `wsg` | Gondi గోండి (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Telugu script, the wsg lexicon choosing |
| `ahr-abc` | `ahr` | Ahirani अहिराणी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the ahr lexicon choosing |
| `bfy-abc` | `bfy` | Bagheli बघेली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the bfy lexicon choosing |
| `bgq-abc` | `bgq` | Bagri बागड़ी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the bgq lexicon choosing |
| `bns-abc` | `bns` | Bundeli (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the bns lexicon choosing |
| `hlb-abc` | `hlb` | Halbi (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the hlb lexicon choosing |
| `kfq-abc` | `kfq` | Korku (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the kfq lexicon choosing |
| `kfy-abc` | `kfy` | Kumaoni (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the kfy lexicon choosing |
| `kru-abc` | `kru` | Kurukh (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the kru lexicon choosing |
| `mjl-abc` | `mjl` | Mandeali मंडयाली (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the mjl lexicon choosing |
| `noe-abc` | `noe` | Nimadi (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the noe lexicon choosing |
| `sjp-abc` | `sjp` | Surjapuri सुरजापुरी (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Devanagari, the sjp lexicon choosing |
| `rkt-abc` | `rkt` | Rangpuri (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali script, the rkt lexicon choosing |
| `bpy-abc` | `bpy` | Bishnupriya Manipuri বিষ্ণুপ্রিয়া মণিপুরী (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali script, the bpy lexicon choosing |
| `grt-beng-abc` | `grt-Beng` | Garo গারো (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Bengali script, the grt-Beng lexicon choosing |
| `lo-abc` | `lo` | Lao ລາວ (abc) | — | LTR | IME | — | **Translit**⁴ Latin → Lao, the lo lexicon choosing; vowels before their consonant, tones untyped |
| `emoji` | `emoji` | Emoji picker | — | — | — | — | Unicode 16 — categories, search, skin-tone, recents |
| `numeric` | — (ki-osk) | Numeric keypad | — | — | — | — | — |

## Notes

Models learn from Tatoeba's sentences (CC BY 2.0 FR) unless a note names
other text. `NOTICES.md` gives every source's notice, and each pack's
manifest its own sources and licences.

1. Swipe and autocorrect take their candidates from the lexicon. Swipe is
   on for Latin-script layouts with a model.
2. Languages written without spaces between words (Thai, Lao, Khmer,
   Burmese and others) are cut into words with a word list
   (`wordbreak/<lang>.txt`), and a word from the strip is typed with no
   space after it.
3. Learns from the Dakshina dataset's Wikipedia text (CC BY-SA 4.0,
   share-alike; `scripts/fetch-dakshina.sh`), beside Tatoeba's sentences
   for Hindi, Bengali and Marathi.
4. Types the US keys' Latin letters into the language's composer. Its
   table (`translit/<lang>.txt`) gives every way each letter or group may
   be written, at a cost; the lexicon keeps the readings that are words,
   ranked by the n-grams after the word before. The strip shows the two
   likeliest and the letters as typed; Space takes the first. English
   words the language writes in its script (`translit/<lang>.english.txt`,
   from CMUdict) are read as English spells them.
5. Hindi typed in Latin letters: the US keys, with a model of Hindi's text
   respelled as people romanize it (the Dakshina dataset's romanization
   lexicons; `scripts/build-hinglish.py`).
6. Learns from the language's own Wikipedia or Wikimedia Incubator wiki
   (CC BY-SA 4.0, share-alike; `scripts/fetch-wikipedia.sh`).
7. Learns from web text: FineWeb-2's (ODC-By 1.0, subject to Common
   Crawl's Terms of Use; `scripts/fetch-fineweb.sh`, its files pinned by
   sha256), English's from FineWeb's, a few with GlotCC's too
   (`scripts/fetch-glotcc.sh`). Only documents that read as the language
   are kept (`scripts/fineweb-text.py`).
8. Learns from MADLAD-400's web text (CC BY 4.0, subject to Common
   Crawl's Terms of Use; `scripts/fetch-madlad.sh`).
9. Its letters are CLDR's exemplar characters (Unicode License v3;
   `scripts/build-exemplar-layouts.py`).
10. A Keyman touch keyboard (MIT; `scripts/build-keyman-layouts.py`).
11. Types Latin letters into the transliteration composer, as the
    language's Keyman keyboard types each syllable (athinkra_vai, sil_yi;
    MIT): the table is made by running that keyboard's rules
    (`scripts/build-keyman-composers.py`).
12. Another language's keys under this language's name, for the same
    letters (`scripts/build-derived-layouts.py`).
13. Learns from the African Storybook's stories under CC BY 3.0 or 4.0
    (`scripts/fetch-storybooks.sh`).
14. Learns from SMOL's translations (Google Research, CC BY 4.0;
    `scripts/fetch-smol.sh`).
15. Amharic's keys and Ge'ez composer, with ʷ and ʸ keys for its
    labialised and palatalised syllables in place of v and the hyphen.
16. The Ge'ez composer offers the model's words that the syllables typed
    begin, ranked by the n-grams after the words before.
17. Learns from StoryWeaver's stories (Pratham Books, CC BY 4.0;
    `scripts/fetch-storyweaver.sh`, the stories listed in
    `scripts/storyweaver-stories.tsv`).
18. Learns from eBible.org's Bibles, each under its own copyright and
    CC BY-SA 4.0 (share-alike), one New Testament CC BY 4.0
    (`scripts/fetch-ebible.sh`).
19. No document from bible.is, whose terms allow only personal,
    non-commercial use, is read for any language
    (`scripts/fineweb-text.py`). Without it, a language marked `—` has too
    little text for a model.

## Fonts

Keycaps are drawn with DejaVu Sans (Latin, Greek, Cyrillic, core Arabic).
Other scripts use a Noto Sans face, loaded the first time a layout that
needs it is shown, chosen by the layout's `font_script` (or, for the CJK
candidate bar, its composer):

| `font_script` | Face | Layouts |
|---|---|---|
| `cjk` | a glyf Han/Kana/Hangul face (wqy-zenhei, Droid, …) | the 5 CJK IMEs |
| `thai` | Noto Sans Thai | `th nod-thai tts kxm sou` |
| `arabic` | Noto Sans Arabic | `ur ps sd ug` and 43 more, Southern Luri's (`luz`), Kuhmareyi's (`fay`), Western Balochi's (`bgn`: ہ ے), Gilaki's (`glk`: ۊ) and Maba's (`mde`: ٛ ݦ ݧ) among them, whose letters DejaVu Sans lacks (ar/he/fa use DejaVu) |
| `devanagari`…`myanmar` | `NotoSans<Script>-Regular.ttf` | the Indic and Southeast Asian layouts |
| `syriac` | Noto Sans Syriac | `syr cld` (RTL) |
| `tifinagh` | Noto Sans Tifinagh | `ber` |
| `ethiopic` | Noto Sans Ethiopic | `am ti gez drs hdy ktb stv sgw` (Ge'ez fidel preedit) |
| `tibetan` | Noto Sans Tibetan | `bo dz adx khg` (stacking via shaping) |
| `thaana` | Noto Sans Thaana | `dv` (RTL) |
| `olchiki` | Noto Sans Ol Chiki | `sat` |
| `cherokee` | Noto Sans Cherokee | `chr` (syllabary) |
| `canadian_aboriginal` | Noto Sans Canadian Aboriginal | `iu ojb` (UCAS syllabics) |
| `meetei_mayek` | Noto Sans Meetei Mayek | `mni` (syllabary) |
| `coptic` | Noto Sans Coptic | `cop` |
| `chakma` `hanifi_rohingya` `tai_viet` `kayah_li` `lisu` `lepcha` `saurashtra` `bamum` `cham` `tai_le` `new_tai_lue` `osage` | Noto Sans Chakma, Hanifi Rohingya, Tai Viet, Kayah Li, Lisu, Lepcha, Saurashtra, Bamum, Cham, Tai Le, New Tai Lue, Osage | `ccp rhg blt kyu lis lep saz bax cjm tdd khb osa` (Keyman's; `kjg` draws with Lao's), and `cja`, Western Cham's on Eastern Cham's keys |
| `vai` `yi` | Noto Sans Vai, Noto Sans Yi | `vai ii` (the composer's syllables on the strip and the preedit) |
| `tai_tham` | Noto Sans Tai Tham | `nod` (Keyman's) |
| `syloti_nagri` | Noto Sans Syloti Nagri | `syl-sylo` (Keyman's) |
| `cyrillic` | Noto Sans | `cu` (its Cyrillic Extended-B letters, ꙁ ꙃ ꙋ, which DejaVu Sans lacks) |
| `latin` | Noto Sans | `und-fonipa` (the IPA's phonetic letters DejaVu Sans lacks: ᶒ ᵲ, Latin Extended-F's 𐞥), `lhu` (Lahu's tone letter ꞈ) |

Without the face, those keycaps render as tofu; ki-osk-wayland's
`DEPLOY.md` lists the packages. A layout with no `font_script` holds only
what DejaVu Sans draws (`crates/osk-data/tests/dejavu-sans.txt`), as
`tests/layouts.rs` checks.

## Choosing languages

A keyboard's languages are the packs it is given:

- a kiosk: ki-osk-wayland's `make dist-data PACKS="en de emoji"`, or the
  all-languages bundle (`ki-osk-lang-X.Y.Z.tar.xz`);
- Android: ki-osk-android's `PACKS="en de emoji" ./build.sh`, or its
  settings' screen of packs.

`emoji` is the picker and its search; `offensive` is needed only by
`--filter-offensive`.
