/// Interface extracted from Supra mainnet ABI for `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61::pad`.
/// Signatures only; all function bodies abort.
module floor::pad {

    struct AtmosChanged has drop, store {
        on: bool,
        fee_bps: u64,
        harvest_bps: u64,
        vault_bps: u64,
        min_harvest: u64,
        keep_tokens: bool,
    }

    struct AtmosConfig has key {
        on: bool,
        fee_bps: u64,
        harvest_bps: u64,
        vault_bps: u64,
        min_harvest: u64,
        keep_tokens: bool,
    }

    struct AtmosGraduated has drop, store {
        id: u64,
        pool: address,
        supra: u64,
        tokens: u64,
        lp: u64,
        fee_bps: u64,
        time: u64,
    }

    struct AtmosPool has drop, store {
        pool: address,
        lp_meta: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        supra_meta: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        inv0: u128,
        harvested: u64,
        to_vault: u64,
        burned: u64,
        seeded_supra: u64,
        seeded_tokens: u64,
        kept: u64,
    }

    struct AtmosPools has key {
        by_id: supra_framework::table::Table<u64, floor::pad::AtmosPool>,
    }

    struct AtmosView has copy, drop {
        id: u64,
        pool: address,
        lp: u64,
        supra: u64,
        tokens: u64,
        pending: u64,
        harvested: u64,
        to_vault: u64,
        burned: u64,
        kept: u64,
    }

    struct BlockChanged has drop, store {
        who: address,
        on: bool,
        time: u64,
    }

    struct Blocked has key {
        list: vector<address>,
    }

    struct Boost has copy, drop, store {
        until: u64,
        total: u64,
        count: u64,
        last_by: address,
    }

    struct BoostTerms has copy, drop, key {
        on: bool,
        lift_min: u64,
        lift_vault_bps: u64,
        front_cents: u64,
        front_vault_bps: u64,
        bump_cents: u64,
        bump_secs: u64,
        bump_vault_bps: u64,
        badge_secs: u64,
    }

    struct BoostTermsChanged has drop, store {
        on: bool,
        lift_min: u64,
        lift_vault_bps: u64,
        front_cents: u64,
        front_vault_bps: u64,
        bump_cents: u64,
        bump_secs: u64,
        bump_vault_bps: u64,
        badge_secs: u64,
    }

    struct BoostView has copy, drop {
        id: u64,
        lift_total: u64,
        lift_count: u64,
        lift_until: u64,
        front_until: u64,
        bump_until: u64,
    }

    struct Boosted has drop, store {
        id: u64,
        kind: u8,
        buyer: address,
        octas: u64,
        to_vault: u64,
        to_platform: u64,
        until: u64,
        time: u64,
    }

    struct Boosts has key {
        by_key: supra_framework::table::Table<u64, floor::pad::Boost>,
    }

    struct Caps has key {
        wallet_bps: u64,
        creator_bps: u64,
        per_token: supra_framework::table::Table<u64, u64>,
    }

    struct CapsChanged has drop, store {
        wallet_bps: u64,
        creator_bps: u64,
    }

    struct ClaimSwars has key {
        on: bool,
        swap_bps: u64,
        burn_bps: u64,
        slip_bps: u64,
        treasury_swars: bool,
        used: u64,
        bought: u64,
        burned: u64,
    }

    struct ClaimSwarsChanged has drop, store {
        on: bool,
        swap_bps: u64,
        burn_bps: u64,
        slip_bps: u64,
        treasury_swars: bool,
    }

    struct Config has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        platform: address,
        prizes: address,
        launch_cents: u64,
        grad_cents: u64,
        paused: bool,
        all_paused: bool,
        guardian_until: u64,
        count: u64,
        tokens: supra_framework::table::Table<u64, floor::pad::Token>,
        by_meta: supra_framework::table::Table<address, u64>,
    }

    struct CreatorBlocked has drop, store {
        who: address,
        on: bool,
    }

    struct CreatorChanged has drop, store {
        id: u64,
        from: address,
        to: address,
        time: u64,
    }

    struct CreatorFrozen has drop, store {
        id: u64,
        on: bool,
    }

    struct CreatorOffered has drop, store {
        id: u64,
        from: address,
        to: address,
        time: u64,
    }

    struct CreatorOffers has key {
        to: supra_framework::table::Table<u64, address>,
    }

    struct CreatorTerms has key {
        handover: bool,
        renounce: bool,
        details: bool,
        frozen: supra_framework::table::Table<u64, bool>,
        blocked: supra_framework::table::Table<address, bool>,
    }

    struct CreatorTermsChanged has drop, store {
        handover: bool,
        renounce: bool,
        details: bool,
    }

    struct Details has copy, drop, store {
        description: supra_framework::string::String,
        links: vector<floor::pad::Link>,
    }

    struct DetailsChanged has drop, store {
        id: u64,
        creator: address,
        time: u64,
    }

    struct DexChanged has drop, store {
        on: bool,
        fee_bps: u64,
    }

    struct DexConfig has key {
        on: bool,
        fee_bps: u64,
    }

    struct DexGraduated has drop, store {
        id: u64,
        pool: address,
        supra: u64,
        tokens: u64,
        lp: u64,
        fee_bps: u64,
        time: u64,
    }

    struct ExtraView has copy, drop {
        id: u64,
        cap_bps: u64,
        lock_creator: address,
        lock_tokens: u64,
        lock_until: u64,
    }

    struct FeeMills has key {
        ext: u64,
        offer: u64,
        renounce: u64,
        seat_mode: u8,
        seat_val: u64,
    }

    struct FeeMillsChanged has drop, store {
        ext: u64,
        offer: u64,
        renounce: u64,
        seat_mode: u8,
        seat_val: u64,
    }

    struct Graduated has drop, store {
        id: u64,
        pool_supra: u64,
        pool_tokens: u64,
        burned: u64,
        vault: u64,
        time: u64,
    }

    struct GuardianChanged has drop, store {
        all_paused: bool,
        guardian_until: u64,
    }

    struct Harvested has drop, store {
        id: u64,
        who: address,
        lp: u64,
        supra: u64,
        to_vault: u64,
        to_platform: u64,
        burned: u64,
        kept: u64,
        time: u64,
    }

    struct HumanStart has key {
        secs: u64,
        pk: vector<u8>,
        creator_end: bool,
        per_token: supra_framework::table::Table<u64, u64>,
    }

    struct HumanStartChanged has drop, store {
        secs: u64,
        pk: vector<u8>,
        creator_end: bool,
    }

    struct HumanStartEnded has drop, store {
        id: u64,
        by: address,
        time: u64,
    }

    struct LaunchTax has key {
        bps: u64,
        secs: u64,
        per_token: supra_framework::table::Table<u64, floor::pad::TaxTerms>,
    }

    struct LaunchTaxChanged has drop, store {
        bps: u64,
        secs: u64,
    }

    struct Launched has drop, store {
        id: u64,
        creator: address,
        meta: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        target: u64,
        fee: u64,
        time: u64,
    }

    struct Link has copy, drop, store {
        label: supra_framework::string::String,
        url: supra_framework::string::String,
    }

    struct Lock has drop, store {
        creator: address,
        tokens: u64,
        until: u64,
    }

    struct Locked has drop, store {
        id: u64,
        creator: address,
        tokens: u64,
        until: u64,
        time: u64,
    }

    struct Locks has key {
        by_id: supra_framework::table::Table<u64, floor::pad::Lock>,
    }

    struct LpBurn has key {
        on: bool,
    }

    struct LpBurnChanged has drop, store {
        on: bool,
    }

    struct LpBurned has drop, store {
        id: u64,
        pool: address,
        lp: u64,
        time: u64,
    }

    struct Metas has key {
        details: supra_framework::table::Table<u64, floor::pad::Details>,
    }

    struct OperatorChanged has drop, store {
        from: address,
        to: address,
    }

    struct OperatorProposed has drop, store {
        to: address,
    }

    struct PaidInSwars has drop, store {
        id: u64,
        wallets: u64,
        supra: u64,
        swars: u64,
        burned: u64,
        time: u64,
    }

    struct PaidOut has drop, store {
        id: u64,
        who: address,
        tokens: u64,
        supra: u64,
        take: u64,
        by: address,
        left: u64,
        time: u64,
    }

    struct Payout has store {
        bps: u64,
        net: supra_framework::table::Table<address, u64>,
        pos: u64,
        pot: u64,
        left: u64,
        paid: u64,
        wallets: u64,
        closes: u64,
        sink: u8,
        swept: bool,
        take: u64,
        window: u64,
        creator: u64,
        cut: u64,
        taken: u64,
    }

    struct PayoutCreatorChanged has drop, store {
        creator_bps: u64,
    }

    struct PayoutOpened has drop, store {
        id: u64,
        pot: u64,
        pos: u64,
        closes: u64,
        cut: u64,
        taken: u64,
        creator: address,
        time: u64,
    }

    struct PayoutSwept has drop, store {
        id: u64,
        supra: u64,
        sink: u8,
        burned: u64,
        time: u64,
    }

    struct PayoutTerms has key {
        on: bool,
        lo: u64,
        hi: u64,
        def: u64,
        window_secs: u64,
        sink: u8,
        auto_pay: bool,
        by_id: supra_framework::table::Table<u64, floor::pad::Payout>,
        take: u64,
        keeper: address,
        creator: u64,
        pending: u64,
    }

    struct PayoutTermsChanged has drop, store {
        on: bool,
        lo: u64,
        hi: u64,
        def: u64,
        window_secs: u64,
        sink: u8,
        auto_pay: bool,
    }

    struct PendingOperator has key {
        to: address,
    }

    struct RecordMoved has drop, store {
        id: u64,
        from: address,
        to: address,
        tokens: u64,
        time: u64,
    }

    struct Redeemed has drop, store {
        id: u64,
        who: address,
        tokens: u64,
        supra: u64,
        vault: u64,
        circulating: u64,
        time: u64,
    }

    struct RescueDaysChanged has drop, store {
        days: u64,
    }

    struct RescueWindow has key {
        days: u64,
        per_token: supra_framework::table::Table<u64, u64>,
    }

    struct Rescued has drop, store {
        id: u64,
        vault: u64,
        circulating: u64,
        time: u64,
    }

    struct SeatFees has key {
        offer: u64,
        renounce: u64,
    }

    struct SeatFeesChanged has drop, store {
        offer: u64,
        renounce: u64,
    }

    struct SeatSigner has key {
        pk: vector<u8>,
    }

    struct SeatSignerChanged has drop, store {
        pk: vector<u8>,
    }

    struct SettingsChanged has drop, store {
        platform: address,
        prizes: address,
        launch_cents: u64,
        grad_cents: u64,
        paused: bool,
    }

    struct StrandedVault has drop, store {
        id: u64,
        to_reserve: u64,
        to_prizes: u64,
        prizes: address,
        time: u64,
    }

    struct Sunset has key {
        days: u64,
        ext_days: u64,
        ext_fee: u64,
        swars_mode: u8,
        swars_val: u64,
        per_token: supra_framework::table::Table<u64, u64>,
        extended: supra_framework::table::Table<u64, bool>,
        done: supra_framework::table::Table<u64, bool>,
    }

    struct SunsetAdded has drop, store {
        id: u64,
        until: u64,
        time: u64,
    }

    struct SunsetDone has drop, store {
        id: u64,
        caller: address,
        to_vault: u64,
        vault: u64,
        burned: u64,
        circulating: u64,
        time: u64,
    }

    struct SunsetExtended has drop, store {
        id: u64,
        creator: address,
        until: u64,
        fee: u64,
        swars: u64,
        time: u64,
    }

    struct SunsetTermsChanged has drop, store {
        days: u64,
        ext_days: u64,
        ext_fee: u64,
        swars_mode: u8,
        swars_val: u64,
    }

    struct SunsetView has copy, drop {
        id: u64,
        until: u64,
        extended: bool,
        done: bool,
    }

    struct SwapBox has key {
        cap: supra_framework::account::SignerCapability,
    }

    struct SwarsPaid has drop, store {
        what: u8,
        id: u64,
        who: address,
        swars: u64,
        burned: u64,
        to_platform: u64,
        price: u128,
        supra_worth: u64,
        time: u64,
    }

    struct SwarsPay has key {
        on: bool,
        swars: address,
        pool: address,
        feeder: address,
        burn_bps: u64,
        guard_bps: u64,
        launch_mode: u8,
        launch_val: u64,
        front_mode: u8,
        front_val: u64,
        bump_mode: u8,
        bump_val: u64,
        banner_min: u64,
        ref_price: u128,
        ref_at: u64,
        posted: u128,
        posted_at: u64,
        burned: u64,
        to_platform: u64,
    }

    struct SwarsPayChanged has drop, store {
        on: bool,
        swars: address,
        pool: address,
        feeder: address,
        burn_bps: u64,
        guard_bps: u64,
        launch_mode: u8,
        launch_val: u64,
        front_mode: u8,
        front_val: u64,
        bump_mode: u8,
        bump_val: u64,
        banner_min: u64,
    }

    struct SwarsPricePosted has drop, store {
        price: u128,
        time: u64,
    }

    struct SweepSplit has key {
        treasury_bps: u64,
        burn_bps: u64,
    }

    struct SweepSplitChanged has drop, store {
        treasury_bps: u64,
        burn_bps: u64,
    }

    struct TaxTerms has copy, drop, store {
        bps: u64,
        secs: u64,
    }

    struct TaxView has copy, drop {
        bps: u64,
        secs: u64,
    }

    struct Token has store {
        id: u64,
        creator: address,
        meta: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        burn: supra_framework::fungible_asset::BurnRef,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        uri: supra_framework::string::String,
        created: u64,
        stage: u8,
        v0: u64,
        vs: u64,
        vt: u64,
        target: u64,
        vault: u64,
        circulating: u64,
        pool_supra: u64,
        pool_tokens: u64,
        burned: u64,
        volume: u64,
        trades: u64,
        creator_paid: u64,
        supra_price: u128,
    }

    struct TokenView has copy, drop {
        id: u64,
        creator: address,
        meta: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        uri: supra_framework::string::String,
        created: u64,
        stage: u8,
        v0: u64,
        vs: u64,
        vt: u64,
        target: u64,
        vault: u64,
        circulating: u64,
        pool_supra: u64,
        pool_tokens: u64,
        burned: u64,
        volume: u64,
        trades: u64,
        creator_paid: u64,
        supra_price: u128,
        early_sell_bps: u64,
        stock: u64,
    }

    struct Traded has drop, store {
        id: u64,
        who: address,
        buy: bool,
        stage: u8,
        supra: u64,
        tokens: u64,
        vault: u64,
        circulating: u64,
        vs: u64,
        vt: u64,
        pool_supra: u64,
        pool_tokens: u64,
        time: u64,
    }

    struct Unboosted has drop, store {
        id: u64,
        kind: u8,
        time: u64,
    }

    struct Unlocked has drop, store {
        id: u64,
        creator: address,
        tokens: u64,
        time: u64,
    }

    public entry fun accept_creator(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun accept_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun add_sunset(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun atmos_config(
        arg0: address
    ): (bool, u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun atmos_pools(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::AtmosView> {
        abort 0
    }

    public fun atmos_view(
        arg0: &floor::pad::AtmosView
    ): (u64, address, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun backed(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun blocked(
        arg0: address
    ): vector<address> {
        abort 0
    }

    public entry fun boost(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun boost_quote(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun boost_standing(
        arg0: address,
        arg1: u64,
        arg2: u8
    ): (u64, u64, u64, address) {
        abort 0
    }

    public entry fun boost_swars(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun boost_terms(
        arg0: address
    ): (bool, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    public fun boost_view(
        arg0: &floor::pad::BoostView
    ): (u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun boosts(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::BoostView> {
        abort 0
    }

    public entry fun burn_dex_lp(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun buy(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun buy_claim_take(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun buy_claim_take_min(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun buy_through(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun buy_through_with_pass(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun buy_with_pass(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun caps(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun claim_all(
        arg0: &signer,
        arg1: address,
        arg2: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun claim_swars(
        arg0: address
    ): (bool, u64, u64, u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun claim_take_pending(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun claim_take_quote(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun config(
        arg0: address
    ): (address, address, address, u64, u64, bool, u64, address, bool, u64) {
        abort 0
    }

    #[view]
    public fun creator_offer(
        arg0: address,
        arg1: u64
    ): address {
        abort 0
    }

    #[view]
    public fun creator_stopped(
        arg0: address,
        arg1: u64,
        arg2: address
    ): (bool, bool) {
        abort 0
    }

    #[view]
    public fun creator_terms(
        arg0: address
    ): (bool, bool, bool) {
        abort 0
    }

    #[view]
    public fun details(
        arg0: address,
        arg1: u64
    ): floor::pad::Details {
        abort 0
    }

    public fun details_description(
        arg0: &floor::pad::Details
    ): supra_framework::string::String {
        abort 0
    }

    public fun details_link(
        arg0: &floor::pad::Details,
        arg1: u64
    ): (supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    public fun details_links(
        arg0: &floor::pad::Details
    ): u64 {
        abort 0
    }

    #[view]
    public fun dex_config(
        arg0: address
    ): (bool, u64) {
        abort 0
    }

    #[view]
    public fun dex_lp(
        arg0: address,
        arg1: u64
    ): (u64, u64, u64) {
        abort 0
    }

    public entry fun end_human_start(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun extend_sunset(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun extend_sunset_swars(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public fun extra_cap_bps(
        arg0: &floor::pad::ExtraView
    ): u64 {
        abort 0
    }

    public fun extra_lock(
        arg0: &floor::pad::ExtraView
    ): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun extras(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::ExtraView> {
        abort 0
    }

    #[view]
    public fun features(): u64 {
        abort 0
    }

    #[view]
    public fun fee_mills(
        arg0: address
    ): (u64, u64, u64, u8, u64) {
        abort 0
    }

    #[view]
    public fun fee_quotes(
        arg0: address
    ): (u64, u64, u64) {
        abort 0
    }

    public entry fun harvest(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun harvest_all(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun harvest_range(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun human_start(
        arg0: address
    ): (u64, vector<u8>, bool) {
        abort 0
    }

    #[view]
    public fun human_until(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<u64> {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun launch(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun launch_and_buy(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<u8>>,
        arg8: u64,
        arg9: u64,
        arg10: u64
    ) {
        abort 0
    }

    public entry fun launch_and_buy_swars(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<u8>>,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun launch_and_buy_vault(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<u8>>,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun launch_and_buy_vault_swars(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<u8>>,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64
    ) {
        abort 0
    }

    #[view]
    public fun launch_quote(
        arg0: address
    ): (u64, u64, u128) {
        abort 0
    }

    #[view]
    public fun launch_tax(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun launch_with(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun lock(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun lp_burn(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun move_record(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun offer_creator(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun offer_creator_paid(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: vector<u8>,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun offer_creator_swars(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: vector<u8>,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun pause_all(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun pay_out(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun payout(
        arg0: address,
        arg1: u64
    ): (bool, u64, u64, u64, u64, u64, u64, u64, u8, bool) {
        abort 0
    }

    #[view]
    public fun payout_fixed(
        arg0: address,
        arg1: u64
    ): (u64, u64, u8) {
        abort 0
    }

    #[view]
    public fun payout_keeper(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun payout_nets(
        arg0: address,
        arg1: u64,
        arg2: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun payout_share(
        arg0: address,
        arg1: u64,
        arg2: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun payout_split(
        arg0: address,
        arg1: u64
    ): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun payout_split_terms(
        arg0: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun payout_take(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun payout_terms(
        arg0: address
    ): (bool, u64, u64, u64, u64, u8, bool) {
        abort 0
    }

    #[view]
    public fun pending_operator(
        arg0: address
    ): address {
        abort 0
    }

    public entry fun pool_buy(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun pool_sell(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun post_swars_price(
        arg0: &signer,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }

    #[view]
    public fun quote_buy(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun quote_buy_through(
        arg0: address,
        arg1: u64,
        arg2: address,
        arg3: u64
    ): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun quote_redeem(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun quote_sell(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public entry fun redeem(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun renounce_creator(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun renounce_creator_paid(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: vector<u8>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun renounce_creator_swars(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: vector<u8>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun renounce_guardian(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun rescue(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun rescue_days(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun rescue_until(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun rules(): (u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun seat_fees(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun seat_signer(
        arg0: address
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun seat_swars_quote(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun sell(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun set_atmos(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: bool
    ) {
        abort 0
    }

    public entry fun set_blocked(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_boost_terms(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64
    ) {
        abort 0
    }

    public entry fun set_caps(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_claim_swars(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool
    ) {
        abort 0
    }

    public entry fun set_creator_blocked(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_creator_frozen(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_creator_terms(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun set_details(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u8>,
        arg4: vector<vector<u8>>,
        arg5: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun set_details_signed(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u8>,
        arg4: vector<vector<u8>>,
        arg5: vector<vector<u8>>,
        arg6: u64,
        arg7: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_dex(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_fee_mills(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun set_human_start(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u8>,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun set_launch_tax(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_lp_burn(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_operator(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_payout_creator(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_payout_keeper(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_payout_terms(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u8,
        arg8: bool
    ) {
        abort 0
    }

    public entry fun set_rescue_days(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_seat_fees(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_seat_signer(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_settings(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: bool
    ) {
        abort 0
    }

    public entry fun set_sunset(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun set_swars_pay(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: address,
        arg4: address,
        arg5: address,
        arg6: u64,
        arg7: u64,
        arg8: u8,
        arg9: u64,
        arg10: u8,
        arg11: u64,
        arg12: u8,
        arg13: u64,
        arg14: u64
    ) {
        abort 0
    }

    public entry fun set_sweep_split(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun sunset(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun sunset_swars_quote(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun sunset_terms(
        arg0: address
    ): (u64, u64, u64, u8, u64) {
        abort 0
    }

    #[view]
    public fun sunsets(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::SunsetView> {
        abort 0
    }

    #[view]
    public fun swars_pay(
        arg0: address
    ): (bool, address, address, address, u64, u64, u8, u64, u8, u64, u8, u64, u64) {
        abort 0
    }

    #[view]
    public fun swars_price(
        arg0: address
    ): (u128, u128, u128, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun swars_quote(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): u64 {
        abort 0
    }

    public entry fun sweep(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun sweep_split(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun sync_swars_price(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun tax_now(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun tax_view(
        arg0: &floor::pad::TaxView
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun taxes(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::TaxView> {
        abort 0
    }

    #[view]
    public fun token(
        arg0: address,
        arg1: u64
    ): floor::pad::TokenView {
        abort 0
    }

    #[view]
    public fun token_id(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun tokens(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::pad::TokenView> {
        abort 0
    }

    public entry fun unboost(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8
    ) {
        abort 0
    }

    public entry fun unlock(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun vault_bps(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (vector<bool>, vector<u64>) {
        abort 0
    }

    public fun view_burned(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_circulating(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_creator(
        arg0: &floor::pad::TokenView
    ): address {
        abort 0
    }

    public fun view_creator_paid(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_meta(
        arg0: &floor::pad::TokenView
    ): address {
        abort 0
    }

    public fun view_pool_supra(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_pool_tokens(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_stage(
        arg0: &floor::pad::TokenView
    ): u8 {
        abort 0
    }

    public fun view_stock(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_v0(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_vault(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_vs(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }

    public fun view_vt(
        arg0: &floor::pad::TokenView
    ): u64 {
        abort 0
    }
}
