# The Zilber–Pink conjecture in December 2026: an exposition

An exposition of the two December 2026 claims of effective forms of the Zilber–Pink conjecture for mixed Shimura varieties, by OpenAI (*Effective Zilber–Pink for mixed Shimura varieties*, 11 December 2026, after *The Abelian Zilber–Pink Conjecture*, 24 September 2026) and by Levent Alpöge, an anonymous collaborator and Claude, each with a Lean development: the problem and its history, both formal statements written out in mathematical language, a term-by-term comparison with the conjecture as MathDB states it and the definitional gaps it shows, and the proof architecture of each claim.

[Read the article (PDF)](https://github.com/cadamcat/zilber-pink-exposition/releases/latest/download/zilber-pink-exposition-article.pdf) · [MathDB problem #316098](https://mathdb.com/p/316098)

- Author: Yao Xu.
- Version: v1.0.0.
- Date: 24 December 2026.

## Status of each part

- **Paper claim:** OpenAI's manuscripts claim effective Zilber–Pink for mixed Shimura varieties, and the abelian case over the algebraic numbers. They have not been refereed.
- **Lean statements:** OpenAI's theorems are stated for a `System`, an assumed family of algebraic models of mixed Shimura varieties with Hecke maps, which nothing in its repository constructs; the Alpöge–anonymous–Claude statements describe subvarieties as zero loci of cusp and Jacobi forms. The article compares both with MathDB's formulation (semiabelian varieties and mixed Shimura varieties) and says, for each gap, what closes it and what is still missing.
- **Checks:** Andrew Sutherland reports that the Alpöge–anonymous–Claude proofs were built and accepted by independent checkers. We did **not** build or check either Lean development ourselves.
- **Not established here:** an independent mathematical assessment of either proof, or that either formal statement is equivalent to the standard conjecture.

Every paragraph of the article carries one of five labels: **Classical** (established literature, cited), **Paper claim** (asserted in a manuscript, with section and page), **Stated in the Lean source** (read from the pinned source, not built by us), **Reported by the checker** (from Sutherland's verification pages), and **Interpretation** (our explanation or comparison).

This exposition has not been peer reviewed. Our contribution is the explanation and the comparison of MathDB's conjecture with the formal statements. The mathematics is due to the authors cited. Developed with AI assistance.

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
