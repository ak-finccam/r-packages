sourceArchives <- list.files("src/contrib", pattern = "\\.tar\\.gz$", full.names = TRUE)
sourceArchives <- sourceArchives[!grepl("_R_", basename(sourceArchives), fixed = TRUE)]
sourceIndex <- tempfile()
dir.create(sourceIndex)
stopifnot(all(file.copy(sourceArchives, sourceIndex)))
tools::write_PACKAGES(sourceIndex, type = "source", latestOnly = FALSE, addFiles = TRUE)
stopifnot(all(file.copy(file.path(sourceIndex, c("PACKAGES", "PACKAGES.gz", "PACKAGES.rds")), "src/contrib", overwrite = TRUE)))

for (rMinorVersion in c("4.5", "4.6")) {
  # The default fields of write_PACKAGES() do not include Built. Without fields = "Built",
  # every run deletes the Built field of each entry.
  tools::write_PACKAGES(file.path("bin/windows/contrib", rMinorVersion), type = "win.binary", latestOnly = FALSE, addFiles = TRUE, fields = "Built")
  # The Linux binaries are in two folders with the same files. renv cannot install an older
  # version from bin/linux/...: it maps that URL back to the repository root, which serves the
  # source packages. linux/noble has no /bin/ segment. Engine branches before the switch still
  # read bin/linux/noble.
  for (linuxRoot in c("bin/linux/noble", "linux/noble")) {
    tools::write_PACKAGES(file.path(linuxRoot, rMinorVersion, "src/contrib"), type = "source", latestOnly = FALSE, addFiles = TRUE, fields = "Built")
  }
}
