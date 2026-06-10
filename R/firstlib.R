.onLoad <- function(libname, pkgname) {
  library.dynam("peer", pkgname, libname)
}

.onAttach <- function(libname, pkgname) {
  nthreads <- tryCatch(
    .Call('R_peer_getNThreads', FALSE, PACKAGE = pkgname),
    error = function(e) NA_integer_
  )

  if (!is.na(nthreads) && nthreads <= 1 && Sys.info()[["sysname"]] == "Darwin") {
    packageStartupMessage(
      "peer was built without OpenMP support, so PEER_update() will run ",
      "single-threaded and PEER_setNThreads() will have no effect.\n",
      "On macOS, OpenMP requires Homebrew's libomp:\n",
      "  brew install libomp\n",
      "then reinstall the package, e.g. remotes::install_github(\"RushAlz/peer\")."
    )
  }
}
