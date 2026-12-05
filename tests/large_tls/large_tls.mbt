///|
extern "C" fn touch_tls(index : Int32) -> Int32 = "extism_test_touch_tls"

///|
/// Writes and reads the thread-local block of the C stub, so that the test program links it.
pub fn touch(index : Int32) -> Int32 {
  touch_tls(index)
}

///|
/// A module whose export `spin` loops forever: `(func (export "spin") (loop (br 0)))`.
pub fn spin_module() -> Bytes {
  b"\x00asm\x01\x00\x00\x00\x01\x04\x01\x60\x00\x00\x03\x02\x01\x00\x07\x08\x01\x04spin\x00\x00\x0a\x09\x01\x07\x00\x03\x40\x0c\x00\x0b\x0b"
}
