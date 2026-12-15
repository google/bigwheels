# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

if(NOT DEFINED COMPILER OR NOT DEFINED SOURCE OR NOT DEFINED OUTPUT_FILE)
    message(FATAL_ERROR "CompileShader.cmake requires COMPILER, SOURCE, and OUTPUT_FILE")
endif()

set(_command "${COMPILER}")
list(APPEND _command ${COMPILER_FLAGS})
foreach(_include_dir IN LISTS INCLUDE_DIRS)
    list(APPEND _command -I "${_include_dir}")
endforeach()
list(APPEND _command -Fo "${OUTPUT_FILE}" "${SOURCE}")

message(STATUS "Running shader compiler: ${_command}")
execute_process(COMMAND ${_command} RESULT_VARIABLE _result)
if(NOT "${_result}" STREQUAL "0")
    message(FATAL_ERROR "Shader compiler failed with result ${_result}. Re-run this command to reproduce: ${_command}")
endif()
