# Install script for directory: C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "C:/Program Files (x86)/VTFLib")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "CMAKE_OBJDUMP-NOTFOUND")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/<CMAKE_INSTALL_DATAROOTDIR>/doc/libjpeg-turbo/examples" TYPE FILE FILES
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/drawImage.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/drawImage.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/generalInterfaceExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/generalInterfaceExamples.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/generalInterfaceTiledExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/generalInterfaceTiledExamples.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/lowLevelIoExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/lowLevelIoExamples.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/main.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/namespaceAlias.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/previewImageExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/previewImageExamples.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/rgbaInterfaceExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/rgbaInterfaceExamples.h"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/rgbaInterfaceTiledExamples.cpp"
    "C:/Users/corey.holt/Projects/VTFLib/thirdparty/openexr/src/examples/rgbaInterfaceTiledExamples.h"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/openexr/src/examples/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
