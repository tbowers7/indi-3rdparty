# QHY firmware loader

`fxload.c`, `ezusb.c`, and `ezusb.h` come from the [libusb
v1.0.29 examples](https://github.com/libusb/libusb/tree/v1.0.29/examples).
The only source difference is trailing whitespace in a comment in `ezusb.h`.
They are GPL-2.0-or-later. See COPYING and the individual source headers.

The helper supports Cypress FX3 devices, including the QHY294 Pro's `1618:c296`
bootloader identity. The generated Linux udev rules invoke the private helper
using libusb's bus/device selector. The distribution's `/sbin/fxload` is left
available for other hardware. The firmware files remain supplied by the QHY SDK.
