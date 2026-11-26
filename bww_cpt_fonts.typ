#import "@preview/touying:0.8.0": *
#import themes.metropolis: *
#import "@preview/numbly:0.1.0": numbly
#import "@preview/rubby:0.10.2": get-ruby

#let ruby = get-ruby(
  size: 0.5em,         // Ruby font size
  dy: 0pt,             // Vertical offset of the ruby
  pos: top,            // Ruby position (top or bottom)
  alignment: "center", // Ruby alignment ("center", "start", "between", "around")
  delimiter: "|",      // The delimiter between words
  auto-spacing: true,  // Automatically add necessary space around words
)

#set text(
  font: "Fira Sans",
  weight: "light",
  size: 20pt,
)
#show raw: set text(font: "FiraCode Nerd Font Mono")

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  // catppuccin latte
  config-colors(
    primary: rgb("#dc8a78"),
    primary-light: rgb("#dc8a78"),
    secondary: rgb("#dd7878"),
    neutral-lightest: rgb("#eff1f5"),
    neutral-dark: rgb("#5c5f77"),
    neutral-darkest: rgb("#4c4f69"),
  ),
  // align: horizon,
  // config-common(handout: true),
  config-info(
    title: [The weird and wonderful world of CJK fonts],
    subtitle: [\@Brooklyn Web Workers],
    author: [Kei Tang],
    date: datetime.today(),
    institution: [Recurse Center],
    // contact: [contact\@mail.com],
    logo: emoji.octopus,
  ),
  config-common(new-section-slide-fn: none)
)

#set heading(numbering: numbly("{1}.", default: "1.1"))

#title-slide()

= Intro

#focus-slide[
  Let's first look at some CJK-related computer errors
]

== Encoding errors

#block(width: 700pt, height: 280pt, stroke: 0pt + gray)[
  #place(left + horizon, dx: 0pt, dy: -100pt)[
    #image("imgs/npt/cjk_encoding_error_1_cropped.png", width: 600pt)
  ]
  #place(left + horizon, dx: 0pt, dy: 0pt)[
    #image("imgs/npt/cjk_encoding_error_2_cropped.png", width: 600pt)
  ]
  #place(left + horizon, dx: 0pt, dy: 100pt)[
    #image("imgs/npt/cjk_encoding_error_3_cropped.png", width: 700pt)
  ]
]

#text(size: 0.8em)[Cause: Reading UTF-8 as GBK/Reading GBK as UTF-8/Read GBK as UTF-8, save and read again as GBK. Recreated using VSCode.]

== Font errors

#block(width: 700pt, height: 280pt, stroke: 0pt + gray)[
  #place(left + horizon, dx: 0pt, dy: 0pt)[
    #image("imgs/npt/cjk_square.jpg", width: 420pt)
  ]
  #place(right + horizon, dx: 0pt, dy: 0pt)[
    #image("imgs/npt/cjk_missing.png", width: 250pt)
  ]
]

#text(size: 0.8em)[Cause: Missing CJK font on Linux/Using Japanese font for Chinese text, which leads to missing characters]


== What are those?

Once upon a time, those errors were much more common.

Now you may also encounter them from time to time.

They are display errors for *CJK characters*:

#v(1em)

#block(fill: rgb(223, 142, 29, 40), inset: 12pt, radius: 6pt)[
  #align(horizon)[
    / CJK characters: Graphemes used in the *Chinese, Japanese, and Korean* writing systems, which each include Chinese characters (#text(font: "Noto Sans CJK SC")[汉字]/#text(font: "Noto Sans CJK TC")[漢字]).
  ]
]


== A bit of personal context


#cols(columns: (2fr, 1fr), gutter: 1em, lazy-layout: true)[
  #block[

    Why am I particularly familiar with them?

    - My native language is _(Simplified) Chinese_ #text(font: "Noto Sans CJK SC")[简体中文]
    - I also read/write in _Traditional Chinese_ #text(font: "Noto Sans CJK TC")[正體中文] and _Japanese_ #text(font: "Noto Sans CJK JP")[日本語]
    - I want text from all those languages display correctly and beautifully:
      - on Linux systems and e-readers
      - on my personal website
      - on graphics software (eg. Illustrator)
      - ...
  ]
]

= The different language variants

#focus-slide[
  Why are CJK fonts so complex (and sometimes annoying)?
]

== A bit of regional history

Before the 20th century, almost all regions in eastern Asia use _Traditional_ Chinese characters. In the 20th century, different governments made different changes to the writing system#footnote[Mostly to boost public literacy, but sometimes with political motives.].
- *(Mainland) China*: In the 1950s, Simplified Chinese is legally standardized, outlawing the old Traditional characters#footnote[The same simplified character set is also the standard in Singapore and Malaysia.]. Another attempt of further simplification failed in the 1980s.
- *Taiwan*: Traditional Chinese remains the standard.
- *Hong Kong/Macao*: Traditional Chinese remains popular, but with style differences.
- *Japan*: In 1946 and 1981, government published a limited set of standard Chinese characters, some of them are simplified.
- *Korea*: Since 1970s, Chinese characters are not part of the education, and rarely used in daily life.

== CJK regional variants

#align(center)[
  #image("imgs/npt/cjk_variants.png", width: 600pt)
]

== Road to a unified character set

#cols(columns: (5fr, 4fr), gutter: 0em, lazy-layout: true)[
In the early days of computing, _different encoding standards_ were proposed, making it very hard to share documents (and leading to the chaotic encoding errors).

- During the formation of the Unicode standard, *Han unification* was adopted. Different regional glyphs are generally considered to be the same "grapheme", and assigned to a single unicode character#footnote[However many characters were not unified due to compatibility reasons, and it's complicated].
- So, it's now _the font's_ job to display those different regional variants!
][
  #image("imgs/npt/cjk_unicode.svg", width: 350pt)
]

= Fonts

== CJK font basics

#cols(columns: (5fr, 4fr), gutter: 0em, lazy-layout: true)[
  Similar to English, there are several main typeface styles:

  #v(0.5em)

  - Sans-serif: #text(font: "Noto Sans CJK SC")[#ruby[Simplified][黑体]]/#text(font: "Noto Sans CJK TC")[#ruby[Traditional][黑體]]/#text(font: "Noto Sans CJK JP")[#ruby[Japanese][ゴシック体]] ("Gothic" or "Black")
  - #text(font: "Noto Serif")[Serif]: #text(font: "Noto Serif CJK SC")[宋体]/#text(font: "Noto Serif CJK TC")[明體]/#text(font: "Noto Serif CJK JP")[明朝体] ("Song" or "Min")
  - #text(font: "Z003")[Script/Handwritten]: #text(font: "LXGW WenKai")[楷体]/#text(font: "Iansui")[楷體] ("Kai")

  _Source Han Sans/Serif CJK_#footnote[Also called Noto Sans/Serif CJK. The font was developed collaboratively by Adobe and Google, and both sides call it differently.] are the most popular open source CJK fonts, and they provide all regional variants.

  *End of story??*
][
  #image("imgs/npt/source_han_variants.png", width: 350pt)
]

== The unfortunate reality

- Most fonts only support one language variant
#pause
- Most systems do not have fonts for all the different variants installed
#pause
- Most websites either:
  - Does not specify font (and use the system default):
  ```css
  font-family: sans-serif;
  ```
  - Or use extensive fallbacks:
  ```css
  font-family: "PingFang SC","Heiti SC","Microsoft Yahei",simsun,sans-serif;
  ```
#pause

As a result:

- Using software or browsing websites in a different CJK language variant is often broken or ugly (or both)
- It's hard to control how CJK content is displayed as a developer

= Challenges

#focus-slide[
  But, why???
]

== There are just so many characters

- The latest Unicode standard (18.0) has *101,997* CJK characters.
- And we have multiple glyphs per character (due to Han unification), so the glyph number is much larger.
  - Fortunately most of them is not really used. Source Han Serif CJK contains *65,535* glyphs, which is a small subset#footnote[The number is also TrueType's limit, $2^16 - 1$].
- Designing and building a font for so many glyphs is a lot of work.
#pause
#v(1em)
Also,
- The file size for all region variants of Source Han Serif CJK is *over 100MB*.
- Imagine bundling it in your website `(=_=)`
  - Workaround: `woff` supports splitting font files by Unicode range, which can be used to allow webpages to only fetch the needed parts of the font.

== Different languages require different design choices

Blindly transfering a font design to a different CJK language usually will not result in a good looking font.

#figure(
  image("imgs/npt/mincho_compare1.jpg", width: 550pt),
  caption: [
    Example: Well designed Chinese and Japanese Serif fonts
  ],
  numbering: none
)

== Case study: Serif fonts in Chinese and Japanese

#slide(composer: (1fr, auto))[
  - Characters in Japanese fonts have thinner and softer lines
  - Characters in Chinese fonts have a more "square" shape
  - *The difference is for readability*:
    - Chinese text is all characters, requiring a clean and stable visual layout
    - Japanese text is _Kanji_ (Chinese characters) mixed with _Kana_, a more "flowy" design makes reading easier
][
  #image("imgs/npt/mincho_compare2.jpg", width: 400pt)

  #image("imgs/npt/mincho_compare4.jpg", width: 400pt)
]

== Many more factors in CJK font design

The design choices are context-dependent:

- Vertical or horizontal writing#footnote[Taiwan and Japan uses vertical writing in publications, although web content is almost exclusively horizontal.]
- Different density between Traditional and Simplified Chinese
- Print use or screen display use
- For Traditional Chinese, follow the Taiwanese government standard strictly, or use styles more common in public use#footnote[The government standard glyphs are controversial, and hardly followed outside textbooks. ]
- ...

== The CJK font scene is getting competitive

The landscape has come a long way:
- The default Chinese fonts bundled with older versions of Windows were terrible
- Stock Android use the _Noto/Source Han_ font series
- Since the 2020s, popular phone vendors in China have released their own fonts, which have become an important part of their branding and marketing: Apple, Huawei, Oppo, Xiaomi, Vivo...

#pause
But the scene is overwhelmingly dominated by (mainland) Chinese companies#footnote[Or companies targeting (mainland) Chinese demographic], and using Traditional Chinese correctly is becoming an important part of Taiwanese identity online#footnote[also somewhat true for Hong Kongers, although they focus more on the difference between Cantonese and Mandarin].
- In recent years, smaller teams in Taiwan and Hong Kong are designing new fonts for their regions: Justfont, kowloontype, etc.


= End

#focus-slide[
  That's all. Thank you for listening!
  #text(font: "Noto Sans CJK TC")[感謝聆聽]

  Find my other (completely unrelated) work at:\ https://kei.sbeam.dev/
]
