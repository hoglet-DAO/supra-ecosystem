/// Interface derived from the project testnet source for `hoglet_intents_core::bcs_input`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::bcs_input {

    struct Cursor has drop {
        data: vector<u8>,
        offset: u64,
    }

    public fun new_cursor(data: vector<u8>): Cursor {
        abort 0
    }

    public fun offset(cur: &Cursor): u64 {
        abort 0
    }

    public fun remaining(cur: &Cursor): u64 {
        abort 0
    }

    public fun is_eof(cur: &Cursor): bool {
        abort 0
    }

    public fun read_u8(cur: &mut Cursor): u8 {
        abort 0
    }

    public fun read_bool(cur: &mut Cursor): bool {
        abort 0
    }

    public fun read_u16(cur: &mut Cursor): u16 {
        abort 0
    }

    public fun read_u64(cur: &mut Cursor): u64 {
        abort 0
    }

    public fun read_u256(cur: &mut Cursor): u256 {
        abort 0
    }

    public fun read_address(cur: &mut Cursor): address {
        abort 0
    }

    public fun read_uleb(cur: &mut Cursor): u64 {
        abort 0
    }

    public fun read_bytes(cur: &mut Cursor, max_len: u64): vector<u8> {
        abort 0
    }

    public fun read_address_vec(cur: &mut Cursor, max_len: u64): vector<address> {
        abort 0
    }

    public fun read_u64_vec(cur: &mut Cursor, max_len: u64): vector<u64> {
        abort 0
    }

    public fun read_nested_bytes(cur: &mut Cursor, max_outer: u64, max_inner: u64): vector<vector<u8>> {
        abort 0
    }

    public fun read_nested_addresses(cur: &mut Cursor, max_outer: u64, max_inner: u64): vector<vector<address>> {
        abort 0
    }

}
