# The Zilber–Pink conjecture in December 2026: an exposition

An exposition of the two December 2026 claims of effective forms of the Zilber–Pink conjecture for mixed Shimura varieties, by OpenAI (*Effective Zilber–Pink for mixed Shimura varieties*, 11 December 2026, after *The Abelian Zilber–Pink Conjecture*, 24 September 2026) and by Levent Alpöge, an anonymous collaborator and Claude, each with a Lean development: the problem and its history, both formal statements written out in mathematical language, a term-by-term comparison with the conjecture as MathDB states it and the definitional gaps it shows, and the ideas and architecture of each proof.

[Read the article (PDF)](https://github.com/cadamcat/zilber-pink-exposition/releases/latest/download/zilber-pink-exposition-article.pdf) · [MathDB problem #316098](https://mathdb.com/p/316098)

- Author: Yao Xu.
- Version: v1.2.0.
- Date: 25 December 2026.

## Status

OpenAI's manuscripts claim effective Zilber–Pink for mixed Shimura varieties, and the abelian case over the algebraic numbers; as far as we know they have not been refereed. OpenAI's Lean theorems are stated for a `System`, an assumed family of algebraic models of mixed Shimura varieties with Hecke maps, which nothing in its repository constructs. The Alpöge–anonymous–Claude statements describe subvarieties as zero loci of cusp and Jacobi forms, and Andrew Sutherland reports that the proofs were built and accepted by independent checkers. Neither Lean development states the semiabelian case, which MathDB also asks for; in our reading it follows on paper from the mixed Shimura case, conditional on two arXiv preprints. We did not build or check either Lean development, and we do not establish that either proof is correct or that either formal statement is equivalent to the standard conjecture.

This exposition has not been peer reviewed. Our contribution is the explanation and the comparison of MathDB's conjecture with the formal statements. The mathematics is due to the authors cited. Developed with AI assistance.

## Changes in v1.2.0

- The source of each statement is now named in the sentence. The bracketed marks of v1.0.0 are gone, and each caveat is stated in full once.
- The hard steps are explained in words before the technical account: optimal subvarieties, the Pila–Zannier method, OpenAI's `System`, the Lie-algebra encoding, the idea behind each gap, every stage of OpenAI's proofs, and the strategy of the Alpöge–anonymous–Claude development.
- Earlier and parallel work named in OpenAI's manuscripts is credited (Viada, Rémond, Checcoli, Veneziano, Hubschmid, Dogra, Pandit, Pila, Jaswal, Szpiro, Ullmo, Zhang, Yuan, and an OpenAI preprint on curves in A₂).
- The semiabelian gap (Gap 1) is updated from two arXiv preprints. Gu and Huang (2410.17755) correct Pink's argument that the mixed Shimura case implies the semiabelian case. Dill and Ottolini (2612.22379) report that non-density and finiteness are equivalent for semiabelian varieties, with a proof by Barroero and Dill (2025), and reduce the complex case to the algebraic numbers. In our reading the gap closes on paper, conditional on these preprints; nothing of it is formalized in either Lean development.
- The version number skips 1.1 to match the companion expositions. The formal statements and the list of seven gaps are unchanged.

## Sources

- OpenAI's manuscripts and Lean development: [openai/math](https://github.com/openai/math) at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`.
- The readable edition of the Alpöge–anonymous–Claude proofs: [AndrewVSutherland/alpoge-anon-claude](https://github.com/AndrewVSutherland/alpoge-anon-claude/tree/d4095ece07abc1a29b3b774a14932f72dc158b13) at commit `d4095ece`, chiefly `statements/ZilberPink*.lean` and `projects/15-zilber-pink/`, and Sutherland's [verification pages](https://math.mit.edu/~drew/alpoge-anon-claude/).
- The Lean excerpts quoted in the article are in `article/generated/`, extracted verbatim from those commits; `article/generated/manifest.json` gives the file, line range and SHA-256 of each source.

## Build

```bash
cd article
latexmk -xelatex main.tex
```

## Licences

- Article text and figures: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- Third-party material keeps its rights; see [THIRD_PARTY.md](THIRD_PARTY.md).
