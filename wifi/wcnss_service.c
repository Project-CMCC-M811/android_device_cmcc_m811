/* SPDX-License-Identifier: Apache-2.0
 * CMCC M811, LT7423 V1 only. OpenAI Codex.
 * The stock board's WCNSS core powers up on the first open. Leave the
 * calibration transfer to the kernel and ueventd, never copy it to data.
 */
#include <fcntl.h>
#include <sys/stat.h>
#include <unistd.h>

static int valid(const char *path, off_t size) {
    struct stat st;
    return !stat(path, &st) && S_ISREG(st.st_mode) &&
           (size ? st.st_size == size : st.st_size > 0);
}

int main(void) {
    if (!valid("/firmware/image/wcnss.mdt", 0) ||
        !valid("/m811-radio/nv/WCNSS_qcom_cfg.ini", 6216) ||
        !valid("/m811-radio/nv/WCNSS_qcom_wlan_nv.bin", 29816))
        return 1;
    int fd = open("/dev/wcnss_wlan", O_RDWR | O_CLOEXEC);
    if (fd == -1)
        return 2;
    return close(fd) < 0 ? 3 : 0;
}
