/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::rewards`.
/// Signatures only; all function bodies abort.
module dex::rewards {

    struct Boosts has key {
        m30: u64,
        m90: u64,
        m1y: u64,
        early_bps: u64,
        early_until: u64,
    }

    struct BoostsSet has drop, store {
        id: u64,
        m30: u64,
        m90: u64,
        m1y: u64,
        early_bps: u64,
        early_until: u64,
    }

    struct BoostsView has copy, drop, store {
        id: u64,
        m30: u64,
        m90: u64,
        m1y: u64,
        early_bps: u64,
        early_until: u64,
    }

    struct Campaign has key {
        id: u64,
        pool: address,
        reward: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        store: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        funder: address,
        funder_lock: u64,
        start: u64,
        end: u64,
        cancelled: bool,
        delisted: bool,
        funded: u64,
        unstreamed: u64,
        last: u64,
        idle: u64,
        acc: u256,
        total_weight: u128,
        joined: u64,
        paid: u64,
        returned: u64,
        lost: u64,
        entries: supra_framework::table::Table<u64, dex::rewards::Entry>,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct CampaignCreated has drop, store {
        id: u64,
        pool: address,
        reward: address,
        funder: address,
        funder_lock: u64,
        start: u64,
        end: u64,
        amount: u64,
        fee: u64,
    }

    struct CampaignView has copy, drop, store {
        id: u64,
        pool: address,
        reward: address,
        funder: address,
        funder_lock: u64,
        start: u64,
        end: u64,
        cancelled: bool,
        funded: u64,
        unstreamed: u64,
        idle: u64,
        total_weight: u128,
        joined: u64,
        paid: u64,
        balance: u64,
        delisted: bool,
        lost: u64,
        returned: u64,
    }

    struct Cancelled has drop, store {
        id: u64,
        refund: u64,
    }

    struct Claimed has drop, store {
        id: u64,
        lock: u64,
        owner: address,
        amount: u64,
    }

    struct Config has key {
        operator: address,
        pending_operator: address,
        treasury: address,
        fee: u64,
        paused: bool,
        require_lock: bool,
        min_lock_bps: u64,
        next: u64,
        campaigns: supra_framework::table::Table<u64, address>,
        live: supra_framework::table::Table<address, vector<u64>>,
    }

    struct ConfigChanged has drop, store {
        operator: address,
        pending_operator: address,
        treasury: address,
        fee: u64,
        paused: bool,
        require_lock: bool,
        min_lock_bps: u64,
    }

    struct Delisted has drop, store {
        id: u64,
        pool: address,
    }

    struct Drops has drop, store {
        id: u64,
        lock: u64,
        day: u64,
    }

    struct Entry has drop, store {
        owner: address,
        lp: u64,
        weight: u128,
        acc: u256,
        owed: u64,
        claimed: u64,
    }

    struct Expiry has key {
        days: vector<u64>,
        head: u64,
        weight: supra_framework::table::Table<u64, u128>,
        lp: supra_framework::table::Table<u64, u128>,
        accs: supra_framework::table::Table<u64, u256>,
        ends: supra_framework::table::Table<u64, u64>,
    }

    struct FeeUsdChanged has drop, store {
        cents: u64,
    }

    struct HookTookMore has drop, store {
        id: u64,
        asked: u64,
        taken: u64,
    }

    struct Joined has drop, store {
        id: u64,
        lock: u64,
        owner: address,
        lp: u64,
        weight: u128,
    }

    struct Next has key {
        id: u64,
    }

    struct NftRules has key {
        collection: address,
        tiers: vector<u64>,
        holders_only: bool,
        held: supra_framework::table::Table<u64, vector<address>>,
        used: supra_framework::table::Table<address, u64>,
        base: supra_framework::table::Table<u64, u128>,
        locks: vector<u64>,
    }

    struct NftRulesSet has drop, store {
        id: u64,
        collection: address,
        tiers: vector<u64>,
        holders_only: bool,
    }

    struct NftV1 has key {
        creator: address,
        collection: supra_framework::string::String,
        ids: supra_framework::table::Table<address, 0x3::token::TokenId>,
    }

    struct NftV1Set has drop, store {
        id: u64,
        creator: address,
        collection: supra_framework::string::String,
    }

    struct NftView has copy, drop, store {
        id: u64,
        collection: address,
        tiers: vector<u64>,
        holders_only: bool,
    }

    struct NftsSet has drop, store {
        id: u64,
        lock: u64,
        nfts: vector<address>,
        weight: u128,
    }

    struct Reclaimed has drop, store {
        id: u64,
        amount: u64,
    }

    struct Renewed has drop, store {
        id: u64,
        lock: u64,
        owner: address,
        lp: u64,
        weight: u128,
        day: u64,
    }

    struct Round has key {
        prev: u64,
        number: u64,
        queued: bool,
    }

    struct RoundContinued has drop, store {
        id: u64,
        prev: u64,
        number: u64,
        queued: bool,
        rolled: u64,
    }

    struct RoundView has copy, drop, store {
        id: u64,
        prev: u64,
        next: u64,
        number: u64,
        queued: bool,
    }

    struct Rules has key {
        days: vector<u64>,
        mults: vector<u64>,
        early_bps: u64,
        early_until: u64,
        min_left: u64,
        cap_bps: u64,
        cap_lp: u128,
        joined_lp: u128,
    }

    struct RulesSet has drop, store {
        id: u64,
        days: vector<u64>,
        mults: vector<u64>,
        early_bps: u64,
        early_until: u64,
        min_left: u64,
        cap_bps: u64,
        cap_lp: u128,
    }

    struct RulesView has copy, drop, store {
        id: u64,
        days: vector<u64>,
        mults: vector<u64>,
        early_bps: u64,
        early_until: u64,
        min_left: u64,
        cap_bps: u64,
        cap_lp: u128,
        joined_lp: u128,
    }

    struct ToppedUp has drop, store {
        id: u64,
        who: address,
        amount: u64,
    }

    struct UntilSet has drop, store {
        id: u64,
    }

    struct UntilView has copy, drop, store {
        id: u64,
        weight: u128,
        joined_lp: u128,
        days: vector<u64>,
        weights: vector<u128>,
        lps: vector<u128>,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun add_nfts(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun add_nfts_v1(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun boosts(
        arg0: u64
    ): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun boosts_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::BoostsView> {
        abort 0
    }

    #[view]
    public fun campaign(
        arg0: u64
    ): dex::rewards::CampaignView {
        abort 0
    }

    #[view]
    public fun campaigns(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::CampaignView> {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun cap_raise_min(
        arg0: u64
    ): u64 {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, address, u64, bool, bool, u64) {
        abort 0
    }

    public entry fun continue_round(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u64>,
        arg6: u64,
        arg7: bool
    ) {
        abort 0
    }

    public entry fun create(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun create_custom(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64
    ) {
        abort 0
    }

    public entry fun create_farm(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: bool
    ) {
        abort 0
    }

    public entry fun create_farm_nft(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: bool,
        arg15: address,
        arg16: vector<u64>,
        arg17: bool
    ) {
        abort 0
    }

    public entry fun create_farm_nft_v1(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: bool,
        arg15: address,
        arg16: supra_framework::string::String,
        arg17: vector<u64>,
        arg18: bool
    ) {
        abort 0
    }

    public entry fun create_steps(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64
    ) {
        abort 0
    }

    public entry fun delist(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun drop_nft(
        arg0: u64,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun ends_of(
        arg0: u64,
        arg1: vector<u64>
    ): vector<u64> {
        abort 0
    }

    public entry fun extend_and_join(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun extend_and_join_nft(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<address>
    ) {
        abort 0
    }

    public entry fun extend_and_join_nft_v1(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<supra_framework::string::String>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun extend_and_renew(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun fee_now(): (u64, u64, u128) {
        abort 0
    }

    public entry fun join(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun join_many(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun join_nft(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun join_nft_v1(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ) {
        abort 0
    }

    public entry fun lock_and_create(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64
    ) {
        abort 0
    }

    public entry fun lock_and_create_farm(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: bool
    ) {
        abort 0
    }

    public entry fun lock_and_create_farm_nft(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: bool,
        arg18: address,
        arg19: vector<u64>,
        arg20: bool
    ) {
        abort 0
    }

    public entry fun lock_and_create_farm_nft_v1(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: bool,
        arg18: address,
        arg19: supra_framework::string::String,
        arg20: vector<u64>,
        arg21: bool
    ) {
        abort 0
    }

    public entry fun lock_and_join(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun lock_and_join_nft(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<address>
    ) {
        abort 0
    }

    public entry fun lock_and_join_nft_v1(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<supra_framework::string::String>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun min_lock_bps(): u64 {
        abort 0
    }

    #[view]
    public fun moved_locks(
        arg0: u64,
        arg1: u64
    ): (vector<u64>, u64) {
        abort 0
    }

    #[view]
    public fun multipliers(): (vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun nft_check(
        arg0: u64,
        arg1: address,
        arg2: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun nft_check_v1(
        arg0: u64,
        arg1: address,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<u64>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun nft_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::NftView> {
        abort 0
    }

    #[view]
    public fun nft_rules(
        arg0: u64
    ): (bool, address, vector<u64>, bool) {
        abort 0
    }

    #[view]
    public fun nft_v1(
        arg0: u64
    ): (bool, address, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun nfts_of(
        arg0: u64,
        arg1: vector<u64>
    ): vector<vector<address>> {
        abort 0
    }

    #[view]
    public fun pending(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun pool_campaigns(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun positions(
        arg0: u64,
        arg1: vector<u64>
    ): (vector<bool>, vector<u128>, vector<u64>, vector<u64>) {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun reclaim(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun renew(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun round(
        arg0: u64
    ): (u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun rounds_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::RoundView> {
        abort 0
    }

    #[view]
    public fun rules(
        arg0: u64
    ): (bool, vector<u64>, vector<u64>, u64, u64, u64, u64, u128, u128) {
        abort 0
    }

    #[view]
    public fun rules_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::RulesView> {
        abort 0
    }

    public entry fun set_cap(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_farm_nft(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: vector<u64>,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun set_farm_nft_v1(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: vector<u64>,
        arg5: bool
    ) {
        abort 0
    }

    public entry fun set_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_fee_usd(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_min_lock_bps(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_require_lock(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun top_up(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun until_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::rewards::UntilView> {
        abort 0
    }

    #[view]
    public fun v1_key(
        arg0: u64,
        arg1: supra_framework::string::String
    ): address {
        abort 0
    }

    #[view]
    public fun v1_names(
        arg0: u64,
        arg1: vector<address>
    ): (vector<supra_framework::string::String>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun weight_for(
        arg0: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun weight_in(
        arg0: u64,
        arg1: u64
    ): u128 {
        abort 0
    }
}
