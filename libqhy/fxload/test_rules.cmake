# SPDX-License-Identifier: GPL-2.0-or-later
file(READ "${RULES}" rules)
string(FIND "${rules}" "/sbin/fxload" legacy_loader)
string(FIND "${rules}" [=[-D $env{DEVNAME}]=] legacy_selector)
set(selector [=[-p $env{BUSNUM},$env{DEVNUM}]=])
string(FIND "${rules}" "${LOADER_INSTALL_PATH} -t fx3 -I ${FIRMWARE_DIR}/QHY294PRO.img ${selector}" qhy294)
if (NOT legacy_loader EQUAL -1 OR NOT legacy_selector EQUAL -1 OR qhy294 EQUAL -1)
  message(FATAL_ERROR "Generated QHY firmware rules use an incorrect loader, selector, or firmware path")
endif()

# The help output requires no USB device. fxload exits nonzero after printing it.
execute_process(COMMAND "${LOADER}" -h OUTPUT_VARIABLE help ERROR_VARIABLE help_error)
if (NOT "${help}${help_error}" MATCHES "fx3")
  message(FATAL_ERROR "QHY firmware loader does not advertise FX3 support")
endif()

execute_process(COMMAND "${LOADER}" -V RESULT_VARIABLE version_result
  OUTPUT_VARIABLE version OUTPUT_STRIP_TRAILING_WHITESPACE)
if (NOT version_result EQUAL 0 OR NOT version STREQUAL "1.0.29 (libusb)")
  message(FATAL_ERROR "QHY firmware loader must report a reproducible upstream version")
endif()
