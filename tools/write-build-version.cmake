if("${STEAMLESS_BUILD}" STREQUAL "")
    string(TIMESTAMP STEAMLESS_BUILD "%y%m%d")
endif()

if(NOT STEAMLESS_BUILD MATCHES "^[0-9][0-9][0-9][0-9][0-9][0-9]$")
    message(FATAL_ERROR "STEAMLESS_BUILD must be six digits (YYMMDD)")
endif()

# Prefix before conversion so years starting with zero are not octal literals.
math(EXPR build_code "1${STEAMLESS_BUILD} - 1000000")
# Run on every build, but preserve the header timestamp when the number is unchanged.
file(CONFIGURE OUTPUT "${OUTPUT_FILE}"
    CONTENT "#pragma once\n#define STEAMLESS_BUILD_CODE ${build_code}\n" @ONLY)
