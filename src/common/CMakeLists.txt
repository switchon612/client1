add_library(camsurv_common
    logging.cpp
)
target_include_directories(camsurv_common PUBLIC ${CMAKE_SOURCE_DIR}/src)
target_compile_features(camsurv_common PUBLIC cxx_std_17)
