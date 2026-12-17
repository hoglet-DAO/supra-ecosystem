/// Interface extracted from Supra mainnet ABI for `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151::boost_vault`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_helper::boost_vault {

    struct AllowedBoostPackSet has drop, store {
        index: u64,
        pack: hypemarket_helper::boost_vault::BoostPack,
        sender: address,
    }

    struct BoostExecuted has drop, store {
        user: address,
        market: address,
        boost_index: u64,
        collateral_token: address,
        amount: u64,
        duration: u64,
        end_time: u64,
    }

    struct BoostPack has copy, drop, store {
        collateral_token: address,
        price: u64,
        duration: u64,
        allowed: bool,
    }

    struct BoostRecord has copy, drop, store {
        market: address,
        user: address,
        boost_index: u64,
        price: u64,
        end_time: u64,
    }

    struct BoostVaultState has key {
        owner: address,
        extend_ref: supra_framework::object::ExtendRef,
        vault_address: address,
        packs: vector<hypemarket_helper::boost_vault::BoostPack>,
        paused: bool,
        boost_table: supra_framework::table::Table<address, hypemarket_helper::boost_vault::BoostRecord>,
    }

    struct OwnerChanged has drop, store {
        old_owner: address,
        new_owner: address,
    }

    struct VaultPaused has drop, store {
        paused: bool,
        sender: address,
    }

    struct VaultWithdraw has drop, store {
        recipient: address,
        collateral_token: address,
        amount: u64,
        sender: address,
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun boost(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun get_all_boost_packs(): vector<hypemarket_helper::boost_vault::BoostPack> {
        abort 0
    }

    #[view]
    public fun get_boost_pack_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_boosts_for_markets(
        arg0: vector<address>
    ): vector<supra_framework::option::Option<hypemarket_helper::boost_vault::BoostRecord>> {
        abort 0
    }

    #[view]
    public fun get_owner(): address {
        abort 0
    }

    #[view]
    public fun get_vault_address(): address {
        abort 0
    }

    #[view]
    public fun is_paused(): bool {
        abort 0
    }

    public entry fun migrate_vault<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun pack_allowed(
        arg0: &hypemarket_helper::boost_vault::BoostPack
    ): bool {
        abort 0
    }

    public fun pack_collateral_token(
        arg0: &hypemarket_helper::boost_vault::BoostPack
    ): address {
        abort 0
    }

    public fun pack_duration(
        arg0: &hypemarket_helper::boost_vault::BoostPack
    ): u64 {
        abort 0
    }

    public fun pack_price(
        arg0: &hypemarket_helper::boost_vault::BoostPack
    ): u64 {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public fun record_boost_index(
        arg0: &hypemarket_helper::boost_vault::BoostRecord
    ): u64 {
        abort 0
    }

    public fun record_end_time(
        arg0: &hypemarket_helper::boost_vault::BoostRecord
    ): u64 {
        abort 0
    }

    public fun record_market(
        arg0: &hypemarket_helper::boost_vault::BoostRecord
    ): address {
        abort 0
    }

    public fun record_price(
        arg0: &hypemarket_helper::boost_vault::BoostRecord
    ): u64 {
        abort 0
    }

    public fun record_user(
        arg0: &hypemarket_helper::boost_vault::BoostRecord
    ): address {
        abort 0
    }

    public entry fun set_allowed_boost_pack(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: bool
    ) {
        abort 0
    }

    public entry fun set_owner(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun unpause(
        arg0: &signer
    ) {
        abort 0
    }
}
