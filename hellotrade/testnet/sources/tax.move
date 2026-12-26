/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::tax`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::tax {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct Config has store {
        token: address,
        creator: address,
        tax_wallet: address,
        holder_sink: address,
        buy_bps: u64,
        sell_bps: u64,
        holders_bps: u64,
        creator_bps: u64,
        burn_bps: u64,
        guard: hellotrade::tax::Guard,
        last_buy: supra_framework::smart_table::SmartTable<address, u64>,
        burn_ref: std::option::Option<supra_framework::fungible_asset::BurnRef>,
    }

    struct Guard has copy, drop, store {
        start: u64,
        duration: u64,
        max_buy: u64,
        max_wallet: u64,
        cooldown: u64,
    }

    struct GuardEnded has drop, store {
        pool: address,
    }

    struct RegistrarSet has drop, store {
        registrar: address,
        allowed: bool,
    }

    struct Registry has key {
        admin: address,
        pending_admin: address,
        registrars: vector<address>,
        pools: supra_framework::smart_table::SmartTable<address, hellotrade::tax::Config>,
        by_token: supra_framework::smart_table::SmartTable<address, vector<address>>,
    }

    struct Renounced has drop, store {
        pool: address,
    }

    struct TaxChanged has drop, store {
        pool: address,
        buy_bps: u64,
        sell_bps: u64,
        holders_bps: u64,
        creator_bps: u64,
        burn_bps: u64,
        tax_wallet: address,
        holder_sink: address,
    }

    struct TaxCollected has drop, store {
        pool: address,
        token: address,
        is_buy: bool,
        amount: u64,
        to_holders: u64,
        to_creator: u64,
        burned: u64,
    }

    struct TaxRegistered has drop, store {
        pool: address,
        token: address,
        creator: address,
        buy_bps: u64,
        sell_bps: u64,
        holders_bps: u64,
        creator_bps: u64,
        burn_bps: u64,
        tax_wallet: address,
        holder_sink: address,
        guard_duration: u64,
        max_buy: u64,
        max_wallet: u64,
        cooldown: u64,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public(friend) fun check_buy(arg0: address, arg1: std::option::Option<address>, arg2: u64, arg3: u64) {
        abort 0
    }

    public(friend) fun collect(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset, arg2: bool) {
        abort 0
    }

    #[view]
    public fun config(arg0: address): (address, address, address, address, u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun end_guard(arg0: &signer, arg1: address) {
        abort 0
    }

    #[view]
    public fun guard(arg0: address): (u64, u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun guard_active(arg0: address): bool {
        abort 0
    }

    public fun has_pools(arg0: address): bool {
        abort 0
    }

    #[view]
    public fun is_taxed(arg0: address): bool {
        abort 0
    }

    public entry fun lower_taxes(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    #[view]
    public fun pools_of(arg0: address): vector<address> {
        abort 0
    }

    public fun rates(arg0: address, arg1: address): (bool, bool, u64) {
        abort 0
    }

    public fun register(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: address, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: std::option::Option<supra_framework::fungible_asset::BurnRef>) {
        abort 0
    }

    #[view]
    public fun registrars(): vector<address> {
        abort 0
    }

    public entry fun renounce(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_holder_sink(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

    public entry fun set_registrar(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_split(arg0: &signer, arg1: address, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public entry fun set_tax_wallet(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

}
