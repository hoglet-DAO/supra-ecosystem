/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::migrate`.
/// Signatures only; all function bodies abort.
module dex::migrate {

    struct Moved has drop, store {
        owner: address,
        source: u8,
        source_pool: address,
        pool: address,
        asset_x: address,
        asset_y: address,
        taken_x: u64,
        taken_y: u64,
        in_x: u64,
        in_y: u64,
        back_x: u64,
        back_y: u64,
        lp: u64,
        fee_bps: u64,
        fee_paid: u64,
        unlock_at: u64,
        created: bool,
    }

    public(friend) fun assert_opens_at_price(
        arg0: address,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public(friend) fun assert_two(
        arg0: u64
    ) {
        abort 0
    }

    public(friend) fun check_start(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun deposit(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: supra_framework::fungible_asset::FungibleAsset,
        arg4: supra_framework::fungible_asset::FungibleAsset,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: bool
    ) {
        abort 0
    }

    public fun source_atmos(): u8 {
        abort 0
    }

    public fun source_dexlyn_v1(): u8 {
        abort 0
    }
}
