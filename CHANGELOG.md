# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- `first-reference-note-number` now follows the actual footnote numbers. Note numbers used to be counted as one per citation, which broke short forms such as "supra note N" after a footnote without citations, a footnote with several `cite(form: "prose")` calls, a multi-item `multicite`, or a reset of the footnote counter.
- Note-style footnotes are now created outside the rendering `context`, so they exist in every layout iteration. Citations of unknown keys in note styles are now also placed in a footnote.
- Locator ranges now follow the style's `page-range-format` instead of always being expanded. Without the attribute they are rendered as written (CSL 1.0.2), so Bluebook-style pinpoints such as "737-38" are no longer turned into "737–738". Locators with labels other than `page` keep their digits as written.
- All CSL 1.0.2 name variables are now parsed and rendered. `contributor`, `compiler`, `organizer`, `chair`, `curator`, `editorial-director`, `executive-producer`, `guest`, `host`, `narrator`, `performer`, `producer`, `script-writer` and `series-creator` previously rendered as empty.
- With BibTeX input, `title` with `form="short"` now uses the BibLaTeX `shorttitle` field. Previously only a `title-short` field was read, so the full title was always printed.
- In note styles, the `disambiguate` condition is now also true for subsequent cites that are ambiguous in their short form. Ambiguity used to be judged by names and years only, so two works by the same author from different years, first cited in the same footnote, both became "Doe, supra note 5".
- Straight quotes in field values are now converted to the quote marks of the entry's own layout locale (CSL-M), including terms overridden by the style. The marks of the style's default locale were always used, so an English title in a Chinese style got 「」 instead of “”.
- Short names that show a given name for disambiguation now respect `name-as-sort-order` and `sort-separator` ("Doe, Jane"). They were always rendered as "Jane Doe".
- In note styles, subsequent cites now keep the given names added by the `all-names` and `primary-name` disambiguation rules, e.g. "Doe, Jane, supra note 1". They used to print the family name only. The `by-cite` rule is unchanged.

## [0.2.1] - 2026-06-23

### Added

- `multicite` now accepts a content body with `@key` references: `#multicite[@smith2020 @jones2021]`. Supports supplements via `@key[p. 42]` syntax. The existing string/dict API remains fully supported. ([#2](https://github.com/pku-typst/citeproc-typst/issues/2))
- `nocite` function for including bibliography entries without citing them in-text. Supports `#nocite[@key1 @key2]`, `#nocite("key1", "key2")`, and `#nocite("*")` for all entries. ([#3](https://github.com/pku-typst/citeproc-typst/issues/3))
- CSL-JSON inline markup support for citeproc-js-compatible HTML-ish tags, including `<i>`, `<b>`, `<sc>`, `<sup>`, `<sub>`, and supported `<span>` variants such as `nocase`, `nodecor`, and `font-variant: small-caps`.

### Changed

- Improved CSL test-suite compatibility for inline markup fixtures; the documented exclusion set is reduced to 70 tests.

### Fixed

- Fixed author-date collapse behavior so author groups are merged only when adjacent, and year suffixes are not duplicated across collapsed groups.
- Fixed authored Chinese typographic quotation marks being converted to angle brackets such as `》`; authored typographic quotes are now preserved while straight ASCII quotes are still normalized where CSL quote handling applies. ([#5](https://github.com/pku-typst/citeproc-typst/issues/5))
- Fixed compiler runtime handling of `year-suffix` when issued dates are missing or rendered through fallback date branches.
- Fixed inline markup rendering so layout-level formatting is preserved when HTML-ish CSL-JSON tags are present.

### Performance

- Hoisted frequently used regular expressions out of hot loops.
- Reduced duplicate parsing on inline markup paths by reusing parsed inline nodes for plain-text checks.

## [0.2.0] - 2026-02-07

### Added

- CSL test-suite compliance: 758/845 standard tests pass; the remaining 87 are explicitly excluded with documented reasons (spec interpretation differences from citeproc-js, HTML-specific features, etc.)
- Experimental CSL-to-Typst compiler that compiles CSL macros into native Typst functions via `eval()`, eliminating interpreter overhead. Enable with `--input compiler=true`

### Fixed

- Fix extra brackets appearing in citations with page locators (e.g., `@key[p. 42]` now renders correctly as `[1, p. 42]` instead of `[1, [p. 42]]`)

### Changed

- Refactor citation marker storage: store data in metadata value instead of label encoding, eliminating fragile `repr()`/decode round-trips and preserving content types natively

## [0.1.0] - 2026-01-29

Initial release on [Typst Universe](https://typst.app/universe/package/citrus).

[Unreleased]: https://github.com/pku-typst/citeproc-typst/compare/v0.2.1...HEAD
[0.2.1]: https://github.com/pku-typst/citeproc-typst/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/pku-typst/citeproc-typst/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/pku-typst/citeproc-typst/releases/tag/v0.1.0
