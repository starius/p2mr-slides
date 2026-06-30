#set page(width: 16in, height: 9in, margin: 0pt)
#set text(font: "DejaVu Sans", size: 21pt)
#set par(leading: 0.67em)

#let bg = rgb("#eeeeee")
#let ink = rgb("#111111")
#let muted = rgb("#777777")
#let green = rgb("#74ff00")
#let cyan = rgb("#63f4ef")
#let yellow = rgb("#fff830")
#let orange = rgb("#ffb45c")
#let pink = rgb("#f08df2")
#let blue = rgb("#8bd8ff")
#let purple = rgb("#c7a6ff")

#let pill(fill, body) = box(
  fill: fill,
  stroke: 1.6pt + ink,
  radius: 2pt,
  inset: (x: 12pt, y: 6pt),
  body,
)

#let note(body) = box(
  fill: white,
  stroke: 1.2pt + rgb("#cccccc"),
  radius: 4pt,
  inset: 14pt,
  body,
)

#let header(title, subtitle: none) = [
  #text(size: 36pt, weight: "bold", title)
  #if subtitle != none [
    #h(12pt)
    #text(size: 19pt, fill: muted, subtitle)
  ]
]

#let slide(title, body, subtitle: none) = [
  #block(width: 100%, height: 100%, fill: bg, inset: (x: 34pt, y: 26pt))[
    #header(title, subtitle: subtitle)
    #v(16pt)
    #body
  ]
]

#let diagram(path, height: 5.45in) = image(path, width: 100%, height: height, fit: "contain")

#slide(
  [Taproot exposes an EC public key],
  [
    #diagram("diagrams/exposure.svg", height: 6.55in)
  ],
)

#pagebreak()

#slide(
  [P2MR protects EC pubkey with a hash],
  [
    #diagram("diagrams/p2mr.svg", height: 6.35in)
  ],
)

#pagebreak()

#slide(
  [Existing P2MR EC leaf spend (BIP-360)],
  [
    #diagram("diagrams/p2mr-current-witness.svg", height: 5.9in)
    #v(0.05in)
    #text(size: 17pt, fill: muted)[Depth-1 tree with an EC leaf and another leaf. 64-byte signature, no annex, no sighash byte.]
  ],
)

#pagebreak()

#slide(
  [New P2MR leaf shape],
  [
    #diagram("diagrams/recoverable-witness.svg", height: 6.05in)
  ],
)

#pagebreak()

#slide(
  [EC recovery in P2MR],
  [
    #diagram("diagrams/title.svg", height: 6.55in)
  ],
  subtitle: [Smaller witness for the frequent EC path],
)

#pagebreak()

#slide(
  [Recap: how to recover the EC key from the signature],
  [
    #diagram("diagrams/recovery-math.svg", height: 6.25in)
  ],
)

#pagebreak()

#slide(
  [Recoverable EC validation flow],
  [
    #diagram("diagrams/validation-flow.svg", height: 6.05in)
  ],
)

#pagebreak()

#slide(
  [Related-key attacks on Schnorr],
  [
    #diagram("diagrams/related-key.svg", height: 6.05in)
  ],
)

#pagebreak()

#slide(
  [Byte accounting],
  [
    #diagram("diagrams/byte-accounting.svg", height: 5.95in)
    #v(0.05in)
    #text(size: 17pt, fill: muted)[Depth-1 tree. With a sighash byte, add 1 byte to the signature element in both EC rows.]
  ],
)

#pagebreak()

#slide(
  [Batch validation tradeoff],
  [
    #diagram("diagrams/batch-validation.svg", height: 6.25in)
  ],
)

#pagebreak()

#slide(
  [Alternatives to P2MR in the same design space],
  [
    #diagram("diagrams/alternatives.svg", height: 6.05in)
  ],
)

#pagebreak()

#slide(
  [Takeaway],
  [
    #grid(
      columns: (0.78fr, 1fr),
      gutter: 0.28in,
      [
        #diagram("diagrams/takeaway.svg", height: 5.7in)
      ],
      [
        #v(0.2in)
        #note[
          P2MR already hides EC keys until a leaf is used.
        ]
        #v(0.2in)
        #note[
          Recoverable EC leaves keep that property and remove the witness script element.
        ]
        #v(0.2in)
        #note[
          This is not a PQ signature replacement. It is an optimization for the normal EC fallback path.
        ]
      ],
    )
    #v(0.12in)
    #text(size: 15pt, fill: muted)[References: BIP-340, BIP-341, BIP-342, BIP-360, and the recoverable Schnorr draft.]
  ],
)
