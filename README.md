# CV as Code — Edoardo Di Matteo

Senior DevOps Engineer | Platform Automation<br>
[LinkedIn](https://www.linkedin.com/in/edoardodimatteo/) ·
[GitHub](https://github.com/edimatt)<br>

[![Build PDFs](https://github.com/edimatt/cv-as-code/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/edimatt/cv-as-code/actions/workflows/build.yml)

This repository is the source of truth for my professional CV and cover
letters. It treats career documents like software: content is structured as
data, presentation is defined in code, builds are reproducible, and every
change is version-controlled.

The project is part of my engineering portfolio and reflects the same
principles I apply to platform and infrastructure work: automation,
repeatability, separation of concerns, and reliable delivery pipelines.

[Download the latest designed CV](https://github.com/edimatt/cv-as-code/releases/latest/download/cv.pdf)<br>
[Download the latest ATS-friendly CV](https://github.com/edimatt/cv-as-code/releases/latest/download/cv-ats.pdf)

---

## What it produces

The same structured CV data can be rendered in two formats:

- **Designed CV** — a polished two-column document for recruiters, direct
  applications, and personal outreach.
- **ATS-friendly CV** — a single-column document with predictable text order,
  standard section headings, plain contact details, and no decorative icons or
  layout elements.

The project can also generate:

- A standalone cover letter.
- A complete application PDF containing the cover letter followed by the
  designed CV.
- A private CV enriched at build time with contact details stored outside the
  repository.

## How it works

Content and presentation are kept separate:

```text
cv.toml ─────────────────┬──> cv.typ ──────> cv.pdf
                        └──> cv-ats.typ ──> cv-ats.pdf

cv.toml + local CV_PHONE/CV_EMAIL ──> temporary TOML ──> cv.typ ──> cv-private.pdf

letter.toml ─────────> letter.typ ───> letter.pdf

letter.pdf + cv.pdf ──> qpdf ───────> application.pdf
```

The main components are:

- `cv.toml` — professional profile, skills, experience, certifications, and
  education.
- `letter.toml` — sender, recipient, and cover-letter content.
- `cv.typ` — designed CV built with the
  [`nabcv`](https://typst.app/universe/package/nabcv/) Typst package.
- `cv-ats.typ` — custom single-column ATS-oriented layout.
- `letter.typ` — cover-letter layout.
- `Justfile` — local build interface.
- `.github/workflows/build.yml` — automated PDF build and validation pipeline.

## Engineering highlights

- Structured TOML data shared across multiple document formats.
- Reproducible builds with Typst and `just`.
- Separate human-oriented and machine-oriented CV layouts.
- Deployment-time injection of private contact data without committing it to Git.
- Automated cover-letter and CV assembly with qpdf.
- Font verification for IBM Plex Sans and Font Awesome.
- GitHub Actions builds on every push to `main` and every `v*` tag.
- Generated CVs are published as versioned GitHub Releases with stable download
  links.
- Build outputs are excluded from version control.

## Requirements

Install:

- [Typst](https://typst.app/)
- [just](https://just.systems/)
- [qpdf](https://qpdf.sourceforge.io/)

The designed CV uses IBM Plex Sans and Font Awesome. The GitHub Actions
workflow installs and verifies these fonts automatically.

## Build commands

Build the designed CV as `cv.pdf`:

```sh
just
```

The equivalent explicit command is:

```sh
just cv
```

Build the ATS-friendly CV as `cv-ats.pdf`:

```sh
just ats
```

Build the designed CV with private contact details supplied at runtime:

```sh
CV_PHONE="+41 00 000 00 00" CV_EMAIL="candidate@example.invalid" just cv-private
```

Build the ATS-friendly private CV:

```sh
CV_PHONE="+41 00 000 00 00" CV_EMAIL="candidate@example.invalid" just ats-private
```

These commands create `cv-private.pdf` and `cv-ats-private.pdf`, respectively.
Both recipes validate `CV_PHONE` and `CV_EMAIL`, generate an ephemeral
`.generated/cv.toml`, compile the selected layout, and remove the temporary
TOML even if the build fails. The normal public builds work without either
variable.

Build the cover letter as `letter.pdf`:

```sh
just letter
```

Build the letter and designed CV, then combine them as `application.pdf`:

```sh
just application
```

### Custom output filenames

Every build recipe accepts an optional output filename:

```sh
just cv Edoardo-Di-Matteo.pdf
CV_PHONE="+41 00 000 00 00" CV_EMAIL="candidate@example.invalid" just cv-private Edoardo-Di-Matteo-Private.pdf
just ats Edoardo-Di-Matteo-ATS.pdf
CV_PHONE="+41 00 000 00 00" CV_EMAIL="candidate@example.invalid" just ats-private Edoardo-Di-Matteo-ATS-Private.pdf
just letter Example-Cover-Letter.pdf
just application Example-Application.pdf
```

### Clean generated documents

```sh
just clean
```

This removes PDF files from the project root only. PDFs in subdirectories are
left untouched.

## Continuous integration and releases

Every push to `main` triggers the public GitHub Actions build. Tags beginning
with `v` run the same pipeline and publish a release after validation. The
pipeline:

1. Installs Typst, `just`, qpdf, IBM Plex Sans, and Font Awesome.
2. Verifies that the required fonts are visible to Typst.
3. Builds the designed CV, ATS CV, cover letter, and combined application.
4. Validates the combined PDF with qpdf.
5. On a `v*` tag, creates a GitHub Release for that tag and marks it as the
   latest release.
6. Attaches only `cv.pdf` and `cv-ats.pdf` to tagged releases.

To publish a new CV release, tag the commit that should be released and push
the tag:

```sh
git tag v2026.08.10
git push origin v2026.08.10
```

Normal pushes to `main` validate the documents but do not create releases.

The release-specific URLs change with each build, but GitHub keeps these links
fixed and redirects them to the newest published CVs:

- [Designed CV](https://github.com/edimatt/cv-as-code/releases/latest/download/cv.pdf)
- [ATS-friendly CV](https://github.com/edimatt/cv-as-code/releases/latest/download/cv-ats.pdf)

GitHub Actions does not receive `CV_PHONE` or `CV_EMAIL`, build private CVs, or
publish private documents. Private CVs are built locally only. Cover letters
and combined applications are validated in CI but are not release assets.

## Private data model

`cv.toml` remains the single source of truth for CV content, but intentionally
does not contain private contact details. Private data is deployment-time
configuration:

```text
committed cv.toml
       +
local CV_PHONE + CV_EMAIL
       |
       v
.generated/cv.toml
       |
       v
cv-private.pdf
```

The values can be supplied by the local shell or a password manager. The
`.generated/` directory and all PDFs are ignored by Git, and the build does
not print the generated TOML or either private value.

The resulting private PDF contains the supplied contact details. It must not be
committed, published through GitHub Pages, attached to a public release, or
shared beyond its intended application. No private contact secrets need to be
configured in GitHub.

## Why CV as Code?

A traditional CV is easy to duplicate, difficult to keep consistent, and
usually tied to a visual editor. This approach provides:

- One authoritative source for professional information.
- Reviewable changes through Git history.
- Fast generation of multiple formats.
- Consistent output across local and CI environments.
- A foundation for tailoring documents to individual roles without manually
  rebuilding their layout.
