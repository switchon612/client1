find_package(Qt5 5.12 COMPONENTS Widgets REQUIRED)

add_library(camsurv_client_ui
    main_window.cpp
)
target_include_directories(camsurv_client_ui PUBLIC ${CMAKE_SOURCE_DIR}/src)
target_link_libraries(camsurv_client_ui
    PUBLIC Qt5::Widgets
    PRIVATE camsurv_common
)
target_compile_features(camsurv_client_ui PUBLIC cxx_std_17)
set_target_properties(camsurv_client_ui PROPERTIES AUTOMOC ON)
