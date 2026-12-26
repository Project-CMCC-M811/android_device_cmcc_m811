# M811 old kernel host-tool compatibility. Host GCC defaults to -fno-common.
# This is included after vendor/cm/build/tasks/kernel.mk by build/core/Makefile.
MAKE_FLAGS += HOSTCFLAGS=-fcommon
# Only the M811 kernel consumes this private include directory.
MAKE_FLAGS += KCFLAGS=-I$(CURDIR)/../m811-build-inputs/kernel
