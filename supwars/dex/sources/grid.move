/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::grid`.
/// Signatures only; all function bodies abort.
module dex::grid {

    struct Grid has key {
        id: u64,
        owner: address,
        token: address,
        tdec: u8,
        reverse: bool,
        prices: vector<u128>,
        sides: vector<u8>,
        amts: vector<u64>,
        base: u64,
        profit_supra: u64,
        profit_token: u64,
        earned_supra: u64,
        earned_token: u64,
        round_trips: u64,
        fills: u64,
        fees: u64,
        stop_loss: u128,
        take_profit: u128,
        slip_bps: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        fee_bps: u64,
        min_fee: u64,
        perk_token: address,
        perk_min: u64,
        perk_fee_bps: u64,
        bond: u64,
        start_fee: u64,
        site_to: address,
        site_bps: u64,
        site_paid: u64,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct GridClosed has drop, store {
        id: u64,
        owner: address,
        status: u8,
        supra: u64,
        token: u64,
        token_left: u64,
        sold: u64,
        got: u64,
        fee: u64,
        site_fee: u64,
        time: u64,
    }

    struct GridConfig has key {
        fee_bps: u64,
        min_fee: u64,
        min_cell: u64,
        max_levels: u64,
        max_grids: u64,
        max_life: u64,
        start_fee: u64,
        bond: u64,
        perk_token: address,
        perk_min: u64,
        perk_fee_bps: u64,
        perk_max_grids: u64,
        perk_start_fee: u64,
        paused: bool,
        next_id: u64,
        grids: supra_framework::table::Table<u64, address>,
        open: supra_framework::table::Table<u64, u64>,
        open_len: u64,
        pos: supra_framework::table::Table<u64, u64>,
        by_owner: supra_framework::table::Table<address, vector<u64>>,
        open_of: supra_framework::table::Table<address, u64>,
        router: supra_framework::object::ExtendRef,
        extra: supra_framework::table::Table<u64, vector<u8>>,
    }

    struct GridFilled has drop, store {
        id: u64,
        owner: address,
        keeper: address,
        side: u8,
        cells: vector<u64>,
        amount_in: u64,
        amount_out: u64,
        fee: u64,
        site_fee: u64,
        profit: u64,
        perk: bool,
        time: u64,
    }

    struct GridProfitTaken has drop, store {
        id: u64,
        owner: address,
        supra: u64,
        token: u64,
        time: u64,
    }

    struct GridSettingsChanged has drop, store {
        fee_bps: u64,
        min_fee: u64,
        min_cell: u64,
        max_levels: u64,
        max_grids: u64,
        max_life: u64,
        start_fee: u64,
        bond: u64,
        perk_token: address,
        perk_min: u64,
        perk_fee_bps: u64,
        perk_max_grids: u64,
        perk_start_fee: u64,
        paused: bool,
        time: u64,
    }

    struct GridStarted has drop, store {
        id: u64,
        grid: address,
        owner: address,
        token: address,
        reverse: bool,
        levels: u64,
        buy_cells: u64,
        base: u64,
        supra_in: u64,
        token_in: u64,
        start_fee: u64,
        bond: u64,
        perk: bool,
        site_to: address,
        site_bps: u64,
        expires: u64,
        time: u64,
    }

    struct GridStopsSet has drop, store {
        id: u64,
        owner: address,
        stop_loss: u128,
        take_profit: u128,
        slip_bps: u64,
        time: u64,
    }

    struct GridView has copy, drop, store {
        addr: address,
        id: u64,
        owner: address,
        token: address,
        tdec: u8,
        reverse: bool,
        prices: vector<u128>,
        sides: vector<u8>,
        amts: vector<u64>,
        base: u64,
        profit_supra: u64,
        profit_token: u64,
        earned_supra: u64,
        earned_token: u64,
        round_trips: u64,
        fills: u64,
        fees: u64,
        stop_loss: u128,
        take_profit: u128,
        slip_bps: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        fee_bps: u64,
        min_fee: u64,
        perk_token: address,
        perk_min: u64,
        perk_fee_bps: u64,
        bond: u64,
        start_fee: u64,
        site_to: address,
        site_bps: u64,
        site_paid: u64,
        supra_held: u64,
        token_held: u64,
    }

    public entry fun claim_left(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun counts_of(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun expire(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun fill(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u64>,
        arg3: vector<vector<address>>,
        arg4: vector<vector<u8>>,
        arg5: vector<vector<address>>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun fill_stop_loss(
        arg0: &signer,
        arg1: u64,
        arg2: vector<vector<address>>,
        arg3: vector<vector<u8>>,
        arg4: vector<vector<address>>,
        arg5: vector<u64>
    ) {
        abort 0
    }

    public entry fun fill_take_profit(
        arg0: &signer,
        arg1: u64,
        arg2: vector<vector<address>>,
        arg3: vector<vector<u8>>,
        arg4: vector<vector<address>>,
        arg5: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun grid(
        arg0: u64
    ): dex::grid::GridView {
        abort 0
    }

    #[view]
    public fun grids_of(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<dex::grid::GridView> {
        abort 0
    }

    #[view]
    public fun has_perk(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun open_grids(
        arg0: u64,
        arg1: u64
    ): vector<dex::grid::GridView> {
        abort 0
    }

    #[view]
    public fun perk(): (address, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun set_entry(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_limits(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_perk(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun set_stops(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: u128,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (u64, u64, u64, u64, u64, u64, u64, u64, bool, u64, u64) {
        abort 0
    }

    public entry fun start(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: vector<u128>,
        arg4: u64,
        arg5: u64,
        arg6: u128,
        arg7: u128,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<address>,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u64
    ) {
        abort 0
    }

    public entry fun start_with_fee(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: vector<u128>,
        arg4: u64,
        arg5: u64,
        arg6: u128,
        arg7: u128,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: vector<address>,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: address,
        arg17: u64
    ) {
        abort 0
    }

    public entry fun stop(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun take_profit_out(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
