# micropython/CUSTOM_MODULES/micropython.cmake
file(GLOB_RECURSE USERMOD_CMAKE_FILES "${CMAKE_CURRENT_LIST_DIR}/*/micropython.cmake")
foreach(cmake_file ${USERMOD_CMAKE_FILES})
    include(${cmake_file})
endforeach()