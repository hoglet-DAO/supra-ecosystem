/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::i64`.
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
