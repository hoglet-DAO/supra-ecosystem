/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::core`.
/// Signatures only (not original source); all function bodies abort.
module leoex::core {

    struct DexProxy has key {
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct Escrow has store {
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct FeesView has copy, drop {
        paused: bool,
        otc_create: u64,
        otc_edit: u64,
        otc_extend_per_week: u64,
        otc_counter: u64,
        repo_create: u64,
        repo_edit: u64,
        repo_extend_per_week: u64,
        repo_counter: u64,
        message: u64,
        ido_launch_flat: u64,
        otc_fee_bps: u64,
        repo_fee_bps: u64,
        ido_fee_bps: u64,
    }

    struct HistKey has copy, drop, store {
        user: address,
        kind: u8,
        id: u64,
    }

    struct HistLine has copy, drop, store {
        kind: u8,
        id: u64,
        role: u8,
        token_a: address,
        a_out: u64,
        a_in: u64,
        token_b: address,
        b_out: u64,
        b_in: u64,
        first_at: u64,
        updated_at: u64,
        index: u64,
    }

    struct History has key {
        lines: supra_framework::table::Table<leoex::core::HistKey, leoex::core::HistLine>,
        order: supra_framework::table::Table<leoex::core::UserIdx, leoex::core::HistKey>,
        counts: supra_framework::table::Table<address, u64>,
    }

    struct HistoryWritten has drop, store {
        user: address,
        kind: u8,
        id: u64,
        line: leoex::core::HistLine,
    }

    struct IdoLimitsView has copy, drop {
        hardcap_min: u64,
        supply_min: u64,
        supply_max: u64,
        pool_bps_min: u64,
        pool_bps_max: u64,
        pool_bps_step: u64,
        dev_launch_base_bps: u64,
        dev_share_max_bps: u64,
        unlock_bps: u64,
        k_min: u64,
        k_max: u64,
        k_step: u64,
        softcap_div: u64,
        window_days: u64,
        early_launch_last_days: u64,
        vest_min_months: u64,
        vest_max_months: u64,
        month_secs: u64,
        max_wallet_min_bps: u64,
        links_min: u64,
        links_max: u64,
        name_max_bytes: u64,
        symbol_max_bytes: u64,
        desc_max_bytes: u64,
        link_max_bytes: u64,
        dex_fee_bps: u64,
        dex_deadline_secs: u64,
    }

    struct IndexList has store {
        items: supra_framework::table::Table<u64, u64>,
        pos: supra_framework::table::Table<u64, u64>,
        len: u64,
    }

    struct InvitedIndex has key {
        lists: supra_framework::table::Table<leoex::core::InvitedKey, leoex::core::IndexList>,
    }

    struct InvitedKey has copy, drop, store {
        kind: u8,
        wallet: address,
    }

    struct LogoUpdated has drop, store {
        token: address,
        logo_url: supra_framework::string::String,
    }

    struct MessagePosted has drop, store {
        kind: u8,
        id: u64,
        index: u64,
        author: address,
        is_owner: bool,
        reply_to: u64,
        text: supra_framework::string::String,
    }

    struct Msg has copy, drop, store {
        author: address,
        is_owner: bool,
        reply_to: u64,
        posted_at: u64,
        text: supra_framework::string::String,
    }

    struct MsgKey has copy, drop, store {
        kind: u8,
        id: u64,
        index: u64,
    }

    struct NoCoin {
        dummy_field: bool,
    }

    struct OtcLimitsView has copy, drop {
        offer_days: u64,
        extend_max_weeks: u64,
        min_fill_bps_min: u64,
        private_max: u64,
        counter_min_secs: u64,
        page_max: u64,
        msg_max_bytes: u64,
    }

    struct PrivateList has copy, drop, store {
        addrs: vector<address>,
        bps: vector<u64>,
    }

    struct RepoLimitsView has copy, drop {
        min_coll_bps: u64,
        max_coll_bps: u64,
        claim_line_bps: u64,
        deadline_share_bps: u64,
        stale_fallback_secs: u64,
        apr_base_bps: u64,
        apr_risk_num: u64,
        one_taker_min_days: u64,
        one_taker_max_days: u64,
        partial_min_days: u64,
        partial_max_days: u64,
        listing_days: u64,
        extend_max_weeks: u64,
        extend_min_term_days: u64,
        min_fill_bps_min: u64,
        private_max: u64,
        counter_min_secs: u64,
        oracle_stale_ms: u64,
        usdc: address,
        usdt: address,
    }

    struct RepoTokens has key {
        usdc: address,
        usdt: address,
    }

    struct Stats has key {
        deals_completed: supra_framework::aggregator_v2::Aggregator<u64>,
        traders: supra_framework::aggregator_v2::Aggregator<u64>,
    }

    struct ThreadKey has copy, drop, store {
        kind: u8,
        id: u64,
    }

    struct Threads has key {
        counts: supra_framework::table::Table<leoex::core::ThreadKey, u64>,
        msgs: supra_framework::table::Table<leoex::core::MsgKey, leoex::core::Msg>,
    }

    struct TokenDelisted has drop, store {
        token: address,
    }

    struct TokenFullView has copy, drop {
        token: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        decimals: u8,
        listed: bool,
        has_coin: bool,
        coin_type: supra_framework::string::String,
        logo_url: supra_framework::string::String,
        open_offers: u64,
    }

    struct TokenIndex has key {
        n: u64,
        at: supra_framework::table::Table<u64, address>,
        known: supra_framework::table::Table<address, bool>,
    }

    struct TokenInfo has store {
        listed: bool,
        has_coin: bool,
        coin_type: supra_framework::type_info::TypeInfo,
        logo_url: supra_framework::string::String,
        open_offers: supra_framework::aggregator_v2::Aggregator<u64>,
    }

    struct TokenList has key {
        tokens: supra_framework::table::Table<address, leoex::core::TokenInfo>,
    }

    struct TokenListed has drop, store {
        token: address,
        has_coin: bool,
        coin_type: supra_framework::string::String,
        logo_url: supra_framework::string::String,
    }

    struct TokenView has copy, drop {
        token: address,
        listed: bool,
        has_coin: bool,
        coin_type: supra_framework::string::String,
        logo_url: supra_framework::string::String,
        open_offers: u64,
    }

    struct UserIdx has copy, drop, store {
        user: address,
        index: u64,
    }

    public fun assert_not_paused(
    ) {
        abort 0
    }

    public fun atmos_weights(
    ): vector<u64> {
        abort 0
    }

    public fun bps(
    ): u64 {
        abort 0
    }

    public(friend) fun collect_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun counter_min_secs(
    ): u64 {
        abort 0
    }

    public fun day_secs(
    ): u64 {
        abort 0
    }

    public fun dead(
    ): address {
        abort 0
    }

    public entry fun delist_token(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public(friend) fun deposit_supra(
        arg0: address,
        arg1: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>
    ) {
        abort 0
    }

    public fun dex_deadline_secs(
    ): u64 {
        abort 0
    }

    public fun dex_fee_bps(
    ): u64 {
        abort 0
    }

    public fun dex_ids(
    ): (u8, u8, u8) {
        abort 0
    }

    public fun dex_proxy_address(
    ): address {
        abort 0
    }

    public fun dex_proxy_balances(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public(friend) fun dex_proxy_signer(
    ): signer {
        abort 0
    }

    public fun escrow_address(
        arg0: &leoex::core::Escrow
    ): address {
        abort 0
    }

    public fun escrow_balance(
        arg0: &leoex::core::Escrow,
        arg1: address
    ): u64 {
        abort 0
    }

    public(friend) fun escrow_deposit(
        arg0: &leoex::core::Escrow,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    public(friend) fun escrow_pay(
        arg0: &leoex::core::Escrow,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun escrow_pay_fee(
        arg0: &leoex::core::Escrow,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun escrow_signer(
        arg0: &leoex::core::Escrow
    ): signer {
        abort 0
    }

    public(friend) fun escrow_withdraw(
        arg0: &leoex::core::Escrow,
        arg1: address,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun fee_of(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_balance<T0>(
        arg0: address,
        arg1: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_dex_proxy(
    ): address {
        abort 0
    }

    #[view]
    public fun get_fees(
    ): leoex::core::FeesView {
        abort 0
    }

    #[view]
    public fun get_history(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<leoex::core::HistLine> {
        abort 0
    }

    #[view]
    public fun get_history_line(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): supra_framework::option::Option<leoex::core::HistLine> {
        abort 0
    }

    #[view]
    public fun get_ido_invest_fee(
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_ido_limits(
    ): leoex::core::IdoLimitsView {
        abort 0
    }

    #[view]
    public fun get_messages(
        arg0: u8,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): vector<leoex::core::Msg> {
        abort 0
    }

    #[view]
    public fun get_otc_limits(
    ): leoex::core::OtcLimitsView {
        abort 0
    }

    #[view]
    public fun get_repo_limits(
    ): leoex::core::RepoLimitsView {
        abort 0
    }

    #[view]
    public fun get_stats(
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_supra_price(
    ): (bool, bool, u256, u64) {
        abort 0
    }

    #[view]
    public fun get_token(
        arg0: address
    ): (bool, bool, supra_framework::string::String, supra_framework::string::String, u64) {
        abort 0
    }

    #[view]
    public fun get_tokens(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::core::TokenView>) {
        abort 0
    }

    #[view]
    public fun get_tokens_v2(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::core::TokenFullView>) {
        abort 0
    }

    public fun hist_line_flows(
        arg0: &leoex::core::HistLine
    ): (u64, u64, u64, u64) {
        abort 0
    }

    public(friend) fun history_add(
        arg0: address,
        arg1: u8,
        arg2: u64,
        arg3: u8,
        arg4: address,
        arg5: u64,
        arg6: u64,
        arg7: address,
        arg8: u64,
        arg9: u64
    ) {
        abort 0
    }

    #[view]
    public fun history_count(
        arg0: address
    ): u64 {
        abort 0
    }

    public fun ido_decimals(
    ): u8 {
        abort 0
    }

    public fun ido_dev_launch_base(
    ): u64 {
        abort 0
    }

    public fun ido_dev_share_max_bps(
    ): u64 {
        abort 0
    }

    public fun ido_early_launch_last_days(
    ): u64 {
        abort 0
    }

    public fun ido_fee_bps(
    ): u64 {
        abort 0
    }

    public fun ido_flat_fee(
    ): u64 {
        abort 0
    }

    public fun ido_hardcap_min(
    ): u64 {
        abort 0
    }

    public fun ido_invest_fee(
    ): u64 {
        abort 0
    }

    public fun ido_k_rule(
    ): (u64, u64, u64) {
        abort 0
    }

    public fun ido_links_range(
    ): (u64, u64) {
        abort 0
    }

    public fun ido_max_wallet_min_bps(
    ): u64 {
        abort 0
    }

    public fun ido_pool_bps_rule(
    ): (u64, u64, u64) {
        abort 0
    }

    public fun ido_softcap_div(
    ): u64 {
        abort 0
    }

    public fun ido_supply_range(
    ): (u64, u64) {
        abort 0
    }

    public fun ido_unlock_bps(
    ): u64 {
        abort 0
    }

    public fun ido_vest_months(
    ): (u64, u64) {
        abort 0
    }

    public fun ido_window_days(
    ): u64 {
        abort 0
    }

    public entry fun index_tokens(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun init_invited(
        arg0: &signer
    ) {
        abort 0
    }

    public(friend) fun invited_add(
        arg0: u8,
        arg1: &vector<address>,
        arg2: u64
    ) {
        abort 0
    }

    public fun invited_page(
        arg0: u8,
        arg1: address,
        arg2: u64,
        arg3: u64
    ): (u64, vector<u64>) {
        abort 0
    }

    public(friend) fun invited_remove(
        arg0: u8,
        arg1: &vector<address>,
        arg2: u64
    ) {
        abort 0
    }

    public fun is_known(
        arg0: address
    ): bool {
        abort 0
    }

    public fun is_listed(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_listed_view(
        arg0: address
    ): bool {
        abort 0
    }

    public fun is_repo_stable(
        arg0: address
    ): bool {
        abort 0
    }

    public fun is_valid_ido_logo(
        arg0: &vector<u8>
    ): bool {
        abort 0
    }

    public fun is_valid_link(
        arg0: &vector<u8>
    ): bool {
        abort 0
    }

    public fun kinds(
    ): (u8, u8, u8) {
        abort 0
    }

    public(friend) fun list_add(
        arg0: &mut leoex::core::IndexList,
        arg1: u64
    ) {
        abort 0
    }

    public fun list_all(
        arg0: &leoex::core::IndexList
    ): vector<u64> {
        abort 0
    }

    public fun list_at(
        arg0: &leoex::core::IndexList,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun list_contains(
        arg0: &leoex::core::IndexList,
        arg1: u64
    ): bool {
        abort 0
    }

    public entry fun list_fa(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public fun list_len(
        arg0: &leoex::core::IndexList
    ): u64 {
        abort 0
    }

    public(friend) fun list_new(
    ): leoex::core::IndexList {
        abort 0
    }

    public fun list_page(
        arg0: &leoex::core::IndexList,
        arg1: u64,
        arg2: u64
    ): vector<u64> {
        abort 0
    }

    public entry fun list_pair<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun list_remove(
        arg0: &mut leoex::core::IndexList,
        arg1: u64
    ) {
        abort 0
    }

    public fun message_fee(
    ): u64 {
        abort 0
    }

    public fun min_fill_bps_min(
    ): u64 {
        abort 0
    }

    public fun month_secs(
    ): u64 {
        abort 0
    }

    public(friend) fun new_escrow(
    ): leoex::core::Escrow {
        abort 0
    }

    public fun now(
    ): u64 {
        abort 0
    }

    public fun offer_days(
    ): u64 {
        abort 0
    }

    public fun oracle_price(
    ): u256 {
        abort 0
    }

    public fun oracle_read(
    ): (bool, u256) {
        abort 0
    }

    public fun otc_counter_fee(
    ): u64 {
        abort 0
    }

    public fun otc_create_fee(
    ): u64 {
        abort 0
    }

    public fun otc_edit_fee(
    ): u64 {
        abort 0
    }

    public fun otc_extend_fee(
    ): u64 {
        abort 0
    }

    public fun otc_extend_max_weeks(
    ): u64 {
        abort 0
    }

    public fun otc_fee_bps(
    ): u64 {
        abort 0
    }

    public fun page_max(
    ): u64 {
        abort 0
    }

    public fun paused(
    ): bool {
        abort 0
    }

    public fun private_addrs(
        arg0: &leoex::core::PrivateList
    ): vector<address> {
        abort 0
    }

    public fun private_alloc(
        arg0: &leoex::core::PrivateList,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public fun private_contains(
        arg0: &leoex::core::PrivateList,
        arg1: address
    ): bool {
        abort 0
    }

    public fun private_index(
        arg0: &leoex::core::PrivateList,
        arg1: address
    ): u64 {
        abort 0
    }

    public fun private_len(
        arg0: &leoex::core::PrivateList
    ): u64 {
        abort 0
    }

    public fun private_max(
    ): u64 {
        abort 0
    }

    public(friend) fun private_new(
        arg0: address,
        arg1: vector<address>,
        arg2: vector<u64>
    ): leoex::core::PrivateList {
        abort 0
    }

    public fun private_shares(
        arg0: &leoex::core::PrivateList
    ): vector<u64> {
        abort 0
    }

    public fun repo_apr_base_bps(
    ): u64 {
        abort 0
    }

    public fun repo_apr_risk_num(
    ): u64 {
        abort 0
    }

    public fun repo_claim_line_bps(
    ): u64 {
        abort 0
    }

    public fun repo_counter_fee(
    ): u64 {
        abort 0
    }

    public fun repo_create_fee(
    ): u64 {
        abort 0
    }

    public fun repo_deadline_share_bps(
    ): u64 {
        abort 0
    }

    public fun repo_edit_fee(
    ): u64 {
        abort 0
    }

    public fun repo_extend_fee(
    ): u64 {
        abort 0
    }

    public fun repo_extend_max_weeks(
    ): u64 {
        abort 0
    }

    public fun repo_extend_min_term_days(
    ): u64 {
        abort 0
    }

    public fun repo_fee_bps(
    ): u64 {
        abort 0
    }

    public fun repo_listing_days(
    ): u64 {
        abort 0
    }

    public fun repo_max_coll_bps(
    ): u64 {
        abort 0
    }

    public fun repo_min_coll_bps(
    ): u64 {
        abort 0
    }

    public fun repo_one_taker_days(
    ): (u64, u64) {
        abort 0
    }

    public fun repo_partial_days(
    ): (u64, u64) {
        abort 0
    }

    public fun repo_stale_fallback_secs(
    ): u64 {
        abort 0
    }

    public(friend) fun stat_deal_completed(
    ) {
        abort 0
    }

    public fun supra_fa(
    ): address {
        abort 0
    }

    public(friend) fun take<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun take_repo(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun take_supra(
        arg0: &signer,
        arg1: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun text_limits(
    ): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun thread_count(
        arg0: u8,
        arg1: u64
    ): u64 {
        abort 0
    }

    public(friend) fun thread_post(
        arg0: &signer,
        arg1: u8,
        arg2: u64,
        arg3: bool,
        arg4: vector<u8>,
        arg5: u64
    ): u64 {
        abort 0
    }

    public(friend) fun token_open_dec(
        arg0: address
    ) {
        abort 0
    }

    public(friend) fun token_open_inc(
        arg0: address
    ) {
        abort 0
    }

    public fun treasury(
    ): address {
        abort 0
    }

    public entry fun update_logo(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public fun usd_value(
        arg0: address,
        arg1: u64,
        arg2: u256
    ): u256 {
        abort 0
    }

    #[view]
    public fun version(
    ): u64 {
        abort 0
    }

    public fun year_secs(
    ): u64 {
        abort 0
    }
}
