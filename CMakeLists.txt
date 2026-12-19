cmake_minimum_required(VERSION 3.16)
project(ThemeHotel C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS ON)
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE RelWithDebInfo)
endif()
add_compile_options(-Wall -Wextra -Wno-unused-parameter)

set(TH_CORE_SOURCES
    c_port/src/game.c
    c_port/src/ui.c
    c_port/src/gfx_sw.c
)

if(CMAKE_SYSTEM_NAME MATCHES "Retro")
    file(STRINGS ${CMAKE_SOURCE_DIR}/c_port/os9/version.h th_ver_line REGEX "^#define THEMEHOTEL_VERSION ")
    string(REGEX REPLACE "^#define THEMEHOTEL_VERSION \"([^\"]*)\".*$" "\\1" TH_VERSION "${th_ver_line}")
    if(NOT TH_VERSION MATCHES "^([0-9]+)\\.([0-9]+)\\.([0-9]+)$")
        message(FATAL_ERROR "THEMEHOTEL_VERSION \"${TH_VERSION}\" is not MAJOR.MINOR.FIX")
    endif()
    set(TH_VERS_MAJOR ${CMAKE_MATCH_1})
    set(th_minor ${CMAKE_MATCH_2})
    set(th_fix ${CMAKE_MATCH_3})
    if(th_minor GREATER 9)
        set(th_minor 9)
        set(th_fix 9)
    elseif(th_fix GREATER 9)
        set(th_fix 9)
    endif()
    set(TH_VERS_MINOR ${th_minor}${th_fix})
    if(TH_VERS_MAJOR LESS 10)
        set(TH_VERS_MAJOR 0${TH_VERS_MAJOR})
    endif()
    set(TH_VERS_STAGE release)
    configure_file(c_port/os9/themehotel_vers.r.in ${CMAKE_CURRENT_BINARY_DIR}/themehotel_vers.r @ONLY)

    add_application(ThemeHotel
        ${TH_CORE_SOURCES}
        c_port/src/main_os9.c
        c_port/os9/themehotel.r
        ${CMAKE_CURRENT_BINARY_DIR}/themehotel_vers.r
        CREATOR THOT)
    target_include_directories(ThemeHotel PRIVATE c_port/src c_port/generated c_port/os9)
    target_compile_definitions(ThemeHotel PRIVATE TH_SOFTWARE_GFX=1 TH_MACOS9=1)
    target_compile_options(ThemeHotel PRIVATE -O2)
    set_source_files_properties(${CMAKE_SOURCE_DIR}/c_port/src/main_os9.c PROPERTIES
        OBJECT_DEPENDS ${CMAKE_SOURCE_DIR}/c_port/assets/themehotel.pak)
    target_link_libraries(ThemeHotel m)
else()
    add_executable(themehotel_host_test
        ${TH_CORE_SOURCES}
        c_port/src/main_host_test.c)
    target_include_directories(themehotel_host_test PRIVATE c_port/src c_port/generated)
    target_compile_definitions(themehotel_host_test PRIVATE TH_SOFTWARE_GFX=1)
    target_link_libraries(themehotel_host_test m)
endif()
