/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::orders`.
/// Signatures only; all function bodies abort.
module dex::orders {

    struct Closed has drop, store {
        id: u64,
        owner: address,
        status: u8,
        refund: u64,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        keepers: vector<address>,
        treasury: address,
        fee_bps: u64,
        min_fee: u64,
        min_order: u64,
        bond: u64,
        min_ref: u64,
        oracle_age: u64,
        atmos: vector<address>,
        paused: bool,
        next_id: u64,
        orders: supra_framework::table::Table<u64, address>,
        open: supra_framework::table::Table<u64, u64>,
        open_len: u64,
        pos: supra_framework::table::Table<u64, u64>,
        by_owner: supra_framework::table::Table<address, vector<u64>>,
        open_of: supra_framework::table::Table<address, u64>,
        router: supra_framework::object::ExtendRef,
        extra: supra_framework::table::Table<u64, vector<u8>>,
    }

    struct Exits has key {
        tp_out: u64,
        trail_bps: u64,
        seen_q: u64,
        seen_at: u64,
        extra: vector<u8>,
    }

    struct ExitsSet has drop, store {
        id: u64,
        owner: address,
        tp_out: u64,
        trail_bps: u64,
        time: u64,
    }

    struct Filled has drop, store {
        id: u64,
        owner: address,
        keeper: address,
        amount_in: u64,
        amount_out: u64,
        fee: u64,
        done: u64,
        left: u64,
        batch: u64,
        supra_usd: u128,
        time: u64,
    }

    struct MinPartSet has drop, store {
        min_part: u64,
        time: u64,
    }

    struct Order has key {
        id: u64,
        owner: address,
        kind: u8,
        asset_in: address,
        asset_out: address,
        amount: u64,
        left: u64,
        min_out: u64,
        max_out: u64,
        usd_price: u128,
        usd_trigger: u128,
        tdec: u8,
        slices: u64,
        done: u64,
        interval: u64,
        next_at: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        got: u64,
        fees: u64,
        fee_bps: u64,
        min_fee: u64,
        bond: u64,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct OrderView has copy, drop, store {
        id: u64,
        owner: address,
        kind: u8,
        asset_in: address,
        asset_out: address,
        amount: u64,
        left: u64,
        min_out: u64,
        max_out: u64,
        slices: u64,
        done: u64,
        interval: u64,
        next_at: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        got: u64,
        fees: u64,
        fee_bps: u64,
        min_fee: u64,
        bond: u64,
        usd_price: u128,
        usd_trigger: u128,
        tdec: u8,
    }

    struct Parts has key {
        extra: vector<u8>,
    }

    struct PartsConfig has key {
        min_part: u64,
    }

    struct PartsSet has drop, store {
        id: u64,
        owner: address,
        time: u64,
    }

    struct Placed has drop, store {
        id: u64,
        owner: address,
        kind: u8,
        asset_in: address,
        asset_out: address,
        amount: u64,
        min_out: u64,
        max_out: u64,
        usd_price: u128,
        usd_trigger: u128,
        slices: u64,
        interval: u64,
        expires: u64,
        time: u64,
    }

    struct Repriced has drop, store {
        id: u64,
        owner: address,
        min_out: u64,
        max_out: u64,
        tp_out: u64,
        time: u64,
    }

    struct SettingsChanged has drop, store {
        operator: address,
        treasury: address,
        fee_bps: u64,
        min_fee: u64,
        min_order: u64,
        bond: u64,
        min_ref: u64,
        oracle_age: u64,
        paused: bool,
        keepers: vector<address>,
        atmos: vector<address>,
        time: u64,
    }

    struct SiteFee has key {
        to: address,
        bps: u64,
        paid: u64,
    }

    struct SiteFeePaid has drop, store {
        id: u64,
        owner: address,
        to: address,
        amount: u64,
        time: u64,
    }

    struct SiteFeeSet has drop, store {
        id: u64,
        owner: address,
        to: address,
        bps: u64,
        time: u64,
    }

    struct TrailRaised has drop, store {
        id: u64,
        owner: address,
        keeper: address,
        trigger: u64,
        time: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun atmos_pools(): vector<address> {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun count_of(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun exits_of(
        arg0: vector<u64>
    ): vector<u64> {
        abort 0
    }

    public entry fun expire(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun fee_for(
        arg0: u64
    ): u64 {
        abort 0
    }

    public entry fun fill(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: vector<vector<address>>,
        arg3: vector<vector<u8>>,
        arg4: vector<vector<address>>,
        arg5: vector<u64>
    ) {
        abort 0
    }

    public entry fun fill_parts(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: vector<u64>,
        arg3: vector<vector<address>>,
        arg4: vector<vector<u8>>,
        arg5: vector<vector<address>>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun keepers(): vector<address> {
        abort 0
    }

    #[view]
    public fun max_site_fee_bps(): u64 {
        abort 0
    }

    #[view]
    public fun min_part(): u64 {
        abort 0
    }

    #[view]
    public fun open_count_of(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun open_orders(
        arg0: u64,
        arg1: u64
    ): vector<dex::orders::OrderView> {
        abort 0
    }

    #[view]
    public fun open_routes(): bool {
        abort 0
    }

    #[view]
    public fun order(
        arg0: u64
    ): dex::orders::OrderView {
        abort 0
    }

    #[view]
    public fun orders_of(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<dex::orders::OrderView> {
        abort 0
    }

    #[view]
    public fun parts_of(
        arg0: vector<u64>
    ): vector<bool> {
        abort 0
    }

    public entry fun place(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64
    ) {
        abort 0
    }

    public entry fun place_bracket(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: address,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun place_parts(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun place_parts_with_fee(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun place_trail(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: address,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun place_usd(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u128,
        arg6: u128,
        arg7: u64,
        arg8: u64,
        arg9: u64
    ) {
        abort 0
    }

    public entry fun place_usd_with_fee(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u128,
        arg6: u128,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: address,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun place_with_fee(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: address,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun raise_trail(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun reprice(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun set_atmos_pools(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun set_fees(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun set_keepers(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun set_min_part(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_min_ref(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_open_routes(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_oracle_age(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (address, address, u64, u64, u64, bool, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun site_fee(
        arg0: u64
    ): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun site_fees(
        arg0: vector<u64>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun supra_usd_price(): (u128, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun trail_limits(): (u64, u64) {
        abort 0
    }
}
