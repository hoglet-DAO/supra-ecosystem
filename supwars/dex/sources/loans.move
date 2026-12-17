/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::loans`.
/// Signatures only; all function bodies abort.
module dex::loans {

    struct AllowedChanged has drop, store {
        asset: address,
        on: bool,
        time: u64,
    }

    struct Claimed has drop, store {
        id: u64,
        lender: address,
        borrower: address,
        col_kind: u8,
        col_asset: address,
        col_amount: u64,
        time: u64,
    }

    struct Closed has drop, store {
        id: u64,
        poster: address,
        status: u8,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        treasury: address,
        fee_bps: u64,
        max_days: u64,
        nft_on: bool,
        paused: bool,
        block_hooks: bool,
        allow_only: bool,
        allowed: vector<address>,
        lendable: vector<address>,
        next_id: u64,
        deals: supra_framework::table::Table<u64, address>,
        live: supra_framework::table::Table<u64, u64>,
        live_len: u64,
        pos: supra_framework::table::Table<u64, u64>,
        by_user: supra_framework::table::Table<address, vector<u64>>,
        open_of: supra_framework::table::Table<address, u64>,
        extra: supra_framework::table::Table<u64, vector<u8>>,
    }

    struct Deal has key {
        id: u64,
        kind: u8,
        lender: address,
        borrower: address,
        asset: address,
        amount: u64,
        interest: u64,
        rate_bps: u64,
        days: u64,
        rules: vector<dex::loans::Rule>,
        col_kind: u8,
        col_asset: address,
        col_amount: u64,
        open_until: u64,
        created: u64,
        start: u64,
        due: u64,
        ended: u64,
        status: u8,
        fee_bps: u64,
        fee: u64,
        held_for: address,
        pay_held: u64,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct DealView has copy, drop, store {
        id: u64,
        addr: address,
        kind: u8,
        lender: address,
        borrower: address,
        asset: address,
        amount: u64,
        interest: u64,
        rate_bps: u64,
        days: u64,
        rule_kinds: vector<u8>,
        rule_assets: vector<address>,
        rule_mins: vector<u64>,
        col_kind: u8,
        col_asset: address,
        col_amount: u64,
        open_until: u64,
        created: u64,
        start: u64,
        due: u64,
        ended: u64,
        status: u8,
        fee_bps: u64,
        fee: u64,
        held_for: address,
        pay_held: u64,
    }

    struct Extended has drop, store {
        id: u64,
        lender: address,
        due: u64,
        time: u64,
    }

    struct Held has drop, store {
        id: u64,
        to: address,
        time: u64,
    }

    struct LendableChanged has drop, store {
        asset: address,
        on: bool,
        time: u64,
    }

    struct Posted has drop, store {
        id: u64,
        kind: u8,
        poster: address,
        asset: address,
        amount: u64,
        interest: u64,
        rate_bps: u64,
        days: u64,
        rule_kinds: vector<u8>,
        rule_assets: vector<address>,
        rule_mins: vector<u64>,
        open_until: u64,
        fee_bps: u64,
        time: u64,
    }

    struct Repaid has drop, store {
        id: u64,
        lender: address,
        borrower: address,
        paid: u64,
        returned: u64,
        time: u64,
    }

    struct Rule has copy, drop, store {
        kind: u8,
        asset: address,
        min: u64,
    }

    struct SettingsChanged has drop, store {
        operator: address,
        pending: address,
        treasury: address,
        fee_bps: u64,
        max_days: u64,
        nft_on: bool,
        paused: bool,
        block_hooks: bool,
        allow_only: bool,
        time: u64,
    }

    struct Started has drop, store {
        id: u64,
        lender: address,
        borrower: address,
        asset: address,
        amount: u64,
        fee: u64,
        col_kind: u8,
        col_asset: address,
        col_amount: u64,
        due: u64,
        time: u64,
    }

    struct Withdrawn has drop, store {
        id: u64,
        to: address,
        time: u64,
    }

    public entry fun accept(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun deal(
        arg0: u64
    ): dex::loans::DealView {
        abort 0
    }

    #[view]
    public fun deals(
        arg0: vector<u64>
    ): vector<dex::loans::DealView> {
        abort 0
    }

    #[view]
    public fun deals_of(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    public entry fun expire(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun expire_many(
        arg0: &signer,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public entry fun extend(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun fund(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun guards(): (bool, bool, vector<address>) {
        abort 0
    }

    #[view]
    public fun lendable(): vector<address> {
        abort 0
    }

    #[view]
    public fun live_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::loans::DealView> {
        abort 0
    }

    public entry fun post_offer(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u8>,
        arg6: vector<address>,
        arg7: vector<u64>,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun post_request(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: address,
        arg7: u64,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun repay(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_allow_only(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_allowed(
        arg0: &signer,
        arg1: vector<address>,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_block_hooks(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_lendable(
        arg0: &signer,
        arg1: vector<address>,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_max_days(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_nft(
        arg0: &signer,
        arg1: bool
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
    public fun settings(): (address, address, address, u64, u64, bool, bool, u64, u64) {
        abort 0
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
