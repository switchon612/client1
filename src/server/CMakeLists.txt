# src/server/rtsp and src/server/camera have no code yet (later stories,
# e.g. CS-14/CS-15); nothing to add_subdirectory() until they contain
# buildable targets.

add_executable(server
    main.cpp
)
target_link_libraries(server PRIVATE camsurv_common)
