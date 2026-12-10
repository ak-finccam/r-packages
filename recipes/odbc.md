# odbc recipe

odbc **1.7.2.9001** is upstream odbc 1.7.2 plus one fix. Without the fix, R can crash (0xC0000005) when it connects with `attributes = list(azure_token = ...)`. The cause is that odbc frees the token buffer after it connects. Microsoft ODBC Driver 18 reads the buffer again when its idle connection resiliency reconnects. The fix keeps the buffer alive as long as the connection.

* Upstream issue: [r-dbi/odbc#1062](https://github.com/r-dbi/odbc/issues/1062)
* Upstream pull request: [r-dbi/odbc#1063](https://github.com/r-dbi/odbc/pull/1063)
* Source: branch `finccam/1.7.2.9001` of [ak-finccam/odbc](https://github.com/ak-finccam/odbc/tree/finccam/1.7.2.9001), commit [`ef8b9de2`](https://github.com/ak-finccam/odbc/commit/ef8b9de2b25f9d5ad5b2f5513309ac99b4722d71). It is tag `v1.7.2` plus the fix, the version number and a NEWS entry.

| Archive | SHA-256 | Bytes |
|---|---|---|
| `src/contrib/odbc_1.7.2.9001.tar.gz` | `dd3491e9416ba749ad0822ae14cabff404d201ef3ab98e9ebfc5a8b76ba86252` | 351997 |
| `bin/windows/contrib/4.5/odbc_1.7.2.9001.zip` | `bc67b55412a9554553f89cb3b2f4a2a318c4320847d052a5889ddfe87cbdd64e` | 1190582 |
| `bin/windows/contrib/4.6/odbc_1.7.2.9001.zip` | `adbd487c80801b5c96d17130384670e1f178ddb6a729059504894d362ac48cc3` | 1205071 |
| `linux/noble/4.5/src/contrib/odbc_1.7.2.9001.tar.gz` | `a36591208403600e77eceeba7da8add1633528bf0fd0d8e5dd962163d080bc92` | 4718265 |
| `linux/noble/4.6/src/contrib/odbc_1.7.2.9001.tar.gz` | `c46aba8ff3d195537b4ec23e9312263d8ad0385de4e0382ab6523c0cb228b698` | 4916519 |

`bin/linux/noble/<R minor version>/src/contrib` holds the same Linux files. The Linux binaries are for Ubuntu Noble x86-64. They need the unixODBC library at run time (`unixodbc`).

## Build

### Source package and Windows R 4.5

Run from the root of the source checkout. The build used R 4.5.2 and Rtools45 on Windows. The dependencies came from a temporary library.

```sh
git archive --prefix=odbc/ ef8b9de2 | tar -x
R CMD build --no-build-vignettes --no-manual odbc
R CMD INSTALL --build --no-multiarch --library=<empty temporary library> odbc_1.7.2.9001.tar.gz
```

`--no-build-vignettes` is used because the build machine has no pandoc. The vignettes run no code, so the package works the same.

### Windows R 4.6 and Linux

The workflow [`.github/workflows/build-odbc.yml`](../.github/workflows/build-odbc.yml) builds these binaries from `src/contrib/odbc_1.7.2.9001.tar.gz` after it checks the SHA-256 of that file. It runs on GitHub-hosted runners: Windows Server 2022 with R 4.6.1, and Ubuntu 24.04 with R 4.5.2 and R 4.6.1 and `unixodbc-dev`. The dependencies come from the Posit Package Manager snapshot of 2026-12-01. Each binary passed a load test in a fresh library. The workflow uploads the binaries as artifacts with a `SHA256SUMS` file. The Linux binary `odbc_1.7.2.9001_R_x86_64-pc-linux-gnu.tar.gz` is renamed to `odbc_1.7.2.9001.tar.gz`.

The published binaries come from run [48577660405](https://github.com/ak-finccam/r-packages/actions/runs/48577660405). To build again, push a change to the workflow file, or start it from the Actions tab.

Then copy the archives to the folders above and rebuild the indexes with `scripts/polars/update-indexes.R`. Make sure that the script keeps the `Built` field of the Windows entries (see pull request #14).

## License

odbc is MIT licensed. [`licenses/odbc/1.7.2.9001/LICENSE.md`](../licenses/odbc/1.7.2.9001/LICENSE.md) holds the license text. All archives also contain `LICENSE` and the file `COPYING` (in the source package: `inst/COPYING`). `COPYING` holds the licenses of the bundled nanodbc (MIT) and cctz (Apache 2.0) libraries.
