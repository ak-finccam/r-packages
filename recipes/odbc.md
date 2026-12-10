# odbc recipe

odbc **1.7.2.9001** is upstream odbc 1.7.2 plus one fix. Without the fix, R can crash (0xC0000005) when it connects with `attributes = list(azure_token = ...)`. The cause is that odbc frees the token buffer after it connects. Microsoft ODBC Driver 18 reads the buffer again when its idle connection resiliency reconnects. The fix keeps the buffer alive as long as the connection.

* Upstream issue: [r-dbi/odbc#1062](https://github.com/r-dbi/odbc/issues/1062)
* Upstream pull request: [r-dbi/odbc#1063](https://github.com/r-dbi/odbc/pull/1063)
* Source: branch `finccam/1.7.2.9001` of [ak-finccam/odbc](https://github.com/ak-finccam/odbc/tree/finccam/1.7.2.9001), commit [`ef8b9de2`](https://github.com/ak-finccam/odbc/commit/ef8b9de2b25f9d5ad5b2f5513309ac99b4722d71). It is tag `v1.7.2` plus the fix, the version number and a NEWS entry.

| Archive | SHA-256 | Bytes |
|---|---|---|
| `src/contrib/odbc_1.7.2.9001.tar.gz` | `dd3491e9416ba749ad0822ae14cabff404d201ef3ab98e9ebfc5a8b76ba86252` | 351997 |
| `bin/windows/contrib/4.5/odbc_1.7.2.9001.zip` | `bc67b55412a9554553f89cb3b2f4a2a318c4320847d052a5889ddfe87cbdd64e` | 1190582 |

There are no binaries for Windows R 4.6 or for Linux yet. On those platforms R installs the source package from the root repository and compiles it. Linux needs the unixODBC headers (`unixodbc-dev`) for that.

## Build

Run from the root of the source checkout. The build used R 4.5.2 and Rtools45 on Windows. The dependencies came from a temporary library.

```sh
git archive --prefix=odbc/ ef8b9de2 | tar -x
R CMD build --no-build-vignettes --no-manual odbc
R CMD INSTALL --build --no-multiarch --library=<empty temporary library> odbc_1.7.2.9001.tar.gz
```

`--no-build-vignettes` is used because the build machine has no pandoc. The vignettes run no code, so the package works the same. Then copy the two archives to the folders above and run `scripts/polars/update-indexes.R`.

## License

odbc is MIT licensed. [`licenses/odbc/1.7.2.9001/LICENSE.md`](../licenses/odbc/1.7.2.9001/LICENSE.md) holds the license text. Both archives also contain `LICENSE` and the file `COPYING` (in the source package: `inst/COPYING`). `COPYING` holds the licenses of the bundled nanodbc (MIT) and cctz (Apache 2.0) libraries.
