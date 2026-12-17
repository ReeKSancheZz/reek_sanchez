cmake_minimum_required(VERSION 3.16)
project(ds2-server VERSION 0.1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Build type
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Debug)
endif()

# Compiler flags
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    add_compile_options(-Wall -Wextra -Wpedantic)
    if(CMAKE_BUILD_TYPE STREQUAL "Debug")
        add_compile_options(-g -O0)
    else()
        add_compile_options(-O2)
    endif()
endif()

# =============================================================================
# Dependencies
# =============================================================================

set(ASIO_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/extern/asio/asio/include)
if(NOT EXISTS "${ASIO_INCLUDE_DIR}/asio.hpp")
    message(FATAL_ERROR "Asio not found. Clone with --recurse-submodules")
endif()

if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/extern/spdlog/CMakeLists.txt")
    message(FATAL_ERROR "spdlog not found. Clone with --recurse-submodules")
endif()
add_subdirectory(extern/spdlog)

find_package(OpenSSL REQUIRED)

# =============================================================================
# Main Server Library
# =============================================================================

set(SERVER_SOURCES
    # Core
    src/main.cpp
    src/server.cpp
    
    # Blaze Protocol
    src/blaze/packet.cpp
    src/blaze/tdf.cpp
    src/blaze/component.cpp
    
    # Network
    src/network/ssl_server.cpp
    src/network/client_connection.cpp
    src/network/qos_server.cpp
    
    # Components
    src/components/redirector.cpp
    src/components/authentication.cpp
    src/components/util.cpp
    src/components/game_manager.cpp
    
    # Utils
    src/utils/logger.cpp
    src/utils/config.cpp
)

set(SERVER_HEADERS
    # Core
    include/server.hpp
    
    # Blaze Protocol
    include/blaze/packet.hpp
    include/blaze/tdf.hpp
    include/blaze/component.hpp
    include/blaze/types.hpp
    
    # Network
    include/network/ssl_server.hpp
    include/network/client_connection.hpp
    include/network/qos_server.hpp
    
    # Components
    include/components/redirector.hpp
    include/components/authentication.hpp
    include/components/util.hpp
    include/components/game_manager.hpp
    
    # Utils
    include/utils/logger.hpp
    include/utils/config.hpp
)

add_executable(ds2-server ${SERVER_SOURCES} ${SERVER_HEADERS})

target_include_directories(ds2-server PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${ASIO_INCLUDE_DIR}
)

target_link_libraries(ds2-server PRIVATE
    OpenSSL::SSL
    OpenSSL::Crypto
    spdlog::spdlog
)

if(WIN32)
    target_link_libraries(ds2-server PRIVATE ws2_32 mswsock crypt32 bcrypt)
endif()

# Define ASIO_STANDALONE to use without Boost
target_compile_definitions(ds2-server PRIVATE
    ASIO_STANDALONE
    ASIO_NO_DEPRECATED
)

# =============================================================================
# Install
# =============================================================================

install(TARGETS ds2-server DESTINATION bin)

# =============================================================================
# Info
# =============================================================================

message(STATUS "")
message(STATUS "Dead Space 2 Server Emulator")
message(STATUS "  Version: ${PROJECT_VERSION}")
message(STATUS "  Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "  C++ Standard: ${CMAKE_CXX_STANDARD}")
message(STATUS "")
