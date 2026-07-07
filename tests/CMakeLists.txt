find_package(GTest REQUIRED)

add_executable(tests
    test_logging.cpp
    test_main_window.cpp
)
target_link_libraries(tests PRIVATE
    camsurv_common
    camsurv_client_ui
    GTest::gtest
    GTest::gtest_main
)

add_test(NAME camsurv_tests COMMAND tests)
