/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::path`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::path {

    public fun decode_first_pool(arg0: vector<u8>): (address, address, u64) {
        abort 0
    }

    #[view]
    public fun encode_single_pool(arg0: address, arg1: u64, arg2: address): (vector<u8>) {
        abort 0
    }

    public fun get_first_pool(arg0: vector<u8>): (vector<u8>) {
        abort 0
    }

    public fun has_multiple_pools(arg0: vector<u8>): (bool) {
        abort 0
    }

    public fun num_pools(arg0: vector<u8>): (u64) {
        abort 0
    }

    public fun skip_token(arg0: vector<u8>): (vector<u8>) {
        abort 0
    }

    public fun to_address(arg0: vector<u8>, arg1: u64): (address) {
        abort 0
    }

    public fun to_uint64(arg0: vector<u8>, arg1: u64): (u64) {
        abort 0
    }

}
