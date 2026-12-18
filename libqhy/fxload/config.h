// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#define PACKAGE_VERSION "1.0.29"
#define FXLOAD_VERSION PACKAGE_VERSION " (libusb)"
#define HAVE_GETOPT 1
#define HAVE_SYSLOG 1
#define HAVE_STRINGS_H 1
#define PRINTF_FORMAT(a, b) __attribute__((format(printf, a, b)))
