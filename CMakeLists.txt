cmake_minimum_required(VERSION 3.21)
project(far_cry_3_dlss LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(far_cry_3_dlss SHARED
    src/dllmain.cpp
)

set_target_properties(far_cry_3_dlss PROPERTIES
    OUTPUT_NAME "dxgi"
)

if(MSVC)
    target_compile_options(far_cry_3_dlss PRIVATE /W4 /permissive-)
endif()
