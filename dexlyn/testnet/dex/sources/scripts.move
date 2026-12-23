/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::scripts`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::scripts {

    struct ProtocolFeesView has copy, drop {
        coin_type_x: supra_framework::type_info::TypeInfo,
        coin_type_y: supra_framework::type_info::TypeInfo,
        coin_type_curve: supra_framework::type_info::TypeInfo,
        lp_pool_object_addr: address,
        amount_a: u64,
        amount_b: u64,
    }

    public entry fun add_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun collect_protocol_fees_by_collector<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29>(
        arg0: &signer,
        arg1: u8
    ) {
        abort 0
    }

    public fun destructure_pool_protocol_fees(
        arg0: &dexlyn_swap::scripts::ProtocolFeesView
    ): (supra_framework::type_info::TypeInfo, supra_framework::type_info::TypeInfo, supra_framework::type_info::TypeInfo, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_accrued_protocol_fees<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29>(
        arg0: u8
    ): vector<dexlyn_swap::scripts::ProtocolFeesView> {
        abort 0
    }

    public entry fun register_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun register_pool_and_add_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun swap<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun swap_into<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun swap_unchecked<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_accrued_dao_fee<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun withdraw_dao_fee<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

}
