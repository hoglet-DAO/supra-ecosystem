/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::fee_distributor`.
/// Signatures only; all function bodies abort.
module dexlyn::fee_distributor {

    struct DepositFeeEvent has drop, store {
        lp_amount: u64,
        stake_amount: u64,
        dev_amount: u64,
    }

    struct DepositFeeEventV2 has drop, store {
        lp_amount: u64,
        stake_amount: u64,
        dev_amount: u64,
        asset_type: supra_framework::type_info::TypeInfo,
        timestamp: u64,
    }

    struct FeeDistributorInfo<phantom T0> has key {
        lp_weight: u64,
        stake_weight: u64,
        dev_weight: u64,
        total_weight: u64,
    }

    public fun collect_protocol_fees<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun deposit_fee_with_rebate<T0>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: address
    ) {
        abort 0
    }

    public fun get_accumulated_protocol_fees<T0>(): u64 {
        abort 0
    }

    public fun initialize<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun set_dev_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_lp_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_stake_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun withdraw_fee_dev<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun withdraw_fee_houselp_all<T0>(): supra_framework::coin::Coin<T0> {
        abort 0
    }

    public fun withdraw_fee_stake<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
