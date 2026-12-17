/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::raise`.
/// Signatures only; all function bodies abort.
module dex::raise {

    struct Amended has drop, store {
        id: u64,
        by: address,
        by_operator: bool,
        n: u64,
        fields: u64,
        time: u64,
    }

    struct Approved has drop, store {
        id: u64,
        kyc_note: supra_framework::string::String,
        payout_on: bool,
        time: u64,
    }

    struct Backer has drop, store {
        contrib: u64,
        settled: bool,
        tokens: u64,
        refunded: u64,
        voted: u64,
    }

    struct BackerView has copy, drop {
        contrib: u64,
        filled: u64,
        refund_now: u64,
        tokens_total: u64,
        tokens_claimed: u64,
        tokens_now: u64,
        voted: u64,
    }

    struct Bought has drop, store {
        id: u64,
        who: address,
        amount: u64,
        total_in: u64,
        backers: u64,
        time: u64,
    }

    struct Cancelled has drop, store {
        id: u64,
        by: address,
        time: u64,
    }

    struct ClaimDelayChanged has drop, store {
        delay: u64,
        time: u64,
    }

    struct Claimed has drop, store {
        id: u64,
        who: address,
        refund: u64,
        tokens: u64,
        time: u64,
    }

    struct Config has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        pending_operator: address,
        fee_wallet: address,
        on: bool,
        listing_fee: u64,
        success_fee_bps: u64,
        limits: dex::raise::Limits,
        pay_coins: vector<address>,
        count: u64,
        raises: supra_framework::table::Table<u64, dex::raise::Raise>,
    }

    struct Created has drop, store {
        id: u64,
        team: address,
        meta: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        pay: address,
        goal: u64,
        cap: u64,
        start: u64,
        end: u64,
        listing_fee: u64,
        deposit: u64,
        time: u64,
    }

    struct Edit has copy, drop, store {
        n: u64,
        wait_team: bool,
    }

    struct Edits has key {
        e: supra_framework::table::Table<u64, dex::raise::Edit>,
    }

    struct Finalized has drop, store {
        id: u64,
        success: bool,
        accepted: u64,
        fee: u64,
        pool: address,
        pool_pay: u64,
        pool_tokens: u64,
        lp: u64,
        lock_id: u64,
        lp_unlock: u64,
        burned: u64,
        team_amount: u64,
        time: u64,
    }

    struct Limits has copy, drop, store {
        min_pool_bps: u64,
        min_lock_secs: u64,
        max_first_stage_bps: u64,
        max_team_bps: u64,
        min_cliff_secs: u64,
        quorum_bps: u64,
        vote_secs: u64,
        min_window_secs: u64,
        max_window_secs: u64,
        max_start_secs: u64,
        max_cap_mult: u64,
        min_goal: u64,
    }

    struct ListCfg has key {
        max_bps: u64,
    }

    struct ListClaim has key {
        delay: u64,
    }

    struct ListMaxChanged has drop, store {
        max_bps: u64,
        time: u64,
    }

    struct ListMults has key {
        m: supra_framework::table::Table<u64, u64>,
    }

    struct ListSet has drop, store {
        id: u64,
        bps: u64,
        time: u64,
    }

    struct LpClaimed has drop, store {
        id: u64,
        lp: u64,
        team: address,
        time: u64,
    }

    struct OperatorChanged has drop, store {
        from: address,
        to: address,
    }

    struct Partner has copy, drop, store {
        wallet: address,
        bps: u64,
        cliff: u64,
        vest: u64,
        total: u64,
        claimed: u64,
    }

    struct PartnerRule has key {
        min_cliff: u64,
    }

    struct PartnerRuleChanged has drop, store {
        min_cliff: u64,
        time: u64,
    }

    struct PartnerSet has drop, store {
        id: u64,
        wallet: address,
        bps: u64,
        cliff: u64,
        vest: u64,
        time: u64,
    }

    struct PartnerTokens has drop, store {
        id: u64,
        wallet: address,
        amount: u64,
        time: u64,
    }

    struct Partners has key {
        parts: supra_framework::table::Table<u64, dex::raise::Partner>,
    }

    struct PayoutChanged has drop, store {
        id: u64,
        on: bool,
        time: u64,
    }

    struct Raise has store {
        id: u64,
        team: address,
        meta: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        burn: supra_framework::fungible_asset::BurnRef,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        uri: supra_framework::string::String,
        terms: dex::raise::Terms,
        status: u8,
        created: u64,
        kyc_note: supra_framework::string::String,
        payout_on: bool,
        deposit: u64,
        total_in: u64,
        backers: u64,
        accepted: u64,
        sold: u64,
        finalized: u64,
        pool: address,
        lp: u64,
        lock_id: u64,
        lp_unlock: u64,
        lp_done: bool,
        team_amount: u64,
        cancelled: u64,
        stages: vector<dex::raise::Stage>,
        team_total: u64,
        team_claimed: u64,
        treasury_total: u64,
        treasury_claimed: u64,
        allow: supra_framework::table::Table<address, bool>,
        book: supra_framework::table::Table<address, dex::raise::Backer>,
    }

    struct RaiseView has copy, drop {
        id: u64,
        team: address,
        meta: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        uri: supra_framework::string::String,
        status: u8,
        created: u64,
        kyc_note: supra_framework::string::String,
        payout_on: bool,
        deposit: u64,
        total_in: u64,
        backers: u64,
        accepted: u64,
        sold: u64,
        finalized: u64,
        pool: address,
        lp: u64,
        lock_id: u64,
        lp_unlock: u64,
        lp_done: bool,
        team_amount: u64,
        cancelled: u64,
        team_total: u64,
        team_claimed: u64,
        treasury_total: u64,
        treasury_claimed: u64,
        terms: dex::raise::Terms,
        stages: vector<dex::raise::Stage>,
    }

    struct Rejected has drop, store {
        id: u64,
        note: supra_framework::string::String,
        time: u64,
    }

    struct SettingsChanged has drop, store {
        on: bool,
        listing_fee: u64,
        success_fee_bps: u64,
        fee_wallet: address,
        limits: dex::raise::Limits,
        pay_coins: vector<address>,
    }

    struct Stage has copy, drop, store {
        amount: u64,
        paid: bool,
        stopped: bool,
        keep: u64,
        stop: u64,
    }

    struct StagePaid has drop, store {
        id: u64,
        stage: u64,
        amount: u64,
        team: address,
        time: u64,
    }

    struct StageStopped has drop, store {
        id: u64,
        from_stage: u64,
        amount: u64,
        by_operator: bool,
        time: u64,
    }

    struct TeamTokens has drop, store {
        id: u64,
        team: u64,
        treasury: u64,
        time: u64,
    }

    struct Terms has copy, drop, store {
        pay: address,
        goal: u64,
        cap: u64,
        start: u64,
        end: u64,
        min_buy: u64,
        max_wallet: u64,
        style: u64,
        gate: u64,
        gate_meta: address,
        gate_min: u64,
        pool_bps: u64,
        lock_secs: u64,
        fee_tier: u64,
        supply: u64,
        sale_bps: u64,
        pool_supply_bps: u64,
        team_bps: u64,
        treasury_bps: u64,
        treasury: address,
        team_cliff: u64,
        team_vest: u64,
        buyer_unlock_bps: u64,
        buyer_vest: u64,
        unsold_burn: bool,
        stage_bps: vector<u64>,
        stage_at: vector<u64>,
        stage_vote: vector<bool>,
        fee_bps: u64,
        vote_secs: u64,
        quorum_bps: u64,
    }

    struct TermsAccepted has drop, store {
        id: u64,
        n: u64,
        time: u64,
    }

    struct Voted has drop, store {
        id: u64,
        who: address,
        stage: u64,
        stop: bool,
        weight: u64,
        keep_total: u64,
        stop_total: u64,
        time: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun accept_terms(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun amend_raise(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: vector<u64>,
        arg4: vector<u64>,
        arg5: vector<u64>,
        arg6: vector<bool>,
        arg7: address,
        arg8: address,
        arg9: address,
        arg10: vector<u64>
    ) {
        abort 0
    }

    public entry fun amend_raise_v2(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: vector<u64>,
        arg4: vector<u64>,
        arg5: vector<u64>,
        arg6: vector<bool>,
        arg7: address,
        arg8: address,
        arg9: address,
        arg10: vector<u64>,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun approve(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun approve_v2(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun backer(
        arg0: u64,
        arg1: address
    ): dex::raise::BackerView {
        abort 0
    }

    public entry fun buy(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_lp(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_stage(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun claim_team_tokens(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, address, bool, u64, u64, u64, address, vector<address>) {
        abort 0
    }

    public entry fun create_raise(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: address,
        arg5: vector<u64>,
        arg6: vector<u64>,
        arg7: vector<u64>,
        arg8: vector<bool>,
        arg9: address,
        arg10: address
    ) {
        abort 0
    }

    public entry fun create_raise_v2(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: address,
        arg5: vector<u64>,
        arg6: vector<u64>,
        arg7: vector<u64>,
        arg8: vector<bool>,
        arg9: address,
        arg10: address,
        arg11: address,
        arg12: vector<u64>
    ) {
        abort 0
    }

    public entry fun create_raise_v3(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: address,
        arg5: vector<u64>,
        arg6: vector<u64>,
        arg7: vector<u64>,
        arg8: vector<bool>,
        arg9: address,
        arg10: address,
        arg11: address,
        arg12: vector<u64>,
        arg13: u64
    ) {
        abort 0
    }

    #[view]
    public fun deposit_for(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun dex_ready(
        arg0: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun edit_state(
        arg0: u64
    ): (u64, bool) {
        abort 0
    }

    public entry fun expire(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun finalize(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun limits(): dex::raise::Limits {
        abort 0
    }

    #[view]
    public fun list_settings(): u64 {
        abort 0
    }

    #[view]
    public fun list_settings_v2(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun on_allow_list(
        arg0: u64,
        arg1: address
    ): bool {
        abort 0
    }

    public entry fun operator_stop(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun partner_of(
        arg0: u64
    ): (bool, address, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun partner_rule(): u64 {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun raise_info(
        arg0: u64
    ): dex::raise::RaiseView {
        abort 0
    }

    #[view]
    public fun raise_info_v2(
        arg0: u64
    ): (dex::raise::RaiseView, bool, address, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun raise_info_v3(
        arg0: u64
    ): (dex::raise::RaiseView, bool, address, u64, u64, u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun raise_info_v4(
        arg0: u64
    ): (dex::raise::RaiseView, bool, address, u64, u64, u64, u64, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun raises(
        arg0: u64,
        arg1: u64
    ): vector<dex::raise::RaiseView> {
        abort 0
    }

    public entry fun reject(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_allow_list(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_claim_delay(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_limits(
        arg0: &signer,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_list_max(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_partner_min_cliff(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_pay_coins(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun set_payout(
        arg0: &signer,
        arg1: u64,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_settings(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    public entry fun settle_stage(
        arg0: &signer,
        arg1: u64,
        arg2: u64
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

    public entry fun vote(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }
}
