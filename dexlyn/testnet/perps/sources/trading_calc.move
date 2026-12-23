/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::trading_calc`.
/// Signatures only; all function bodies abort.
module dexlyn::trading_calc {

    public fun calculate_funding_fee(
        arg0: u64,
        arg1: bool,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: bool
    ): (u64, bool) {
        abort 0
    }

    public fun calculate_funding_fee_per_size(
        arg0: u64,
        arg1: bool,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: bool,
        arg6: u64
    ): (u64, bool) {
        abort 0
    }

    public fun calculate_funding_rate(
        arg0: u64,
        arg1: bool,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ): (u64, bool) {
        abort 0
    }

    public fun calculate_maker_taker_fee(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: bool
    ): u64 {
        abort 0
    }

    public fun calculate_new_price(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): u64 {
        abort 0
    }

    public fun calculate_partial_close_amounts(
        arg0: u64,
        arg1: u64,
        arg2: bool,
        arg3: u64
    ): (u64, u64) {
        abort 0
    }

    public fun calculate_pnl_without_fee(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: bool
    ): (u64, bool) {
        abort 0
    }

    public fun calculate_price_impact(
        arg0: u64,
        arg1: u64,
        arg2: bool,
        arg3: bool,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ): u64 {
        abort 0
    }

    public fun calculate_risk_fees(
        arg0: u64,
        arg1: u64,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: u64,
        arg7: u64,
        arg8: bool
    ): (u64, bool, u64, bool, u64) {
        abort 0
    }

    public fun calculate_rollover_fee(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public fun calculate_rollover_fee_delta(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public fun calculate_settle_amount(
        arg0: u64,
        arg1: bool,
        arg2: u64,
        arg3: bool
    ): (u64, bool) {
        abort 0
    }

}
