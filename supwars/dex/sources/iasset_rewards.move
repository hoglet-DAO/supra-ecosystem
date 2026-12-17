/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::iasset_rewards`.
/// Signatures only; all function bodies abort.
module dex::iasset_rewards {

    struct Claimed has drop, store {
        pool: address,
        who: address,
        supra: u64,
    }

    struct Earner has drop, store {
        staked: u64,
        locked: u64,
        debt: u128,
        owed: u64,
    }

    struct Harvested has drop, store {
        pool: address,
        supra: u64,
        rate: u128,
        ends: u64,
        withdrew: bool,
        claimed: bool,
    }

    struct LockCredited has drop, store {
        pool: address,
        id: u64,
        owner: address,
        lp: u64,
    }

    struct LockReleased has drop, store {
        pool: address,
        id: u64,
        owner: address,
        lp: u64,
    }

    struct Rewards has key {
        stores: vector<supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>>,
        holder: supra_framework::object::ExtendRef,
        vault: supra_framework::object::ExtendRef,
        total: u64,
        acc: u128,
        rate: u128,
        ends: u64,
        updated: u64,
        idle: u128,
        harvested: u64,
        paid: u64,
        earners: supra_framework::table::Table<address, dex::iasset_rewards::Earner>,
        locks: supra_framework::table::Table<u64, u64>,
    }

    struct RewardsOn has drop, store {
        pool: address,
        stores: vector<address>,
        holder: address,
        vault: address,
    }

    struct Staked has drop, store {
        pool: address,
        who: address,
        lp: u64,
        staked: u64,
    }

    struct Unstaked has drop, store {
        pool: address,
        who: address,
        lp: u64,
        staked: u64,
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_all(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun claim_and_unstake_all(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun claimable_many(
        arg0: vector<address>,
        arg1: address
    ): vector<u64> {
        abort 0
    }

    public fun credit_lock(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun earner(
        arg0: address,
        arg1: address
    ): (u64, u64, u64) {
        abort 0
    }

    public fun harvest(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun holder(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun info(
        arg0: address
    ): (u64, u128, u64, u64, u64, address, u64) {
        abort 0
    }

    #[view]
    public fun is_on(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun lock_credited(
        arg0: address,
        arg1: u64
    ): bool {
        abort 0
    }

    public fun release_lock(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun sides_of(
        arg0: address,
        arg1: address
    ): u8 {
        abort 0
    }

    public entry fun stake(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public fun start(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>>,
        arg2: supra_framework::object::ExtendRef,
        arg3: supra_framework::object::ExtendRef
    ) {
        abort 0
    }

    #[view]
    public fun stores(
        arg0: address
    ): vector<address> {
        abort 0
    }

    public entry fun unstake(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }
}
