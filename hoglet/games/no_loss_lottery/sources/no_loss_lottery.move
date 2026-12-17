/// Interface extracted from Supra mainnet ABI for `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0::no_loss_lottery`.
/// Signatures only; all function bodies abort. Not original upstream source.
module no_loss_lottery::no_loss_lottery {

    friend no_loss_lottery::flash_loan;

    struct AdminTransferStarted has copy, drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct AdminTransferred has copy, drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct AssetPosition has copy, drop, store {
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        deposit_amount: u64,
        tickets: u128,
    }

    struct Deposited has copy, drop, store {
        user: address,
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u64,
        tickets: u128,
    }

    struct DrawIntervalUpdated has copy, drop, store {
        old_interval_sec: u64,
        new_interval_sec: u64,
    }

    struct DrawRequestCancelled has copy, drop, store {
        epoch: u64,
        by_admin: bool,
    }

    struct DrawRequested has copy, drop, store {
        epoch: u64,
        prize_pool: u64,
    }

    struct DrawSkipped has copy, drop, store {
        epoch: u64,
        reason: u8,
    }

    struct FlashLoansToggled has copy, drop, store {
        enabled: bool,
    }

    struct GlobalState has key {
        admin: address,
        pending_admin: address,
        vault_address: address,
        treasury_cap: supra_framework::account::SignerCapability,
        vrf_permit: supra_framework::option::Option<0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<no_loss_lottery::no_loss_lottery::LotteryClient>>,
        current_epoch: u64,
        total_tickets_active: u128,
        total_tickets_pending: u128,
        awaiting_randomness: bool,
        pending_vrf_nonce: u64,
        flash_loans_enabled: bool,
        last_harvest_claim_epoch: u64,
        prize_pool: u64,
        min_draw_interval_sec: u64,
        last_draw_ts: u64,
        user_tickets: supra_framework::smart_table::SmartTable<address, no_loss_lottery::no_loss_lottery::UserTicketState>,
        user_positions: supra_framework::smart_table::SmartTable<address, no_loss_lottery::no_loss_lottery::UserPosition>,
        next_participant_id: u64,
        user_to_id: supra_framework::smart_table::SmartTable<address, u64>,
        id_to_user: supra_framework::smart_table::SmartTable<u64, address>,
        fenwick_tree: supra_framework::smart_table::SmartTable<u64, u128>,
        free_ids: vector<u64>,
        pending_queue: supra_framework::smart_table::SmartTable<u64, no_loss_lottery::no_loss_lottery::PendingEntry>,
        queue_head: u64,
        queue_tail: u64,
        vault_assets: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, bool>,
    }

    struct HarvestClaimed has copy, drop, store {
        epoch: u64,
        withdrawn: u64,
        claimed: u64,
    }

    struct LotteryClient has store {
        dummy_field: bool,
    }

    struct PendingEntry has copy, drop, store {
        user: address,
        epoch: u64,
    }

    struct PriceInfo has copy, drop {
        value: u128,
        decimals: u16,
        timestamp_ms: u64,
    }

    struct PrizeSponsored has copy, drop, store {
        funder: address,
        amount: u64,
    }

    struct RoundRolledOver has copy, drop, store {
        new_epoch: u64,
        activated_tickets: u128,
    }

    struct UserPosition has copy, drop, store {
        positions: vector<no_loss_lottery::no_loss_lottery::AssetPosition>,
    }

    struct UserTicketState has copy, drop, store {
        active_tickets: u128,
        pending_tickets: u128,
        pending_epoch: u64,
        in_pending_queue: bool,
    }

    struct WinnerRecord has copy, drop, store {
        epoch: u64,
        winner: address,
        prize: u64,
        timestamp: u64,
    }

    struct WinnerSelected has copy, drop, store {
        epoch: u64,
        winner: address,
        prize: u64,
        random_number: u256,
        winning_index: u128,
        total_tickets_active: u128,
        winner_start: u128,
        winner_tickets: u128,
    }

    struct WinnersHistory has key {
        records: vector<no_loss_lottery::no_loss_lottery::WinnerRecord>,
    }

    struct WithdrawCompleted has copy, drop, store {
        user: address,
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u64,
        tickets_removed: u128,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun activate_pending_tickets(arg0: u64) {
        abort 0
    }

    #[view]
    public fun can_draw(): (bool) {
        abort 0
    }

    public entry fun cancel_stalled_draw() {
        abort 0
    }

    public fun deposit_fa_for(arg0: &signer, arg1: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun deposit_iasset(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64) {
        abort 0
    }

    public entry fun draw() {
        abort 0
    }

    public(friend) fun flash_deposit(arg0: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun flash_withdraw(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: u64): (supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun fulfill_randomness(arg0: u64, arg1: vector<u8>, arg2: vector<u8>, arg3: address, arg4: u8, arg5: u64) {
        abort 0
    }

    #[view]
    public fun get_all_supported_assets_with_prices(): (vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, vector<u128>, vector<u16>, vector<supra_framework::string::String>) {
        abort 0
    }

    #[view]
    public fun get_draw_schedule(): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_lottery_state(): (u64, u128, u128, bool, bool, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_participant_count(): (u64) {
        abort 0
    }

    #[view]
    public fun get_pending_queue_status(): (u64, bool) {
        abort 0
    }

    #[view]
    public fun get_prize_accounting(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_recent_winners(arg0: u64): (vector<u64>, vector<address>, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_rewards_maturity_seconds(): (u64) {
        abort 0
    }

    #[view]
    public fun get_supported_assets(): (vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>) {
        abort 0
    }

    #[view]
    public fun get_tvl(): (vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, vector<u64>, vector<supra_framework::string::String>) {
        abort 0
    }

    #[view]
    public fun get_user_positions(arg0: address): (vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, vector<u64>, vector<u128>) {
        abort 0
    }

    #[view]
    public fun get_user_tickets(arg0: address): (u128, u128) {
        abort 0
    }

    #[view]
    public fun get_vault_address(): (address) {
        abort 0
    }

    #[view]
    public fun get_vault_asset_balance(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u64) {
        abort 0
    }

    #[view]
    public fun get_win_probability_bps(arg0: address): (u64) {
        abort 0
    }

    public entry fun harvest_yield() {
        abort 0
    }

    public entry fun init_tickets(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun is_admin(arg0: address): (bool) {
        abort 0
    }

    #[view]
    public fun is_awaiting_randomness(): (bool) {
        abort 0
    }

    #[view]
    public fun is_flash_loans_enabled(): (bool) {
        abort 0
    }

    #[view]
    public fun is_harvest_ready(): (bool) {
        abort 0
    }

    #[view]
    public fun preview_tickets(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: u64): (u128) {
        abort 0
    }

    public entry fun reset_randomness(arg0: &signer) {
        abort 0
    }

    public entry fun set_draw_interval(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_flash_loans(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun set_ticket_mint_enabled(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun sponsor_prize_pool(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun transfer_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun withdraw_iasset(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64) {
        abort 0
    }

}
