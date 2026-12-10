# ak-finccam/r-packages

R package repository for finccam forks and retained upstream binaries.

Install in R:
`
install.packages('Rblpapi', repos = c('https://ak-finccam.github.io/r-packages', 'https://cloud.r-project.org'))
`

Polars 1.15.0 is available for Windows x86-64 and Ubuntu Noble x86-64, each for R 4.5 and R 4.6. See the [build and update recipe](recipes/polars.md) for repository URLs, checksums, licenses and reproduction steps.

odbc 1.7.2.9001 is upstream odbc 1.7.2 with a fix for a crash with Azure access tokens. It has a source package and binaries for Windows x86-64 and Ubuntu Noble x86-64, each for R 4.5 and R 4.6. See the [odbc recipe](recipes/odbc.md).

## Linux binaries

The Ubuntu Noble x86-64 binaries are in `linux/noble/<R minor version>`. Use that folder as a repository, for example `https://ak-finccam.github.io/r-packages/linux/noble/4.6`.

`bin/linux/noble/<R minor version>` holds the same files. Older finccam-engine branches still read it. Do not point new code at it. renv maps a repository URL that contains `/bin/` back to the root of this site, which serves the source packages. renv then installs any version that is not the newest one from source.

Publish every Linux binary to both folders, and rebuild both indexes with `scripts/polars/update-indexes.R`.
