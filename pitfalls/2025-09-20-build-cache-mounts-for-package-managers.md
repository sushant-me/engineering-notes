1. **Expecting the cache to exist at runtime.** `--mount=type=cache` is not committed to any layer, so nothing written there is in the image.
   Symptom: `docker run` cannot find a module the build downloaded, even though the build succeeded.
2. **Letting the `id` change between builds.** The cache is keyed by `id` and `target`, so a generated or absent id starts cold every time.
   Symptom: each run re-downloads the same modules and build time never drops.
3. **Sharing one cache between concurrent builds without `sharing=locked`.** Two builders write the same files at once.
   Symptom: intermittent checksum failures and corrupt-package errors that vanish on a clean rebuild.
4. **Building with the legacy builder, or without the `# syntax=docker/dockerfile:1` directive.** The mount flag is ignored or the file fails to parse.
   Symptom: `docker history` shows the download layer, and the cache directory is empty after the build.
5. **Leaving the cache unbounded on the builder.** Nothing evicts it except explicit cleanup or a builder reset.
   Symptom: the builder host fills its disk and builds fail on space, while the produced image stays small.
