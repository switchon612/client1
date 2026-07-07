add_subdirectory(ui)

# src/client/rtsp has no code yet (later stories, e.g. CS-12); nothing to
# add_subdirectory() until it contains a buildable target.

add_executable(client
    main.cpp
)
target_link_libraries(client PRIVATE camsurv_client_ui camsurv_common)
