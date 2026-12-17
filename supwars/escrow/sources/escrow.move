/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::escrow`.
/// Signatures only; all function bodies abort.
module escrow::escrow {

    struct ClaimKey has copy, drop, store {
        account: address,
        asset: address,
    }

    struct Claimed has drop, store {
        account: address,
        amount: u64,
    }

    struct Comp has store {
        asset: address,
        entry_fee: u64,
        min_players: u64,
        max_entries: u64,
        closes_at: u64,
        fee_bps: u64,
        status: u8,
        total: u64,
        players: vector<address>,
        entries: supra_framework::table::Table<address, u64>,
    }

    struct CompCancelled has drop, store {
        comp_id: vector<u8>,
    }

    struct CompEntered has drop, store {
        comp_id: vector<u8>,
        player: address,
        entries: u64,
        total: u64,
    }

    struct CompHost has drop, store {
        host: address,
        host_bps: u64,
    }

    struct CompHostPaid has drop, store {
        comp_id: vector<u8>,
        host: address,
        amount: u64,
    }

    struct CompHostState has key {
        hosts: supra_framework::table::Table<vector<u8>, escrow::escrow::CompHost>,
    }

    struct CompHosted has drop, store {
        comp_id: vector<u8>,
        host: address,
        host_bps: u64,
    }

    struct CompOpened has drop, store {
        comp_id: vector<u8>,
        asset: address,
        entry_fee: u64,
        min_players: u64,
        max_entries: u64,
        closes_at: u64,
    }

    struct CompRefundTaken has drop, store {
        comp_id: vector<u8>,
        player: address,
        amount: u64,
    }

    struct CompRefunded has drop, store {
        comp_id: vector<u8>,
    }

    struct CompSettled has drop, store {
        comp_id: vector<u8>,
        winners: vector<address>,
        amounts: vector<u64>,
        fee: u64,
    }

    struct CompState has key {
        comps: supra_framework::table::Table<vector<u8>, escrow::escrow::Comp>,
    }

    struct Credited has drop, store {
        account: address,
        amount: u64,
    }

    struct Deposited has drop, store {
        match_id: vector<u8>,
        player: address,
        seat: u64,
    }

    struct Drawn has drop, store {
        match_id: vector<u8>,
    }

    struct FaClaimed has drop, store {
        account: address,
        asset: address,
        amount: u64,
    }

    struct FaCredited has drop, store {
        account: address,
        asset: address,
        amount: u64,
    }

    struct FaDeposited has drop, store {
        match_id: vector<u8>,
        player: address,
        seat: u64,
    }

    struct FaDrawn has drop, store {
        match_id: vector<u8>,
    }

    struct FaMatch has store {
        asset: address,
        status: u8,
        count: u64,
        paid_mask: u64,
        fee_bps: u64,
        deadline: u64,
        active_at: u64,
        stake: u64,
        players: vector<address>,
        winner: address,
    }

    struct FaMatchActive has drop, store {
        match_id: vector<u8>,
    }

    struct FaMatchOpened has drop, store {
        match_id: vector<u8>,
        asset: address,
        stake: u64,
        deadline: u64,
        players: vector<address>,
    }

    struct FaRefunded has drop, store {
        match_id: vector<u8>,
    }

    struct FaSettled has drop, store {
        match_id: vector<u8>,
        asset: address,
        winner: address,
        payout: u64,
        fee: u64,
    }

    struct FaState has key {
        matches: supra_framework::table::Table<vector<u8>, escrow::escrow::FaMatch>,
        claimable: supra_framework::table::Table<escrow::escrow::ClaimKey, u64>,
    }

    struct FeeSet has drop, store {
        fee_bps: u64,
    }

    struct FeeWallet has key {
        to: address,
    }

    struct FeeWalletSet has drop, store {
        to: address,
    }

    struct HostedFee has key {
        fee_bps: u64,
    }

    struct HostedFeeSet has drop, store {
        fee_bps: u64,
        on: bool,
    }

    struct Match has store {
        status: u8,
        count: u64,
        paid_mask: u64,
        fee_bps: u64,
        deadline: u64,
        active_at: u64,
        stake: u64,
        players: vector<address>,
        winner: address,
    }

    struct MatchActive has drop, store {
        match_id: vector<u8>,
    }

    struct MatchOpened has drop, store {
        match_id: vector<u8>,
        stake: u64,
        deadline: u64,
        players: vector<address>,
    }

    struct PausedSet has drop, store {
        paused: bool,
    }

    struct RefereeSet has drop, store {
        pubkey: vector<u8>,
    }

    struct Refunded has drop, store {
        match_id: vector<u8>,
    }

    struct Settled has drop, store {
        match_id: vector<u8>,
        winner: address,
        payout: u64,
        fee: u64,
    }

    struct Vault has key {
        signer_cap: supra_framework::account::SignerCapability,
        operator: address,
        referee_pubkey: vector<u8>,
        fee_bps: u64,
        paused: bool,
        matches: supra_framework::table::Table<vector<u8>, escrow::escrow::Match>,
        claimable: supra_framework::table::Table<address, u64>,
    }

    struct War has store {
        host: address,
        asset: address,
        name: vector<u8>,
        game: u8,
        tier: u8,
        entry_fee: u64,
        min_players: u64,
        max_players: u64,
        max_entries: u64,
        runs: u64,
        min_hold: u64,
        shares: vector<u64>,
        host_bps: u64,
        starts_at: u64,
        ends_at: u64,
        sponsor: u64,
        total: u64,
        status: u8,
        players: vector<address>,
        entries: supra_framework::table::Table<address, u64>,
    }

    struct WarCancelled has drop, store {
        id: u64,
        by_host: bool,
    }

    struct WarConfig has key {
        paused: bool,
        referee_pubkey: vector<u8>,
        treasury: address,
        swars_asset: address,
        fee_supra_base: u64,
        fee_supra_day: u64,
        fee_swars_base: u64,
        fee_swars_day: u64,
        supra_burn_bps: u64,
        supra_lp_bps: u64,
        swars_burn_bps: u64,
        swars_lp_bps: u64,
        max_host_bps: u64,
        blocked: supra_framework::table::Table<address, bool>,
        next_id: u64,
        wars: supra_framework::table::Table<u64, escrow::escrow::War>,
    }

    struct WarConfigChanged has drop, store {
        what: vector<u8>,
    }

    struct WarEntered has drop, store {
        id: u64,
        player: address,
        entries: u64,
        total: u64,
    }

    struct WarGames has key {
        allowed: vector<u8>,
    }

    struct WarListed has drop, store {
        id: u64,
        host: address,
        asset: address,
        pay_in: u8,
        fee: u64,
        burn: u64,
        lp: u64,
        wallet: u64,
        starts_at: u64,
        ends_at: u64,
    }

    struct WarNft has key {
        collection: supra_framework::table::Table<u64, address>,
    }

    struct WarNftListed has drop, store {
        id: u64,
        collection: address,
    }

    struct WarPrize has key {
        pots: supra_framework::table::Table<u64, escrow::escrow::WarPrizePot>,
    }

    struct WarPrizeAdded has drop, store {
        id: u64,
        amount: u64,
        sponsor: u64,
    }

    struct WarPrizeListed has drop, store {
        id: u64,
        asset: address,
        amount: u64,
    }

    struct WarPrizePot has copy, drop, store {
        asset: address,
        amount: u64,
    }

    struct WarPrizeRefunded has drop, store {
        id: u64,
        asset: address,
        amount: u64,
    }

    struct WarPrizeSettled has drop, store {
        id: u64,
        asset: address,
        winners: vector<address>,
        amounts: vector<u64>,
        host_amount: u64,
    }

    struct WarRefunded has drop, store {
        id: u64,
        account: address,
        amount: u64,
    }

    struct WarSettled has drop, store {
        id: u64,
        winners: vector<address>,
        amounts: vector<u64>,
        host_amount: u64,
    }

    public entry fun cancel_comp(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_fa(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun claim_for(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_for_fa(
        arg0: address,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun claimable_amount(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun claimable_fa_amount(
        arg0: address,
        arg1: address,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun clear_hosted_fee(
        arg0: &signer,
        arg1: address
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

    public entry fun enter_comp(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: vector<u8>
    ) {
        abort 0
    }

    public entry fun enter_comp_hosted(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: address,
        arg9: u64,
        arg10: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun fee_wallet(
        arg0: address
    ): address {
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
    public fun get_comp_host(
        arg0: address,
        arg1: vector<u8>
    ): (address, u64) {
        abort 0
    }

    #[view]
    public fun get_match(
        arg0: address,
        arg1: vector<u8>
    ): (u8, u64, u64, u64, u64, u64, u64, vector<address>, address) {
        abort 0
    }

    #[view]
    public fun get_match_fa(
        arg0: address,
        arg1: vector<u8>
    ): (address, u8, u64, u64, u64, u64, u64, u64, vector<address>, address) {
        abort 0
    }

    #[view]
    public fun get_settings(
        arg0: address
    ): (address, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_war(
        arg0: address,
        arg1: u64
    ): (address, address, u8, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    public(friend) fun hooks_ok(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun hosted_fee_bps(
        arg0: address
    ): (bool, u64) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun join(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<address>,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun join_fa(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: vector<address>,
        arg5: u64,
        arg6: u64,
        arg7: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun max_host_bps(): u64 {
        abort 0
    }

    public entry fun refund_comp(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_comp_mine(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_open(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_open_fa(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_stuck(
        arg0: address,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun refund_stuck_fa(
        arg0: address,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_fee_bps(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_fee_wallet(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_hosted_fee_bps(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_referee(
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
        arg3: address,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun settle_comp(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<address>,
        arg4: vector<u64>,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun settle_comp_hosted(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<address>,
        arg4: vector<u64>,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun settle_fa(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: address,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun war_add_prize(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun war_cancel(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun war_config(
        arg0: address
    ): (bool, address, address, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun war_create(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: u8,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: u8
    ) {
        abort 0
    }

    public entry fun war_create_nft(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: u8,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: vector<u64>,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u8,
        arg16: address
    ) {
        abort 0
    }

    public entry fun war_create_nft_prize(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: u8,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: vector<u64>,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u8,
        arg15: address,
        arg16: address,
        arg17: u64
    ) {
        abort 0
    }

    public entry fun war_create_prize(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: u8,
        arg5: u8,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: vector<u64>,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u8,
        arg17: address,
        arg18: u64
    ) {
        abort 0
    }

    public entry fun war_enter(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun war_enter_nft(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun war_entries(
        arg0: address,
        arg1: u64,
        arg2: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun war_games(
        arg0: address
    ): vector<u8> {
        abort 0
    }

    public entry fun war_host_cancel(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun war_init(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun war_is_blocked(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun war_meta(
        arg0: address,
        arg1: u64
    ): (vector<u8>, u8, u8, vector<u64>) {
        abort 0
    }

    #[view]
    public fun war_nft(
        arg0: address,
        arg1: u64
    ): address {
        abort 0
    }

    #[view]
    public fun war_prize(
        arg0: address,
        arg1: u64
    ): (address, u64) {
        abort 0
    }

    public entry fun war_refund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun war_set_blocked(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun war_set_fees(
        arg0: &signer,
        arg1: address,
        arg2: u64,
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

    public entry fun war_set_games(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun war_set_paused(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun war_set_referee(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun war_set_treasury(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: address
    ) {
        abort 0
    }

    public entry fun war_settle(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<address>,
        arg4: vector<u64>,
        arg5: vector<u8>
    ) {
        abort 0
    }
}
