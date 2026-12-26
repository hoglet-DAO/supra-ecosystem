/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::fee_engine`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::fee_engine {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct BoughtBack has drop, store {
        pool: address,
        token: address,
        amount_in: u64,
        bought: u64,
    }

    struct Burned has drop, store {
        token: address,
        amount_in: u64,
        supra_burned: u64,
    }

    struct Claimed has drop, store {
        account: address,
        token: address,
        amount: u64,
    }

    struct CopyBooked has drop, store {
        pool: address,
        token: address,
        trader: address,
        leader: address,
        swap_fee: u64,
        amount: u64,
    }

    struct CopyBpsSet has drop, store {
        copy_bps: u64,
    }

    struct Credited has drop, store {
        account: address,
        token: address,
        amount: u64,
        from: address,
    }

    struct Engine has key {
        admin: address,
        pending_admin: address,
        roles: supra_framework::smart_table::SmartTable<address, u8>,
        treasury: address,
        burn_address: address,
        quote: address,
        default_split: hellotrade::fee_engine::Split,
        copy_bps: u64,
        leaders: supra_framework::smart_table::SmartTable<address, bool>,
        copy_owed: supra_framework::smart_table::SmartTable<hellotrade::fee_engine::Key, u64>,
        copy_debt: supra_framework::smart_table::SmartTable<hellotrade::fee_engine::Key, u64>,
        copy_funded: supra_framework::smart_table::SmartTable<address, u64>,
        pools: supra_framework::smart_table::SmartTable<address, hellotrade::fee_engine::PoolInfo>,
        scouts: supra_framework::smart_table::SmartTable<address, hellotrade::fee_engine::ScoutInfo>,
        codes: supra_framework::smart_table::SmartTable<vector<u8>, address>,
        claimable: supra_framework::smart_table::SmartTable<hellotrade::fee_engine::Key, u64>,
        treasury_balance: supra_framework::smart_table::SmartTable<address, u64>,
        pending_burn: supra_framework::smart_table::SmartTable<address, u64>,
        pending_buyback: supra_framework::smart_table::SmartTable<hellotrade::fee_engine::Key, u64>,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct Key has copy, drop, store {
        a: address,
        b: address,
    }

    struct LeaderSet has drop, store {
        leader: address,
        approved: bool,
    }

    struct PoolInfo has copy, drop, store {
        scout: address,
        project: address,
        custom_split: bool,
        split: hellotrade::fee_engine::Split,
        buyback_on: bool,
        buyback_token: address,
    }

    struct PoolRegistered has drop, store {
        pool: address,
        scout: address,
        project: address,
    }

    struct RoleSet has drop, store {
        account: address,
        roles: u8,
    }

    struct ScoutCodeSet has drop, store {
        code_hash: vector<u8>,
        scout: address,
    }

    struct ScoutInfo has copy, drop, store {
        share_bps: u64,
        upline: address,
        active: bool,
    }

    struct ScoutSet has drop, store {
        scout: address,
        share_bps: u64,
        upline: address,
        active: bool,
    }

    struct Settled has drop, store {
        pool: address,
        token: address,
        amount: u64,
        to_scout: u64,
        to_copy: u64,
        to_treasury: u64,
        to_burn: u64,
        to_buyback: u64,
    }

    struct Split has copy, drop, store {
        lp_bps: u64,
        creator_bps: u64,
        treasury_bps: u64,
        burn_bps: u64,
        buyback_bps: u64,
    }

    struct SplitChanged has drop, store {
        pool: address,
        lp_bps: u64,
        creator_bps: u64,
        treasury_bps: u64,
        burn_bps: u64,
        buyback_bps: u64,
        by: address,
    }

    struct TreasurySet has drop, store {
        treasury: address,
    }

    struct TreasuryWithdrawn has drop, store {
        token: address,
        amount: u64,
        to: address,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun claim(arg0: &signer, arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>) {
        abort 0
    }

    #[view]
    public fun claimable(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun clear_pool_split(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun convert_burn(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun convert_buyback(arg0: &signer, arg1: address, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u64, arg4: u64) {
        abort 0
    }

    #[view]
    public fun copy_debt(arg0: address, arg1: address): u64 {
        abort 0
    }

    #[view]
    public fun copy_owed(arg0: address, arg1: address): (u64, u64) {
        abort 0
    }

    #[view]
    public fun default_split(): (u64, u64, u64, u64, u64) {
        abort 0
    }

    public fun deposit_for(arg0: &signer, arg1: address, arg2: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    #[view]
    public fun is_leader(arg0: address): bool {
        abort 0
    }

    #[view]
    public fun is_registrar(arg0: address): bool {
        abort 0
    }

    public fun new_split(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64): hellotrade::fee_engine::Split {
        abort 0
    }

    #[view]
    public fun pending_admin(): address {
        abort 0
    }

    #[view]
    public fun pending_burn(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun pending_buyback(arg0: address, arg1: address): u64 {
        abort 0
    }

    #[view]
    public fun pool_info(arg0: address): (address, address, bool, bool, address) {
        abort 0
    }

    public(friend) fun record_copy(arg0: address, arg1: address, arg2: address, arg3: address, arg4: u64) {
        abort 0
    }

    public entry fun register_pool(arg0: &signer, arg1: address, arg2: vector<u8>, arg3: address) {
        abort 0
    }

    #[view]
    public fun roles_of(arg0: address): u8 {
        abort 0
    }

    #[view]
    public fun scout(arg0: address): (u64, address, bool) {
        abort 0
    }

    #[view]
    public fun scout_of_code(arg0: vector<u8>): address {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_buyback(arg0: &signer, arg1: address, arg2: bool, arg3: address) {
        abort 0
    }

    public entry fun set_copy_bps(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_default_split(arg0: &signer, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun set_leader(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_pool_scout(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

    public entry fun set_pool_split(arg0: &signer, arg1: address, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        abort 0
    }

    public entry fun set_roles(arg0: &signer, arg1: address, arg2: u8) {
        abort 0
    }

    public entry fun set_scout(arg0: &signer, arg1: address, arg2: u64, arg3: address, arg4: bool) {
        abort 0
    }

    public entry fun set_scout_code(arg0: &signer, arg1: vector<u8>, arg2: address) {
        abort 0
    }

    public entry fun set_treasury(arg0: &signer, arg1: address) {
        abort 0
    }

    #[view]
    public fun settings(): (address, address, address, u64) {
        abort 0
    }

    public entry fun settle(arg0: address) {
        abort 0
    }

    #[view]
    public fun split_of(arg0: address): (u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun sync_pool(arg0: address) {
        abort 0
    }

    #[view]
    public fun treasury_balance(arg0: address): u64 {
        abort 0
    }

    public entry fun withdraw_treasury(arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>) {
        abort 0
    }

}
