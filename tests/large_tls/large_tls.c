/* A thread-local block of 512 KiB. glibc counts the static thread-local storage of a program against
   the stack size of each thread that it creates with a given size; Zig's undefined behavior sanitizer
   runtime, for example, adds 256 KiB of it to a debug program. */

#include <stdint.h>

static _Thread_local uint8_t block[512 * 1024];

int32_t
extism_test_touch_tls(int32_t index)
{
  block[index] = 1;
  return block[index];
}
