/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::sniper`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::sniper {

    struct Account has store {
        wallet: address,
        extend_ref: supra_framework::object::ExtendRef,
        rules: vector<hellotrade::sniper::Rule>,
        positions: vector<hellotrade::sniper::Position>,
    }

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct BuyKey has copy, drop, store {
        wallet: address,
        coin: address,
    }

    struct CoinSold has drop, store {
        user: address,
        coin: address,
        venue: u8,
        units: u64,
        supra: u64,
    }

    struct CoinWithdrawn has drop, store {
        user: address,
        coin: address,
        units: u64,
    }

    struct Delivered has drop, store {
        user: address,
        rule: u64,
        coin: address,
        units: u64,
    }

    struct Deposited has drop, store {
        user: address,
        amount: u64,
        balance: u64,
    }

    struct DoneKey has copy, drop, store {
        rule: u64,
        coin: address,
    }

    struct KeeperSet has drop, store {
        keeper: address,
        allowed: bool,
    }

    struct ParamsSet has drop, store {
        max_age: u64,
        twap_secs: u64,
        min_per_buy: u64,
        max_batch: u64,
    }

    struct PausedSet has drop, store {
        paused: bool,
    }

    struct PoolRef has copy, drop {
        sqrt: u128,
        quote_is_0: bool,
        fee: u64,
        tax_bps: u64,
    }

    struct Position has copy, drop, store {
        rule: u64,
        coin: address,
        units: u64,
        cost: u64,
        tp_bps: u64,
        tp_sell_bps: u64,
        sl_bps: u64,
        slippage_bps: u64,
        tp_done: bool,
        opened_at: u64,
    }

    struct Route has copy, drop {
        kind: u8,
        venue: u8,
        pool: address,
    }

    struct Rule has copy, drop, store {
        id: u64,
        trigger: u8,
        filter: u8,
        coin: address,
        list: vector<address>,
        amount: u64,
        max_buys: u64,
        budget: u64,
        max_fdv: u64,
        slippage_bps: u64,
        max_tax_bps: u64,
        ends_at: u64,
        tp_bps: u64,
        tp_sell_bps: u64,
        sl_bps: u64,
        paused: bool,
        buys: u64,
        spent: u64,
        created_at: u64,
    }

    struct RuleDeleted has drop, store {
        user: address,
        id: u64,
    }

    struct RuleSet has drop, store {
        user: address,
        rule: hellotrade::sniper::Rule,
    }

    struct SnipeSkipped has drop, store {
        user: address,
        rule: u64,
        coin: address,
        reason: u8,
    }

    struct Sniped has drop, store {
        user: address,
        rule: u64,
        coin: address,
        trigger: u8,
        venue: u8,
        pool: address,
        leader: address,
        supra: u64,
        units: u64,
        kept: bool,
        keeper: address,
    }

    struct Sniper has key {
        admin: address,
        pending_admin: address,
        keepers: vector<address>,
        paused: bool,
        max_age: u64,
        twap_secs: u64,
        min_per_buy: u64,
        max_batch: u64,
        quote: address,
        root: supra_framework::account::SignerCapability,
        accounts: supra_framework::table::Table<address, hellotrade::sniper::Account>,
        done: supra_framework::table::Table<hellotrade::sniper::DoneKey, bool>,
        last_buy: supra_framework::table::Table<hellotrade::sniper::BuyKey, u64>,
        next_rule: u64,
        users: u64,
    }

    struct TargetSkipped has drop, store {
        user: address,
        rule: u64,
        coin: address,
        reason: u8,
    }

    struct TargetSold has drop, store {
        user: address,
        rule: u64,
        coin: address,
        target: u8,
        units: u64,
        supra: u64,
        value: u64,
        cost: u64,
        keeper: address,
    }

    struct TargetsSet has drop, store {
        user: address,
        rule: u64,
        coin: address,
        tp_bps: u64,
        tp_sell_bps: u64,
        sl_bps: u64,
    }

    struct WalletOpened has drop, store {
        user: address,
        wallet: address,
    }

    struct Withdrawn has drop, store {
        user: address,
        amount: u64,
        balance: u64,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun account(arg0: address): (bool, address, u64, u64, u64) {
        abort 0
    }

    public entry fun add_rule(arg0: &signer, arg1: u8, arg2: u8, arg3: address, arg4: vector<address>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64) {
        abort 0
    }

    #[view]
    public fun bought(arg0: u64, arg1: address): bool {
        abort 0
    }

    #[view]
    public fun check_snipe(arg0: address, arg1: u64, arg2: address, arg3: address): (u8, u64) {
        abort 0
    }

    #[view]
    public fun check_target(arg0: address, arg1: u64, arg2: address): (u8, u8, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun coin_info(arg0: address): (u8, u8, address, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, vector<address>, bool, u64, u64, u64, u64, address, address, u64, u64) {
        abort 0
    }

    public entry fun delete_rule(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun deliver(arg0: address, arg1: vector<address>) {
        abort 0
    }

    public entry fun deposit(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun pause_rule(arg0: &signer, arg1: u64, arg2: bool) {
        abort 0
    }

    #[view]
    public fun position(arg0: address, arg1: u64, arg2: address): (bool, u64, u64, u64, u64, u64, bool, u64, u64) {
        abort 0
    }

    #[view]
    public fun position_value(arg0: address, arg1: u64, arg2: address): u64 {
        abort 0
    }

    #[view]
    public fun positions(arg0: address): vector<hellotrade::sniper::Position> {
        abort 0
    }

    #[view]
    public fun preview_snipe(arg0: address, arg1: u64, arg2: address, arg3: address): (u8, u64, u64) {
        abort 0
    }

    #[view]
    public fun rule(arg0: address, arg1: u64): (bool, u8, u8, address, vector<address>, u64, u64, u64, u64, u64, u64, u64, vector<u64>, bool, u64, u64) {
        abort 0
    }

    #[view]
    public fun rules(arg0: address): vector<hellotrade::sniper::Rule> {
        abort 0
    }

    public entry fun sell_coin(arg0: &signer, arg1: address, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public entry fun sell_targets(arg0: &signer, arg1: address, arg2: vector<address>, arg3: vector<u64>, arg4: u64) {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_keeper(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_params(arg0: &signer, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public entry fun set_paused(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun set_targets(arg0: &signer, arg1: u64, arg2: address, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun snipe(arg0: &signer, arg1: address, arg2: vector<address>, arg3: vector<u64>, arg4: vector<address>, arg5: u64) {
        abort 0
    }

    #[view]
    public fun wallet_address(arg0: address): address {
        abort 0
    }

    public entry fun withdraw(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun withdraw_coin(arg0: &signer, arg1: address) {
        abort 0
    }

}
