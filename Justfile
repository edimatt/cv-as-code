# Build the standard CV when `just` is run without arguments.
default: cv

# Build the standard CV.
cv output="cv.pdf":
    typst compile --root . cv.typ "{{output}}"

# Build the standard CV with private contact details supplied through CV_PHONE
# and CV_EMAIL.
cv-private output="cv-private.pdf": (_build-private "cv.typ" output)

# Build the ATS-friendly CV with private contact details supplied through
# CV_PHONE and CV_EMAIL.
ats-private output="cv-ats-private.pdf": (_build-private "cv-ats.typ" output)

# Generate ephemeral private data and compile the requested CV template.
[private]
_build-private template output:
    #!/usr/bin/env bash
    set -euo pipefail
    : "${CV_PHONE:?CV_PHONE must be set}"
    : "${CV_EMAIL:?CV_EMAIL must be set}"
    if [[ ! "$CV_PHONE" =~ ^[+0-9\ ()/.-]+$ ]]; then
        echo "CV_PHONE contains unsupported characters" >&2
        exit 1
    fi
    if [[ ! "$CV_EMAIL" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
        echo "CV_EMAIL contains unsupported characters" >&2
        exit 1
    fi
    mkdir -p .generated
    trap 'rm -f .generated/cv.toml; rmdir .generated 2>/dev/null || true' EXIT
    awk -v phone="$CV_PHONE" -v email="$CV_EMAIL" '
        /^\[cv\]$/ {
            print
            print "phone = \"" phone "\""
            print "email = \"" email "\""
            next
        }
        { print }
    ' cv.toml > .generated/cv.toml
    typst compile --root . --input cv-path=.generated/cv.toml "{{template}}" "{{output}}"

# Build the single-column ATS-friendly CV.
ats output="cv-ats.pdf":
    typst compile --root . cv-ats.typ "{{output}}"

# Build the cover letter.
letter output="letter.pdf":
    typst compile --root . letter.typ "{{output}}"

# Build the letter and standard CV, then combine them in that order.
application output="application.pdf": letter cv
    qpdf --empty --pages letter.pdf cv.pdf -- "{{output}}"

# Remove generated PDF files from the project root.
clean:
    find . -maxdepth 1 -type f -name '*.pdf' -delete
