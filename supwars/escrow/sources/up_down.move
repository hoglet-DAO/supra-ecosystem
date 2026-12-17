/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::up_down`.
/// Signatures only; all function bodies abort.
module escrow::up_down {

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

    struct BlockedSet has drop, store {
        pairs: vector<u32>,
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

    struct HostPaid has drop, store {
        market: u64,
        round: u64,
        asset: address,
        host: address,
        amount: u64,
    }

    struct HostTiersChanged has drop, store {
        asset: address,
        mins: vector<u64>,
    }

    struct Hosted has copy, drop, store {
        m: escrow::up_down::Market,
        host: address,
        host_bps: u64,
        token: address,
        last_call: u64,
    }

    struct HostedFee has key {
        bps: u64,
        rounds: supra_framework::table::Table<escrow::up_down::RoundKey, u64>,
    }

    struct HostedFeeSet has drop, store {
        bps: u64,
    }

    struct HostedSet has drop, store {
        id: u64,
        pair: u32,
        secs: u64,
        symbol: supra_framework::string::String,
        active: bool,
        host: address,
        host_bps: u64,
        token: address,
    }

    struct Hosting has key {
        markets: supra_framework::table::Table<u64, escrow::up_down::Hosted>,
        next: u64,
        open: vector<u64>,
        blocked: vector<u32>,
        gate_asset: address,
        tiers: vector<escrow::up_down::Tier>,
    }

    struct Market has copy, drop, store {
        pair: u32,
        secs: u64,
        symbol: supra_framework::string::String,
        active: bool,
    }

    struct MarketSet has drop, store {
        idx: u64,
        pair: u32,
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
        up: u64,
        down: u64,
        calls: u64,
    }

    struct PriceKey has copy, drop, store {
        pair: u32,
        at: u64,
    }

    struct PriceRecorded has drop, store {
        pair: u32,
        at: u64,
        value: u128,
        ts_ms: u64,
        by: address,
        replaced: bool,
    }

    struct Px has copy, drop, store {
        value: u128,
        ts_ms: u64,
        frozen: bool,
    }

    struct RefPaid has drop, store {
        market: u64,
        round: u64,
        asset: address,
        referrer: address,
        player: address,
        amount: u64,
    }

    struct Referrals has key {
        of: supra_framework::table::Table<address, address>,
    }

    struct ReferrerSet has drop, store {
        player: address,
        referrer: address,
    }

    struct RoundKey has copy, drop, store {
        market: u64,
        round: u64,
        asset: address,
    }

    struct SettingsChanged has drop, store {
        fee_bps: u64,
        paused: bool,
    }

    struct State has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        fee_bps: u64,
        paused: bool,
        markets: vector<escrow::up_down::Market>,
        assets: vector<address>,
        mins: vector<u64>,
        pots: supra_framework::table::Table<escrow::up_down::RoundKey, escrow::up_down::Pot>,
        calls: supra_framework::table::Table<escrow::up_down::CallKey, escrow::up_down::Call>,
        mine: supra_framework::table::Table<address, vector<escrow::up_down::Mine>>,
        prices: supra_framework::table::Table<escrow::up_down::PriceKey, escrow::up_down::Px>,
    }

    struct Tier has copy, drop, store {
        name: supra_framework::string::String,
        min: u64,
        max_bps: u64,
        max_open: u64,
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

    #[view]
    public fun blocked(
        arg0: address
    ): vector<u32> {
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

    public entry fun call_ref(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: address,
        arg5: u8,
        arg6: u64,
        arg7: address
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
        arg4: address,
        arg5: vector<u8>,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun close_market(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun config(
        arg0: address
    ): (address, u64, bool, address, vector<address>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun features(): u64 {
        abort 0
    }

    #[view]
    public fun host_info(
        arg0: address,
        arg1: address
    ): (bool, supra_framework::string::String, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun host_limits(): (u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun host_market(
        arg0: &signer,
        arg1: address,
        arg2: u32,
        arg3: u64,
        arg4: vector<u8>,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun host_tiers(
        arg0: address
    ): (address, vector<supra_framework::string::String>, vector<u64>, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun hosted_fee_bps(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun hosted_markets(
        arg0: address
    ): (vector<u64>, vector<u32>, vector<u64>, vector<supra_framework::string::String>, vector<address>, vector<u64>, vector<address>) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun limits(): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun market(
        arg0: address,
        arg1: u64
    ): (bool, u32, u64, supra_framework::string::String, bool, address, u64, address, u64) {
        abort 0
    }

    #[view]
    public fun markets(
        arg0: address
    ): (vector<u32>, vector<u64>, vector<supra_framework::string::String>, vector<bool>) {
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
    public fun price_at(
        arg0: address,
        arg1: u32,
        arg2: u64
    ): (bool, u128, u64, bool) {
        abort 0
    }

    public entry fun record(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun referrer_of(
        arg0: address,
        arg1: address
    ): address {
        abort 0
    }

    #[view]
    public fun round_fee(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: address
    ): u64 {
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

    public entry fun set_blocked(
        arg0: &signer,
        arg1: address,
        arg2: vector<u32>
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

    public entry fun set_host_tiers(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<vector<u8>>,
        arg4: vector<u64>,
        arg5: vector<u64>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_hosted_fee(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_market(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u32,
        arg4: u64,
        arg5: vector<u8>,
        arg6: bool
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

    #[view]
    public fun share_of(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }
}
