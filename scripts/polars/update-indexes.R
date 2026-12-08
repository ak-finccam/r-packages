sourceArchives <- list.files("src/contrib", pattern = "\\.tar\\.gz$", full.names = TRUE)
sourceArchives <- sourceArchives[!grepl("_R_", basename(sourceArchives), fixed = TRUE)]
sourceIndex <- tempfile()
dir.create(sourceIndex)
stopifnot(all(file.copy(sourceArchives, sourceIndex)))
tools::write_PACKAGES(sourceIndex, type = "source", latestOnly = FALSE, addFiles = TRUE)
stopifnot(all(file.copy(file.path(sourceIndex, c("PACKAGES", "PACKAGES.gz", "PACKAGES.rds")), "src/contrib", overwrite = TRUE)))

for (rMinorVersion in c("4.5", "4.6")) {
  tools::write_PACKAGES(file.path("bin/windows/contrib", rMinorVersion), type = "win.binary", latestOnly = FALSE, addFiles = TRUE)
  tools::write_PACKAGES(file.path("bin/linux/noble", rMinorVersion, "src/contrib"), type = "source", latestOnly = FALSE, addFiles = TRUE, fields = "Built")
}
