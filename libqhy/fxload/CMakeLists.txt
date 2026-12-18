# SPDX-License-Identifier: GPL-2.0-or-later
find_package(USB1 REQUIRED)
add_executable(indi-qhy-fxload fxload.c ezusb.c)
target_include_directories(indi-qhy-fxload PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${USB1_INCLUDE_DIRS})
target_link_libraries(indi-qhy-fxload PRIVATE ${USB1_LIBRARIES})
install(TARGETS indi-qhy-fxload RUNTIME DESTINATION ${CMAKE_INSTALL_LIBEXECDIR})
