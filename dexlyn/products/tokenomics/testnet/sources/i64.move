/// Interface extracted from Supra testnet ABI for `0xe69f78dfe45eb243153c215cf214557b14424e543b570b25140daed185b0eb7f::i64`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::i64 {

    struct I64 has copy, drop, store {
        value: u64,
        is_negative: bool,
    }

    public fun from_i64(
        arg0: dexlyn_tokenomics::i64::I64
    ): (u64, bool) {
        abort 0
    }

    public fun from_u64(
        arg0: u64,
        arg1: bool
    ): dexlyn_tokenomics::i64::I64 {
        abort 0
    }

    public fun safe_add(
        arg0: dexlyn_tokenomics::i64::I64,
        arg1: dexlyn_tokenomics::i64::I64
    ): (u64, bool) {
        abort 0
    }

    public fun safe_mul(
        arg0: dexlyn_tokenomics::i64::I64,
        arg1: dexlyn_tokenomics::i64::I64
    ): (u64, bool) {
        abort 0
    }

    public fun safe_sub(
        arg0: dexlyn_tokenomics::i64::I64,
        arg1: dexlyn_tokenomics::i64::I64
    ): (u64, bool) {
        abort 0
    }

    public fun safe_subtract_or_add(
        arg0: u64,
        arg1: u64,
        arg2: bool
    ): u64 {
        abort 0
    }

    public fun safe_subtract_u64(
        arg0: u64,
        arg1: u64
    ): (u64, bool) {
        abort 0
    }

}
