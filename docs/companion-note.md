[← README](../README.md)

## The companion note

`tex/diaz_prove2me.tex` (and its PDF) is the mathematical account of what the
mirrored nodes say: the ceiling, the quantisation of the imaginary part, the
precise open boundary, two barriers and the branch that returns to its start,
and the exclusions that come from leaving the candidate's three-dimensional
hull. Every numbered statement in it carries a row in its Appendix A naming
the formal identifier, so a reader can check any claim against this repository
or against the platform rather than take it.

It is a published copy: the working copy lives elsewhere and is copied here
after a script re-checks each appendix row against the live board.

**Stable version 1.0** (2026-09-21) is tagged `note-v1.0`, with the PDF attached to
the matching GitHub release. It records the end of the case analysis: every branch
of the conjecture is closed or reduced to one of three open statements, named in its
last section; version 1.26 (14 October 2026) reduces every branch to two. The older
`tex/diaz-modulus.tex` is a different and earlier note, about the model and the
negative result, and is not superseded by it.

`tex/diaz-roy-rank-three.tex` (2 November 2026, written by Claude) is a separate
research note and is not formal: none of it is in the Lean library. It shows that
Roy's rank bound at rank at most three cannot exclude u⁴ or u⁴ + cu³ through their
hulls. That is a barrier on one method, not progress on the conjecture. Its rank-three
and hull theorems are computer-assisted, with the scripts in `scripts/roy_rank/`. Its
statements were not found in the sources read, and the note lists what those were.

`reports/rc2-rank-two-collapse-2026-12/` (4 December 2026, written by Claude agents) is
the rank-two counterpart. It is also not formal. It proves that over a five-dimensional
space of rational functions with no 2 × 3 configuration, no matrix of rank at most two
fails Roy's Corollary 1. Hulls are covered, but so is every such space. At rank two,
then, Roy's bound excludes nothing that a configuration does not already exclude. Two
blind referees, independent Claude agents, found the proof correct. Both judged it
routine: not found in the sources read, scored 8 of 12 by each. The folder holds the
memo, the two referee reports and the exact checks.

