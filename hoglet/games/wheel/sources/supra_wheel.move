/// Interface extracted from Supra mainnet ABI for `0xc5892e55dd783a8cfba43c688d74adb459d78e1e238864b8009bade055427dcd::supra_wheel`.
/// Signatures only; all function bodies abort. Not original upstream source.
module roulette_addr::supra_wheel {

    struct ClaimableFA has copy, drop, store {
        asset: address,
        amount: u64,
    }

    struct PendingSpin has copy, drop, store {
        player: address,
        fee_paid: u64,
        timestamp: u64,
    }

    struct Prize has copy, drop, store {
        prize_type: u8,
        reward_amount: u64,
        stock: u64,
        weight: u64,
        object_address: supra_framework::option::Option<address>,
        available_objects: vector<address>,
        available_v1_ids: vector<0x3::token::TokenId>,
        description: supra_framework::string::String,
        icon_url: supra_framework::string::String,
    }

    struct PrizeInfo has copy, drop, store {
        prize_index: u64,
        prize_type_id: u8,
        type_label: supra_framework::string::String,
        token_name: supra_framework::string::String,
        token_symbol: supra_framework::string::String,
        reward_amount: u64,
        decimals: u8,
        stock: u64,
        weight: u64,
        description: supra_framework::string::String,
        asset_address: supra_framework::string::String,
        icon_url: supra_framework::string::String,
    }

    struct RefundEvent has drop, store {
        player: address,
        nonce: u64,
        reason: supra_framework::string::String,
        amount: u64,
    }

    struct SpinEvent has drop, store {
        player: address,
        nonce: u64,
        fee: u64,
    }

    struct SpinResult has copy, drop, store {
        nonce: u64,
        player: address,
        is_win: bool,
        prize_description: supra_framework::string::String,
        amount_won: u64,
        timestamp: u64,
    }

    struct V1ClaimedEvent has drop, store {
        player: address,
        token_id: 0x3::token::TokenId,
    }

    struct WheelClient has store {
        dummy_field: bool,
    }

    struct WheelConfig has key {
        admin: address,
        pending_admin: address,
        fee_recipient: address,
        spin_fee: u64,
        is_paused: bool,
        refund_timeout_seconds: u64,
    }

    struct WheelState has key {
        prizes: vector<roulette_addr::supra_wheel::Prize>,
        treasury_cap: supra_framework::account::SignerCapability,
        vrf_permit: 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<roulette_addr::supra_wheel::WheelClient>,
        reserved_spin_fees: u64,
        pending_spin_count: u64,
        pending_spins: supra_framework::table::Table<u64, roulette_addr::supra_wheel::PendingSpin>,
        completed_spins: supra_framework::table::Table<u64, roulette_addr::supra_wheel::SpinResult>,
        player_active_nonces: supra_framework::table::Table<address, vector<u64>>,
        last_nonce: supra_framework::table::Table<address, u64>,
        claimable_v1_prizes: supra_framework::table::Table<address, vector<0x3::token::TokenId>>,
        claimable_fa_prizes: supra_framework::table::Table<address, vector<roulette_addr::supra_wheel::ClaimableFA>>,
        queued_fa_total: supra_framework::table::Table<address, u128>,
        spin_events: supra_framework::event::EventHandle<roulette_addr::supra_wheel::SpinEvent>,
        win_events: supra_framework::event::EventHandle<roulette_addr::supra_wheel::WinEvent>,
        refund_events: supra_framework::event::EventHandle<roulette_addr::supra_wheel::RefundEvent>,
        v1_claimed_events: supra_framework::event::EventHandle<roulette_addr::supra_wheel::V1ClaimedEvent>,
    }

    struct WinEvent has drop, store {
        player: address,
        nonce: u64,
        prize_desc: supra_framework::string::String,
        amount: u64,
        random_number: u256,
        winning_index: u64,
        total_weight: u128,
        weights: vector<u64>,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun add_v1_collection_prize(arg0: &signer, arg1: address, arg2: supra_framework::string::String, arg3: vector<supra_framework::string::String>, arg4: u64, arg5: supra_framework::string::String, arg6: supra_framework::string::String) {
        abort 0
    }

    public entry fun add_v2_collection_prize(arg0: &signer, arg1: vector<address>, arg2: supra_framework::string::String, arg3: supra_framework::string::String) {
        abort 0
    }

    public entry fun admin_withdraw_coin<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun claim_fa_prizes(arg0: &signer) {
        abort 0
    }

    public entry fun claim_refunds(arg0: &signer) {
        abort 0
    }

    public entry fun claim_v1_prizes(arg0: &signer) {
        abort 0
    }

    public entry fun clean_history(arg0: &signer, arg1: vector<u64>) {
        abort 0
    }

    public entry fun clear_all_prizes(arg0: &signer) {
        abort 0
    }

    public entry fun define_coin_prize_by_type<T0>(arg0: &signer, arg1: u64, arg2: u64, arg3: supra_framework::string::String, arg4: supra_framework::string::String) {
        abort 0
    }

    public entry fun define_fa_prize(arg0: &signer, arg1: address, arg2: u64, arg3: u64, arg4: supra_framework::string::String, arg5: supra_framework::string::String) {
        abort 0
    }

    public entry fun donate_coin_to_pool<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun donate_fa_to_pool(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun fulfill_randomness(arg0: u64, arg1: vector<u8>, arg2: vector<u8>, arg3: address, arg4: u8, arg5: u64) {
        abort 0
    }

    #[view]
    public fun get_all_active_nonces_for_player(arg0: address): (vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_claimable_v1_prizes(arg0: address): (vector<0x3::token::TokenId>) {
        abort 0
    }

    #[view]
    public fun get_game_config(): (u64, bool, address, address) {
        abort 0
    }

    #[view]
    public fun get_last_pending_nonce(arg0: address): (supra_framework::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_last_spin_nonce(arg0: address): (supra_framework::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_pending_spin_count(): (u64) {
        abort 0
    }

    #[view]
    public fun get_pending_spin_info(arg0: u64): (supra_framework::option::Option<roulette_addr::supra_wheel::PendingSpin>) {
        abort 0
    }

    #[view]
    public fun get_prizes(): (vector<roulette_addr::supra_wheel::PrizeInfo>) {
        abort 0
    }

    #[view]
    public fun get_spin_fee(): (u64) {
        abort 0
    }

    #[view]
    public fun get_spin_result(arg0: u64): (supra_framework::option::Option<roulette_addr::supra_wheel::SpinResult>) {
        abort 0
    }

    #[view]
    public fun get_treasury_address(): (address) {
        abort 0
    }

    public entry fun refund_stalled_spin(arg0: u64) {
        abort 0
    }

    public entry fun remove_prize_by_index(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_config(arg0: &signer, arg1: u64, arg2: address, arg3: bool) {
        abort 0
    }

    public entry fun set_refund_timeout(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun spin_wheel(arg0: &signer) {
        abort 0
    }

    public entry fun transfer_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun update_prize_stock(arg0: &signer, arg1: u64, arg2: u64) {
        abort 0
    }

    public entry fun update_prize_weight(arg0: &signer, arg1: u64, arg2: u64) {
        abort 0
    }

    public entry fun withdraw_fungible_asset(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun withdraw_token_v1(arg0: &signer, arg1: address, arg2: supra_framework::string::String, arg3: supra_framework::string::String, arg4: u64) {
        abort 0
    }

    public entry fun withdraw_token_v2(arg0: &signer, arg1: address) {
        abort 0
    }

}
