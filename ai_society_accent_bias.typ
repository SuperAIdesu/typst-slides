#import "@preview/touying:0.8.0": *
#import themes.metropolis: *
#import "@preview/numbly:0.1.0": numbly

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
    title: [Accent and Dialect Bias of AI],
    subtitle: [AI and Society Reading Group],
    author: [Kei Tang],
    date: datetime.today(),
    institution: [Recurse Center],
    // contact: [contact\@mail.com],
    logo: emoji.octopus,
  ),
  // config-common(new-section-slide-fn: none)
)

#set heading(numbering: numbly("{1}.", default: "1.1"))

#title-slide()

= Intro

== Motivation of this discussion topic

When I talk to people about my voice therapy project, a common question frequently appears: *Can it help with fixing accents?*

#pause
While for learning new languages (especially more minor ones), tools to reduce accents have its place, I view the categorization of "accent" for English problematic:

- English is now the de facto *Global Language*, with official status in countries across continents, and with many more speakers in other countries "unofficially"
- There is a lot of *dialect and accent variation* across speakers in different regions
- Historically, the categorization of non-Western English variants "accents", is linked with colonism and imperialism. In the US specifically, "accents" played an important role in *racism and discrimination against ethnic minorities*.#footnote[Barrett, R., Cramer, J., & McGowan, K. B. (2022). English with an accent: Language, ideology, and discrimination in the United States. Routledge.]

== AI is complicating this issue

#slide[
  #figure(
    image("imgs/accent/ai_accent_tutor.png", width: 450pt),
    caption: [AI accent tutor]
  )
]

#slide[
  #figure(
    image("imgs/accent/elevenlabs_accents.png", width: 400pt),
    caption: [AI synthetic voices with accents (Elevenlabs)]
  )
]

#slide[
  Audio AI is used in important contexts:

  #block(width: 700pt, height: 270pt, stroke: 0pt + gray)[
    #place(center + horizon, dx: -200pt, dy: 0pt)[
      #image("imgs/accent/granola.jpg", width: 300pt)
    ]
    #place(center + horizon, dx: 200pt, dy: -50pt)[
      #image("imgs/accent/ai_interviewer.jpg", width: 250pt)
    ]
  ]

  What's their behavior when encountering accents/dialects?
]

= Bias: The Phenomenology

== First, a definition

/ Accent: a way of _pronouncing_ a language that is distinctive to a country, area, social class, or individual.
/ Dialect: a broader linguistic concept, meaning a variety of language spoken by a particular group of people. Includes additional aspects like syntax, grammar and vocabulary.

#align(center)[
  *Accent #sym.subset Dialect*
]

== Dialect bias in LLMs

#slide[
  Researchers are studying dialect bias since the early days of LLMs#footnote[Hofmann, V., Kalluri, P.R., Jurafsky, D. et al. AI generates covertly racist decisions about people based on their dialect. Nature 633, 147–154 (2024). https://doi.org/10.1038/s41586-024-07856-5]:

  #figure(
    image("imgs/accent/nature_dialect_fig1.webp", width: 650pt),
    caption: [Probing for dialect bias]
  )
]

#slide[
  They have found *covert* bias against AAE (African American English) users, even after RLHF:

  #image("imgs/accent/nature_dialect_fig2.webp", width: 650pt)
]

== Accent bias in audio LMs

#slide[
  - Earlier work on accent bias mostly focused on _transcription accuracy_ across speaker groups.
  - Recent work uncovered accent bias in audio LMs, in high stakes scenarios like hiring and education#footnote[Srivastava, Aruna, et al. "The Cost of Sounding Different: Accent Bias in Audio Language Models." Proceedings of the 2026 Conference on Empirical Methods in Natural Language Processing. 2026.].
][
  #image("imgs/accent/accent_audio_fig1.png", width: 350pt)
]

#slide[

  - Lower content and delivery scores for speakers outside of US and UK.
  - Model ratings correlate negatively with acoustic distance from American English#footnote[This study has some messy results on synthetic audio with accents. I attribute those to poor synthetic voice qualities, see later slides.].
  - Transcription error is not the reason.

  #image("imgs/accent/accent_audio_fig2.png", width: 620pt)
]

= Tracing the Bias

== The role of tokenizers

This section follows a recent work "The Dialect Tax"#footnote[Elle. 2026. The Dialect Tax: Dialectal Biases Persist throughout the Language Modeling Pipeline. In Proceedings of the 2026 Conference on Empirical Methods in Natural Language Processing, pages 16184–16206, Budapest, Hungary. Association for Computational Linguistics.], which attempted to trace the source of dialect bias in LLMs:

- Earlier research suggests that tokenizers introduce bias across languages and dialects#footnote[Petrov, Aleksandar, et al. "Language model tokenizers introduce unfairness between languages." Advances in neural information processing systems 36 (2023): 36963-36990.].
  - "buildin'" might be tokenized as `["build", "in", "'"]`, whereas "building" might be represented by the single token `["building"]`
  - *Higher token length -> Lower performance*

== Removing the tokenizer difference

#slide[
  The author used a clever method to switch the models' tokenizers to a character-level one:

  - Performance gap between SAE and AAVE remain
  - Hidden states still contain decodable information of dialect
][
  #image("imgs/accent/tracing_fig3.png", width: 400pt)
]

== Disparities across the training pipeline

#slide(composer: (1fr, auto))[
  *Pre-training*: Dialect texts produce mismatched gradients

  - Same text in different dialects has larger mismatch than different texts all in SAE
  - Similar to a character level noise

  *Post-training*: Do Reward Models (RMs) prefer standard or dialects?

  - RM preference is unstable
][
  #image("imgs/accent/tracing_fig4.png", width: 350pt)
]

= The "Representation" Question

== How good is AI voice at mimicing accents?

A 2025 study evaluated the quality of AI voices from Speechify and Elevenlabs, across different accents#footnote[Shira Michel, Sufi Kaur, Sarah Elizabeth Gillespie, Jeffrey Gleason, Christo Wilson, and Avijit Ghosh. 2025. “It’s not a representation of me”: Examining Accent Bias and Digital Exclusion in Synthetic AI Voice Services. In Proceedings of the 2025 ACM Conference on Fairness, Accountability, and Transparency (FAccT '25)].

A quick summary of quantitative results on human perception of the AI voices:

- Speechify better replicates the accent, but the voice is less natural
- Elevenlabs's voice accent disagree with human perception, especially for Indian and African accents. But the voices tend to sound more natural.

But the qualitative interviews are more interesting!

== User's view on AI voice technology

Interview participants come from the 5 regional accent categories: Indian, British, American, African, Australian. The common themes:

- They noticed that American and British accents are overrepresented in voice technologies. Some felt the desire for AI voices that reflect their background. Regarding the existing AI voices with accent, some felt unrelatable and "being mocked".
- They reported challenges interacting with audio technologies due to accent.
- For voice cloning, most participants struggled to find a practical use case, and raised ethical concerns.

= Discussion

== Discussion topics

On bias:

- Is eliminating accent/dialect bias of AI possible?
- How do we even define an "unbiased" AI in all those contexts (hiring, academic, immigration, etc.)?
- Is it even a goal that _should_ be persued? Should we just restrict AI's use in high-stakes contexts??

On AI synthetic voices:

- Do you want AI voice to sound more natural and familiar, or you prefer a distinguishable or "robotic" voice? Will the answer be different depending on use case?
- What are your thoughts on the risks when technology can replicate the imperfect and "human" parts of our speech?
