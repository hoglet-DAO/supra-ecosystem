/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::utils`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::utils {

    public fun encode_3(arg0: address, arg1: razor_libs::i256::I256, arg2: razor_libs::i256::I256): (vector<u8>) {
        abort 0
    }

    public fun get_amount_in(arg0: u64, arg1: u64, arg2: u64): (u64) {
        abort 0
    }

    public fun get_amount_out(arg0: u64, arg1: u64, arg2: u64): (u64) {
        abort 0
    }

    public fun position_key(arg0: address, arg1: razor_libs::i256::I256, arg2: razor_libs::i256::I256): (vector<u8>) {
        abort 0
    }

    #[view]
    public fun quote(arg0: u64, arg1: u64, arg2: u64): (u64) {
        abort 0
    }

    public fun sum_vector(arg0: &vector<u256>): (u256) {
        abort 0
    }

}
