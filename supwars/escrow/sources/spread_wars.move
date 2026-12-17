/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::spread_wars`.
/// Signatures only; all function bodies abort.
module escrow::spread_wars {

    struct Added has drop, store {
        market: u64,
        round: u64,
        asset: address,
        player: address,
        amount: u64,
        total: u64,
    }

    struct AssetsSet has drop, store {
        assets: vector<address>,
        mins: vector<u64>,
    }

    struct Call has copy, drop, store {
        side: u8,
        amount: u64,
        claimed: bool,
    }

    struct CallKey has copy, drop, store {
        market: u64,
        round: u64,
        asset: address,
        player: address,
    }

    struct Called has drop, store {
        market: u64,
        round: u64,
        asset: address,
        player: address,
        side: u8,
        amount: u64,
    }

    struct CancelPenaltySet has drop, store {
        bps: u64,
    }

    struct Cancelled has drop, store {
        market: u64,
        round: u64,
        asset: address,
        player: address,
        amount: u64,
        penalty: u64,
    }

    struct Cancels has key {
        bps: u64,
    }

    struct Claimed has drop, store {
        market: u64,
        round: u64,
        asset: address,
        player: address,
        amount: u64,
        fee: u64,
        why: u8,
    }

    struct LineSet has drop, store {
        market: u64,
        round: u64,
        fav: u8,
        line_bps: u64,
        by: address,
    }

    struct Market has copy, drop, store {
        a: u32,
        b: u32,
        secs: u64,
        symbol: supra_framework::string::String,
        active: bool,
    }

    struct MarketSet has drop, store {
        idx: u64,
        a: u32,
        b: u32,
        secs: u64,
        symbol: supra_framework::string::String,
        active: bool,
    }

    struct Mine has copy, drop, store {
        market: u64,
        round: u64,
        asset: address,
    }

    struct Pot has copy, drop, store {
        cover: u64,
        fade: u64,
        calls: u64,
    }

    struct PotKey has copy, drop, store {
        market: u64,
        round: u64,
        asset: address,
    }

    struct Round has copy, drop, store {
        fav: u8,
        line_bps: u64,
        open_set: bool,
        a_open: u128,
        b_open: u128,
        open_ms: u64,
        close_set: bool,
        a_close: u128,
        b_close: u128,
        close_ms: u64,
        frozen: bool,
    }

    struct RoundFees has key {
        by: supra_framework::table::Table<escrow::spread_wars::RoundKey, u64>,
    }

    struct RoundKey has copy, drop, store {
        market: u64,
        round: u64,
    }

    struct SetterChanged has drop, store {
        setter: address,
    }

    struct SettingsChanged has drop, store {
        fee_bps: u64,
        paused: bool,
    }

    struct Snapshot has drop, store {
        market: u64,
        round: u64,
        which: u8,
        a: u128,
        b: u128,
        ts_ms: u64,
        by: address,
        replaced: bool,
    }

    struct State has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        setter: address,
        fee_bps: u64,
        paused: bool,
        markets: vector<escrow::spread_wars::Market>,
        assets: vector<address>,
        mins: vector<u64>,
        rounds: supra_framework::table::Table<escrow::spread_wars::RoundKey, escrow::spread_wars::Round>,
        pots: supra_framework::table::Table<escrow::spread_wars::PotKey, escrow::spread_wars::Pot>,
        calls: supra_framework::table::Table<escrow::spread_wars::CallKey, escrow::spread_wars::Call>,
        mine: supra_framework::table::Table<address, vector<escrow::spread_wars::Mine>>,
    }

    public entry fun add_call(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: address,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun call(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: address,
        arg5: u8,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    #[view]
    public fun cancel_penalty_bps(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    #[view]
    public fun config(
        arg0: address
    ): (address, address, u64, bool, address, vector<address>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun features(): u64 {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun limits(): (u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun markets(
        arg0: address
    ): (vector<u32>, vector<u32>, vector<u64>, vector<supra_framework::string::String>, vector<bool>) {
        abort 0
    }

    #[view]
    public fun my_calls(
        arg0: address,
        arg1: address
    ): (vector<u64>, vector<u64>, vector<address>, vector<u8>, vector<u64>, vector<bool>) {
        abort 0
    }

    #[view]
    public fun pot(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun round(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (bool, u8, u64, bool, u128, u128, u64, bool, u128, u128, u64, bool) {
        abort 0
    }

    public entry fun set_assets(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_cancel_penalty(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_line(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u8,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun set_market(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u32,
        arg4: u32,
        arg5: u64,
        arg6: vector<u8>,
        arg7: bool
    ) {
        abort 0
    }

    public entry fun set_setter(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_settings(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun snapshot(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u8
    ) {
        abort 0
    }
}
