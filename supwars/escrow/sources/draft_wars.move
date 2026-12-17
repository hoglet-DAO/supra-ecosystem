/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::draft_wars`.
/// Signatures only; all function bodies abort.
module escrow::draft_wars {

    struct CoinInfo has copy, drop, store {
        symbol: supra_framework::string::String,
        kind: u8,
        active: bool,
    }

    struct CoinListed has drop, store {
        pair: u32,
        symbol: supra_framework::string::String,
        kind: u8,
        active: bool,
    }

    struct EntryTokens has key {
        list: vector<address>,
    }

    struct EntryTokensChanged has drop, store {
        list: vector<address>,
    }

    struct HostGate has key {
        asset: address,
        tiers: vector<escrow::draft_wars::Tier>,
    }

    struct HostTiersChanged has drop, store {
        asset: address,
        mins: vector<u64>,
    }

    struct League has store {
        host: address,
        name: supra_framework::string::String,
        asset: address,
        fee: u64,
        picks: u8,
        require_supra: bool,
        pool: vector<u32>,
        kinds: vector<u8>,
        starts_at: u64,
        ends_at: u64,
        host_bps: u64,
        fee_bps: u64,
        max_teams: u64,
        status: u8,
        teams: u64,
        total: u64,
        start_prices: vector<u128>,
        ratios: vector<u128>,
        cursor: u64,
        top: vector<u64>,
        top_scores: vector<u128>,
        paid: vector<u64>,
    }

    struct LeagueClosed has drop, store {
        id: u64,
        ratios: vector<u128>,
    }

    struct LeagueCreated has drop, store {
        id: u64,
        host: address,
        asset: address,
        fee: u64,
        picks: u8,
        starts_at: u64,
        ends_at: u64,
        pool: vector<u32>,
    }

    struct LeagueLocked has drop, store {
        id: u64,
        teams: u64,
        start_prices: vector<u128>,
    }

    struct LeagueLongOnly has drop, store {
        id: u64,
    }

    struct LeaguePaid has drop, store {
        id: u64,
        winners: vector<address>,
        scores: vector<u128>,
        amounts: vector<u64>,
        host_amount: u64,
        fee: u64,
    }

    struct LeagueRefunded has drop, store {
        id: u64,
        teams: u64,
    }

    struct LeagueRefunding has drop, store {
        id: u64,
        why: u8,
    }

    struct LeagueRules has key {
        by_league: supra_framework::table::Table<u64, escrow::draft_wars::Rules>,
    }

    struct LeagueRulesSet has drop, store {
        id: u64,
        payout: u8,
        min_teams: u64,
    }

    struct PayRedirected has drop, store {
        to: address,
        asset: address,
        amount: u64,
    }

    struct Rules has copy, drop, store {
        payout: u8,
        min_teams: u64,
    }

    struct SeatKey has copy, drop, store {
        league: u64,
        player: address,
    }

    struct SettingsChanged has drop, store {
        fee_bps: u64,
        paused: bool,
    }

    struct Sides has key {
        masks: supra_framework::table::Table<escrow::draft_wars::TeamKey, u64>,
        long_only: supra_framework::table::Table<u64, bool>,
    }

    struct State has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        fee_bps: u64,
        paused: bool,
        coins: supra_framework::table::Table<u32, escrow::draft_wars::CoinInfo>,
        coin_list: vector<u32>,
        next_id: u64,
        leagues: supra_framework::table::Table<u64, escrow::draft_wars::League>,
        teams: supra_framework::table::Table<escrow::draft_wars::TeamKey, escrow::draft_wars::Team>,
        seats: supra_framework::table::Table<escrow::draft_wars::SeatKey, u64>,
        active: vector<u64>,
    }

    struct Team has copy, drop, store {
        player: address,
        picks: vector<u8>,
        captain: u8,
    }

    struct TeamEntered has drop, store {
        id: u64,
        player: address,
        idx: u64,
        picks: vector<u32>,
        captain: u32,
        changed: bool,
    }

    struct TeamKey has copy, drop, store {
        league: u64,
        idx: u64,
    }

    struct TeamSides has drop, store {
        id: u64,
        idx: u64,
        shorts: u64,
    }

    struct Tier has copy, drop, store {
        name: supra_framework::string::String,
        min: u64,
        max_days: u64,
        max_picks: u8,
        max_host_bps: u64,
        max_open: u64,
    }

    public entry fun cancel_league(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun change_team(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u32>,
        arg4: u32
    ) {
        abort 0
    }

    public entry fun change_team_sides(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u32>,
        arg4: u32,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun coins(
        arg0: address
    ): (vector<u32>, vector<supra_framework::string::String>, vector<u8>, vector<bool>) {
        abort 0
    }

    #[view]
    public fun config(
        arg0: address
    ): (address, u64, bool, u64, address, vector<u64>) {
        abort 0
    }

    public entry fun crank(
        arg0: address,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun create_league(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: vector<u32>,
        arg9: bool,
        arg10: u64,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun create_league_at(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: vector<u32>,
        arg9: bool,
        arg10: u64,
        arg11: u64,
        arg12: u8,
        arg13: u64
    ) {
        abort 0
    }

    public entry fun create_league_sides(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: vector<u32>,
        arg9: bool,
        arg10: u64,
        arg11: u64,
        arg12: u8,
        arg13: u64,
        arg14: bool
    ) {
        abort 0
    }

    public entry fun enter(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u32>,
        arg4: u32
    ) {
        abort 0
    }

    public entry fun enter_sides(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u32>,
        arg4: u32,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun entry_tokens(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun features(): u64 {
        abort 0
    }

    #[view]
    public fun host_tiers(
        arg0: address
    ): (address, vector<supra_framework::string::String>, vector<u64>, vector<u64>, vector<u8>, vector<u64>, vector<u64>) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun league(
        arg0: address,
        arg1: u64
    ): (address, supra_framework::string::String, address, u64, u8, bool, vector<u32>, u64, u64, u64, u64, u64, u8, u64, u64) {
        abort 0
    }

    #[view]
    public fun league_results(
        arg0: address,
        arg1: u64
    ): (vector<u128>, vector<u128>, vector<u64>, vector<u128>, vector<u64>, u64) {
        abort 0
    }

    #[view]
    public fun league_rules(
        arg0: address,
        arg1: u64
    ): (u8, u64) {
        abort 0
    }

    #[view]
    public fun limits(): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun long_only(
        arg0: address,
        arg1: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun open_leagues(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun seat(
        arg0: address,
        arg1: u64,
        arg2: address
    ): (bool, u64) {
        abort 0
    }

    public entry fun set_coin(
        arg0: &signer,
        arg1: address,
        arg2: u32,
        arg3: vector<u8>,
        arg4: u8,
        arg5: bool
    ) {
        abort 0
    }

    public entry fun set_coins(
        arg0: &signer,
        arg1: address,
        arg2: vector<u32>,
        arg3: vector<vector<u8>>,
        arg4: vector<u8>,
        arg5: vector<bool>
    ) {
        abort 0
    }

    public entry fun set_entry_tokens(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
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
        arg6: vector<u8>,
        arg7: vector<u64>,
        arg8: vector<u64>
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
    public fun sides(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): vector<u64> {
        abort 0
    }

    public entry fun step(
        arg0: address,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun teams(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (vector<address>, vector<u32>, vector<u32>) {
        abort 0
    }
}
