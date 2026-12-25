/* Test only. vgem allows dumb buffers on its primary node, scenefx accepts only render nodes. */
#include <stddef.h>
int drmGetNodeTypeFromFd(int fd) { (void)fd; return 2; }
char *drmGetRenderDeviceNameFromFd(int fd) { (void)fd; return NULL; }
