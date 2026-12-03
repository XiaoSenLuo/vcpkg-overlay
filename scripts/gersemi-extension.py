# gersemi extension with formatting rules for vcpkg-specific commands.
# Loaded by formatter.ps1 via `--extensions <path to this file>`.
#
# vcpkg_check_features: values after FEATURES / INVERTED_FEATURES are
# <feature-name> <option-name> pairs, so they are kept one pair per line:
#
#     vcpkg_check_features(
#         OUT_FEATURE_OPTIONS FEATURE_OPTIONS
#         FEATURES
#             mpi ADIOS2_USE_MPI
#             cuda ADIOS2_USE_CUDA
#     )
#
# gersemi resolves schemas as (--definitions) > (extensions) > (builtins),
# so formatter.ps1 excludes vcpkg's own vcpkg_check_features.cmake from
# --definitions to keep the definition below authoritative.

command_definitions = {
    "vcpkg_check_features": {
        "one_value_keywords": ["OUT_FEATURE_OPTIONS", "PREFIX"],
        "multi_value_keywords": ["FEATURES", "INVERTED_FEATURES"],
        "keyword_formatters": {
            "FEATURES": "pairs",
            "INVERTED_FEATURES": "pairs",
        },
    },
}
