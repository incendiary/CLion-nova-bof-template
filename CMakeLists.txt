cmake_minimum_required(VERSION 3.15)

# BOFs are Windows objects: on macOS and Linux, build with mingw-w64.
if(NOT CMAKE_HOST_WIN32 AND NOT CMAKE_TOOLCHAIN_FILE)
  set(CMAKE_SYSTEM_NAME Windows)
  if(NOT CMAKE_C_COMPILER)
    set(CMAKE_C_COMPILER x86_64-w64-mingw32-gcc)
  endif()
endif()

project(CLionBOFTemplate C)

# Set the C standard
set(CMAKE_C_STANDARD 11)

include_directories(${CMAKE_SOURCE_DIR})
add_compile_definitions(BOF)

# Compile every source to an object file without linking: each BOF has its own go().
file(GLOB BOF_SOURCES CONFIGURE_DEPENDS src/*.c examples/*/*.c tests/src/*.c)
add_library(bofs OBJECT ${BOF_SOURCES})

# Loadable objects for your own BOFs: <build>/<name>.x64.o and <name>.x86.o
find_program(MINGW_X64 x86_64-w64-mingw32-gcc)
find_program(MINGW_X86 i686-w64-mingw32-gcc)
if(MINGW_X64 AND MINGW_X86)
  file(GLOB USER_BOFS CONFIGURE_DEPENDS src/*.c)
  file(GLOB_RECURSE USER_HEADERS CONFIGURE_DEPENDS src/*.h)
  foreach(source ${USER_BOFS})
    get_filename_component(name ${source} NAME_WE)
    foreach(arch x64 x86)
      string(TOUPPER ${arch} ARCH)
      set(object ${CMAKE_BINARY_DIR}/${name}.${arch}.o)
      add_custom_command(
        OUTPUT ${object}
        COMMAND ${MINGW_${ARCH}} -c ${source} -o ${object} -I${CMAKE_SOURCE_DIR} -DBOF
        DEPENDS ${source} ${CMAKE_SOURCE_DIR}/beacon.h ${USER_HEADERS}
        VERBATIM)
      list(APPEND USER_OBJECTS ${object})
    endforeach()
  endforeach()
  add_custom_target(user_bofs ALL DEPENDS ${USER_OBJECTS})
else()
  message(WARNING "mingw-w64 not found for both architectures: no <name>.<arch>.o files will be built")
endif()
