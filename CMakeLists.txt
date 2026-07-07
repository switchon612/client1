cmake_minimum_required(VERSION 3.16)
project(camera-surveillance LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Platform-specific search paths belong here (instruction.md §10), not behind
# #ifdef __APPLE__ in source. Homebrew's Qt5 is keg-only on macOS, so it is
# not on CMake's default prefix path.
if(APPLE)
  list(APPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/qt@5")
endif()

# Put every target's binary directly in the build directory root so
# .vscode/tasks.json's fixed paths (build/client, build/server, build/tests)
# work regardless of which subdirectory defines the target.
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})

add_compile_options(-Wall -Wextra)

enable_testing()

add_subdirectory(src)

# Second argument gives the subdirectory's own build tree a distinct name
# (build/tests_build) so it doesn't collide with the "tests" *executable*
# that CMAKE_RUNTIME_OUTPUT_DIRECTORY places directly at build/tests.
add_subdirectory(tests tests_build)
