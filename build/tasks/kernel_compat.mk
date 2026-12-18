# M811 old kernel host-tool compatibility. Host GCC defaults to -fno-common.
# This is included after vendor/cm/build/tasks/kernel.mk by build/core/Makefile.
MAKE_FLAGS += HOSTCFLAGS=-fcommon
