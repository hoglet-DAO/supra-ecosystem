/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::vault {

    struct Account has store {
        supra: u64,
        holdings: vector<hellotrade::vault::Holding>,
        rule: std::option::Option<hellotrade::vault::Rule>,
        version: u64,
        day: u64,
        spent_day: u64,
        spent_total: u64,
        gen: u64,
    }

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct Claimed has drop, store {
        coin: address,
        units: u64,
    }

    struct CoinWithdrawn has drop, store {
        user: address,
        coin: address,
        units: u64,
        left: u64,
    }

    struct Copied has drop, store {
        follower: address,
        leader: address,
        coin: address,
        is_buy: bool,
        venue: u8,
        pool: address,
        supra: u64,
        units: u64,
        leader_units: u64,
    }

    struct CopyBatch has drop, store {
        keeper: address,
        leader: address,
        coin: address,
        is_buy: bool,
        venue: u8,
        pool: address,
        supra: u64,
        units: u64,
        copied: u64,
        skipped: u64,
        leader_units: u64,
    }

    struct CopySkipped has drop, store {
        follower: address,
        leader: address,
        coin: address,
        is_buy: bool,
        reason: u8,
        leader_units: u64,
    }

    struct Deposited has drop, store {
        user: address,
        amount: u64,
        balance: u64,
    }

    struct Holding has copy, drop, store {
        coin: address,
        units: u64,
        shares: u128,
        gen: u64,
    }

    struct KeeperSet has drop, store {
        keeper: address,
        allowed: bool,
    }

    struct Listed has drop, store {
        coin: address,
        pool: address,
    }

    struct Mark has copy, drop, store {
        leader_units: u64,
        lot: u128,
        gen: u64,
    }

    struct MarkKey has copy, drop, store {
        follower: address,
        leader: address,
        coin: address,
    }

    struct ParamsSet has drop, store {
        twap_secs: u64,
        min_per_buy: u64,
        max_batch: u64,
    }

    struct PausedSet has drop, store {
        paused: bool,
    }

    struct Plan has drop {
        route: hellotrade::vault::Route,
        pref: hellotrade::vault::PoolRef,
        cur: u64,
        status: vector<u8>,
        amounts: vector<u64>,
        ref_in: vector<u64>,
        ref_out: vector<u64>,
        slips: vector<u64>,
        caps: vector<u64>,
        total: u64,
        used: u64,
        out: u64,
    }

    struct PoolRef has copy, drop {
        sqrt: u128,
        quote_is_0: bool,
        fee: u64,
        tax_bps: u64,
    }

    struct Route has copy, drop {
        kind: u8,
        venue: u8,
        pool: address,
    }

    struct Rule has copy, drop, store {
        leaders: vector<address>,
        per_buy: u64,
        copy_sells: bool,
        daily_budget: u64,
        total_budget: u64,
        max_slippage_bps: u64,
        max_fdv: u64,
        ends_at: u64,
        paused: bool,
    }

    struct RuleChanged has drop, store {
        user: address,
        version: u64,
        active: bool,
        leaders: vector<address>,
        per_buy: u64,
        copy_sells: bool,
        daily_budget: u64,
        total_budget: u64,
        max_slippage_bps: u64,
        max_fdv: u64,
        ends_at: u64,
        paused: bool,
    }

    struct SoldOwn has drop, store {
        user: address,
        coin: address,
        venue: u8,
        units: u64,
        supra: u64,
    }

    struct Vault has key {
        admin: address,
        pending_admin: address,
        keepers: vector<address>,
        paused: bool,
        twap_secs: u64,
        min_per_buy: u64,
        max_batch: u64,
        quote: address,
        extend_ref: supra_framework::object::ExtendRef,
        listed: supra_framework::table::Table<address, address>,
        accounts: supra_framework::table::Table<address, hellotrade::vault::Account>,
        marks: supra_framework::table::Table<hellotrade::vault::MarkKey, hellotrade::vault::Mark>,
        supra_total: u64,
        coin_totals: supra_framework::table::Table<address, u64>,
        users: u64,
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
    public fun account(arg0: address): (u64, u64, u64, u64, bool) {
        abort 0
    }

    public entry fun claim_graduated(arg0: address) {
        abort 0
    }

    public entry fun clear_rule(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, vector<address>, bool, u64, u64, u64, address) {
        abort 0
    }

    public entry fun copy_buy(arg0: &signer, arg1: address, arg2: address, arg3: vector<address>, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun copy_sell(arg0: &signer, arg1: address, arg2: address, arg3: vector<address>, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun deposit(arg0: &signer, arg1: u64) {
        abort 0
    }

    #[view]
    public fun holding(arg0: address, arg1: address): u64 {
        abort 0
    }

    #[view]
    public fun holdings(arg0: address): (vector<address>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun mark(arg0: address, arg1: address, arg2: address): (u64, u64) {
        abort 0
    }

    public entry fun pause_rule(arg0: &signer, arg1: bool) {
        abort 0
    }

    #[view]
    public fun preview(arg0: address, arg1: address, arg2: vector<address>, arg3: bool): (vector<u8>, vector<u64>, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun route_of(arg0: address): (u8, u8, address) {
        abort 0
    }

    #[view]
    public fun rule(arg0: address): (bool, vector<address>, u64, bool, u64, u64, u64, u64, u64, bool) {
        abort 0
    }

    public entry fun sell_own(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_keeper(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_listed(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

    public entry fun set_params(arg0: &signer, arg1: u64, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun set_paused(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun set_rule(arg0: &signer, arg1: vector<address>, arg2: u64, arg3: bool, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        abort 0
    }

    #[view]
    public fun solvency(arg0: address): (u64, u64) {
        abort 0
    }

    #[view]
    public fun totals(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun units_held(arg0: address, arg1: address): u64 {
        abort 0
    }

    #[view]
    public fun vault_address(): address {
        abort 0
    }

    public entry fun withdraw(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun withdraw_coin(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

}
