"""Shared SDK sources. Keep Cargo caches, previously installed slices and staged backups out."""

def jobs_ocr_inputs(sdk):
    return native.glob(
        [sdk + "/" + pattern for pattern in [
            "Source/JobsOCR/*",
            "Source/JobsOCR/src/**",
            "Source/JobsOCR/include/**",
            "Source/JobsOCR/tests/**",
            "Source/JobsOCR/.cargo/**",
            "Source/ONNXRuntime.json",
            "Scripts/BuildRustOCR.command",
        ]],
        allow_empty = True,
    )
