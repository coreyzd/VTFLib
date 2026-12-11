# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Release")
  file(REMOVE_RECURSE
  [[thumbnailer\CMakeFiles\vtfthumbnail_autogen.dir\AutogenUsed.txt]]
  [[thumbnailer\CMakeFiles\vtfthumbnail_autogen.dir\ParseCache.txt]]
  [[thumbnailer\vtfthumbnail_autogen]]
  )
endif()
