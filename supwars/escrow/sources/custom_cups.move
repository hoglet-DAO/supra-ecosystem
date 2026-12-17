/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::custom_cups`.
/// Signatures only; all function bodies abort.
module escrow::custom_cups {

    struct Cancelled has drop, store {
        comp_id: vector<u8>,
    }

    struct Config has key {
        cap: supra_framework::account::SignerCapability,
        referee: vector<u8>,
        fee_to: address,
        cups: supra_framework::table::Table<vector<u8>, escrow::custom_cups::Cup>,
        pots: supra_framework::table::Table<vector<u8>, escrow::custom_cups::Pot>,
    }

    struct Configured has drop, store {
        referee: vector<u8>,
        fee_to: address,
    }

    struct Cup has store {
        asset: address,
        entry_fee: u64,
        min_players: u64,
        max_entries: u64,
        closes_at: u64,
        fee_bps: u64,
        hold_asset: address,
        min_hold: u64,
        status: u8,
        total: u64,
        players: vector<address>,
        entries: supra_framework::table::Table<address, u64>,
    }

    struct Entered has drop, store {
        comp_id: vector<u8>,
        player: address,
        entries: u64,
        total: u64,
    }

    struct Held has key {
        owed: supra_framework::table::Table<escrow::custom_cups::HeldKey, u64>,
    }

    struct HeldClaimed has drop, store {
        who: address,
        asset: address,
        amount: u64,
    }

    struct HeldKey has copy, drop, store {
        asset: address,
        who: address,
    }

    struct Opened has drop, store {
        comp_id: vector<u8>,
        asset: address,
        entry_fee: u64,
        fee_bps: u64,
        hold_asset: address,
        min_hold: u64,
        closes_at: u64,
    }

    struct PayoutHeld has drop, store {
        comp_id: vector<u8>,
        who: address,
        asset: address,
        amount: u64,
    }

    struct Pot has drop, store {
        asset: address,
        amount: u64,
        funder: address,
        closes_at: u64,
        status: u8,
    }

    struct PrizeFunded has drop, store {
        comp_id: vector<u8>,
        asset: address,
        amount: u64,
        total: u64,
        funder: address,
    }

    struct PrizeReturned has drop, store {
        comp_id: vector<u8>,
        asset: address,
        amount: u64,
        funder: address,
    }

    struct RefundTaken has drop, store {
        comp_id: vector<u8>,
        player: address,
        amount: u64,
    }

    struct Settled has drop, store {
        comp_id: vector<u8>,
        winners: vector<address>,
        amounts: vector<u64>,
        fee: u64,
        prize_asset: address,
        prize_amounts: vector<u64>,
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun claim_held(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun comp_entries(
        arg0: address,
        arg1: vector<u8>,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun configure(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address
    ) {
        abort 0
    }

    public entry fun enter(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: address,
        arg10: u64,
        arg11: vector<u8>
    ) {
        abort 0
    }

    public entry fun fund_prize(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_comp(
        arg0: address,
        arg1: vector<u8>
    ): (address, u64, u64, u64, u64, u64, u8, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_config(
        arg0: address
    ): (bool, vector<u8>, address) {
        abort 0
    }

    #[view]
    public fun get_prize(
        arg0: address,
        arg1: vector<u8>
    ): (bool, address, u64, address, u8) {
        abort 0
    }

    #[view]
    public fun held(
        arg0: address,
        arg1: address,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun prize_refund(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_mine(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun settle(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<address>,
        arg4: vector<u64>,
        arg5: vector<u8>
    ) {
        abort 0
    }
}
