# FindMimalloc.cmake - Find mimalloc library and headers
# This module sets the following variables:
#  MIMALLOC_FOUND - TRUE if found
#  MIMALLOC_INCLUDE_DIR - the includes
#  MIMALLOC_DEBUG_LIB - path to debug library (prefer static)
#  MIMALLOC_RELEASE_LIB - path to release library (prefer static)
#  MIMALLOC_LIBRARIES - a combined generator-expression aware list
#
# Use:
#  find_package(Mimalloc)
#  if(MIMALLOC_FOUND)
#    include_directories(${MIMALLOC_INCLUDE_DIR})
#    target_link_libraries(mytarget ${MIMALLOC_LIBRARIES})
#  endif()

if(NOT DEFINED MIMALLOC_ROOT)
  set(MIMALLOC_ROOT "${CMAKE_INSTALL_PREFIX}")
endif()

# Allow users to override via cache variables if needed
if(DEFINED MIMALLOC_INCLUDE_DIR AND MIMALLOC_INCLUDE_DIR)
  set(_given_include_dir ${MIMALLOC_INCLUDE_DIR})
else()
  unset(_given_include_dir)
endif()

if(DEFINED MIMALLOC_DEBUG_LIB AND MIMALLOC_DEBUG_LIB)
  set(_given_debug_lib ${MIMALLOC_DEBUG_LIB})
else()
  unset(_given_debug_lib)
endif()

# Search dirs: user supplied, install prefix, system default
set(_search_include_dirs
  ${_given_include_dir}
  ${MIMALLOC_ROOT}/include
  ${MIMALLOC_ROOT}/include/mimalloc/*
  /usr/local/include
  /usr/include
)

set(_search_lib_dirs
  ${MIMALLOC_ROOT}/lib
  ${MIMALLOC_ROOT}/lib64
  ${MIMALLOC_ROOT}/lib/${CMAKE_CFG_INTDIR}
  ${MIMALLOC_ROOT}/lib/${CMAKE_CFG_INTDIR}
  /usr/local/lib
  /usr/lib
)

# find headers
if(NOT DEFINED MIMALLOC_INCLUDE_DIR OR NOT MIMALLOC_INCLUDE_DIR)
  find_path(MIMALLOC_INCLUDE_DIR
    NAMES mimalloc.h
    HINTS ${_search_include_dirs}
    PATH_SUFFIXES ""
    NO_DEFAULT_PATH
  )
endif()

if(MIMALLOC_INCLUDE_DIR)
  set(MIMALLOC_INCLUDE_DIRS ${MIMALLOC_INCLUDE_DIR})
endif()

# Prefer static libraries on Windows by temporarily favoring .lib
set(_saved_suffixes ${CMAKE_FIND_LIBRARY_SUFFIXES})
if(WIN32)
  set(CMAKE_FIND_LIBRARY_SUFFIXES ".lib" ".dll.lib" ".a")
endif()

# Allow MIMALLOC_DEBUG_LIB to be specified by user (cache variable)
if(NOT DEFINED MIMALLOC_DEBUG_LIB)
  if(DEFINED _given_debug_lib)
    set(MIMALLOC_DEBUG_LIB ${_given_debug_lib})
  else()
    find_library(MIMALLOC_DEBUG_LIB
      NAMES mimalloc-debug mimalloc-debug-static mimalloc-debug
      HINTS ${_search_lib_dirs}
      PATH_SUFFIXES "" "${CMAKE_CFG_INTDIR}"
      NO_DEFAULT_PATH
    )
  endif()
endif()

if(NOT DEFINED MIMALLOC_RELEASE_LIB)
  find_library(MIMALLOC_RELEASE_LIB
    NAMES mimalloc mimalloc-static
    HINTS ${_search_lib_dirs}
    PATH_SUFFIXES "" "${CMAKE_CFG_INTDIR}"
    NO_DEFAULT_PATH
  )
endif()

# Restore suffixes
set(CMAKE_FIND_LIBRARY_SUFFIXES ${_saved_suffixes})

# Construct MIMALLOC_LIBRARIES with generator expressions for Debug/Release
set(MIMALLOC_LIBRARIES "")
set(MIMALLOC_INCLUDE_DIRS "")
if(MIMALLOC_DEBUG_LIB)
  list(APPEND MIMALLOC_LIBRARIES "$<$<CONFIG:Debug>:${MIMALLOC_DEBUG_LIB}>")
  list(APPEND MIMALLOC_INCLUDE_DIRS ${MIMALLOC_INCLUDE_DIR})
endif()
if(MIMALLOC_RELEASE_LIB)
  list(APPEND MIMALLOC_LIBRARIES "$<$<OR:$<CONFIG:Release>,$<CONFIG:RelWithDebInfo>,$<CONFIG:MinSizeRel>>:${MIMALLOC_RELEASE_LIB}>")
  list(APPEND MIMALLOC_INCLUDE_DIRS ${MIMALLOC_INCLUDE_DIR})
endif()

# Mark found
if(MIMALLOC_DEBUG_LIB OR MIMALLOC_RELEASE_LIB)
  set(MIMALLOC_FOUND TRUE)
endif()

# Provide helpful messages
if(MIMALLOC_FOUND)
  message(STATUS "Mimalloc: found headers: ${MIMALLOC_INCLUDE_DIR}")
  message(STATUS "Mimalloc: debug lib: ${MIMALLOC_DEBUG_LIB}")
  message(STATUS "Mimalloc: release lib: ${MIMALLOC_RELEASE_LIB}")
else()
  message(STATUS "Mimalloc: not found")
endif()

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Mimalloc DEFAULT_MSG MIMALLOC_FOUND MIMALLOC_INCLUDE_DIR MIMALLOC_LIBRARIES)
