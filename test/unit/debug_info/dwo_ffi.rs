#[no_mangle]
pub extern "C" fn answer() -> u32 {
    dwo_lib::answer()
}
