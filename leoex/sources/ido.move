/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::ido`.
/// Signatures only (not original source); all function bodies abort.
module leoex::ido {

    struct Claimed has drop, store {
        id: u64,
        who: address,
        kind: u8,
        amount: u64,
    }

    struct DexSwitched has drop, store {
        id: u64,
        dex: u8,
    }

    struct Ido has key {
        id: u64,
        escrow: leoex::core::Escrow,
        dev: address,
        token: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        logo: supra_framework::string::String,
        description: supra_framework::string::String,
        links: vector<supra_framework::string::String>,
        links_frozen: bool,
        supply: u64,
        dev_tokens: u64,
        sale: u64,
        hard_cap: u64,
        soft_cap: u64,
        k_bps: u64,
        pool_bps: u64,
        dev_launch_bps: u64,
        fee_bps: u64,
        unlock_bps: u64,
        max_wallet: u64,
        vest_months: u64,
        monthly: bool,
        month_secs: u64,
        created_at: u64,
        deadline: u64,
        launch_from: u64,
        dex: u8,
        raised: u64,
        sold: u64,
        n_investors: u64,
        investors: supra_framework::table::Table<address, leoex::ido::Investment>,
        status: u8,
        launched_at: u64,
        pool_tokens: u64,
        pool_money: u64,
        lp_token: address,
        pool_addr: address,
        dev_launch_money: u64,
        dev_stream: u64,
        dev_tokens_claimed: u64,
        dev_stream_claimed: u64,
        sent_to_dead: u64,
    }

    struct IdoCreated has drop, store {
        id: u64,
        dev: address,
        token: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        logo: supra_framework::string::String,
        supply: u64,
        dev_tokens: u64,
        sale: u64,
        hard_cap: u64,
        soft_cap: u64,
        k_bps: u64,
        pool_bps: u64,
        max_wallet: u64,
        vest_months: u64,
        monthly: bool,
        deadline: u64,
        launch_from: u64,
        dex: u8,
    }

    struct IdoStore has key {
        next_id: u64,
        idos: supra_framework::table::Table<u64, address>,
        raising: leoex::core::IndexList,
        launched: leoex::core::IndexList,
        by_dev: supra_framework::table::Table<address, leoex::core::IndexList>,
        by_investor: supra_framework::table::Table<address, leoex::core::IndexList>,
    }

    struct IdoView has copy, drop {
        id: u64,
        addr: address,
        dev: address,
        token: address,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        logo: supra_framework::string::String,
        description: supra_framework::string::String,
        links: vector<supra_framework::string::String>,
        links_frozen: bool,
        supply: u64,
        dev_tokens: u64,
        sale: u64,
        hard_cap: u64,
        soft_cap: u64,
        k_bps: u64,
        pool_bps: u64,
        dev_launch_bps: u64,
        fee_bps: u64,
        unlock_bps: u64,
        max_wallet: u64,
        vest_months: u64,
        monthly: bool,
        created_at: u64,
        deadline: u64,
        launch_from: u64,
        dex: u8,
        raised: u64,
        sold: u64,
        n_investors: u64,
        status: u8,
        launched_at: u64,
        pool_tokens: u64,
        pool_money: u64,
        lp_token: address,
        pool_addr: address,
        dev_launch_money: u64,
        dev_stream: u64,
        dev_tokens_claimed: u64,
        dev_stream_claimed: u64,
        sent_to_dead: u64,
    }

    struct InfoEdited has drop, store {
        id: u64,
        description: supra_framework::string::String,
        links: vector<supra_framework::string::String>,
    }

    struct Invested has drop, store {
        id: u64,
        investor: address,
        paid: u64,
        tokens: u64,
        raised: u64,
        sold: u64,
    }

    struct Investment has copy, drop, store {
        paid: u64,
        tokens: u64,
        claimed: u64,
        refunded: bool,
    }

    struct InvestmentView has copy, drop {
        ido_id: u64,
        status: u8,
        paid: u64,
        tokens: u64,
        claimed: u64,
        claimable: u64,
        refunded: bool,
    }

    struct Launched has drop, store {
        id: u64,
        dex: u8,
        pool_addr: address,
        lp_token: address,
        pool_tokens: u64,
        pool_money: u64,
        dev_launch: u64,
        dev_stream: u64,
        fee_money: u64,
        fee_tokens: u64,
        sent_to_dead: u64,
        dex_fee: u64,
    }

    struct Refunded has drop, store {
        id: u64,
        investor: address,
        amount: u64,
    }

    struct SupplySentToDead has drop, store {
        id: u64,
        amount: u64,
    }

    public entry fun claim_dev_stream(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_dev_tokens(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_tokens(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun close_failed(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun create_ido(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: vector<supra_framework::string::String>,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: bool,
        arg15: u8
    ) {
        abort 0
    }

    public entry fun edit_info(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String,
        arg3: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    #[view]
    public fun get_claimables(
        arg0: address
    ): (vector<u64>, vector<u64>, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_dev_claimable(
        arg0: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_ido(
        arg0: u64
    ): leoex::ido::IdoView {
        abort 0
    }

    #[view]
    public fun get_idos_by_dev(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::ido::IdoView>) {
        abort 0
    }

    #[view]
    public fun get_idos_by_investor(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::ido::IdoView>) {
        abort 0
    }

    #[view]
    public fun get_investment(
        arg0: u64,
        arg1: address
    ): (u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_investments(
        arg0: address
    ): vector<leoex::ido::InvestmentView> {
        abort 0
    }

    #[view]
    public fun get_launched(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::ido::IdoView>) {
        abort 0
    }

    #[view]
    public fun get_raising(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::ido::IdoView>) {
        abort 0
    }

    public fun ido_view_addr(
        arg0: &leoex::ido::IdoView
    ): address {
        abort 0
    }

    public fun ido_view_dex(
        arg0: &leoex::ido::IdoView
    ): u8 {
        abort 0
    }

    public fun ido_view_launch(
        arg0: &leoex::ido::IdoView
    ): (u64, u64, u64, u64, u64, address) {
        abort 0
    }

    public fun ido_view_raise(
        arg0: &leoex::ido::IdoView
    ): (u64, u64, u64, u64) {
        abort 0
    }

    public fun ido_view_status(
        arg0: &leoex::ido::IdoView
    ): u8 {
        abort 0
    }

    public fun ido_view_times(
        arg0: &leoex::ido::IdoView
    ): (u64, u64) {
        abort 0
    }

    public fun ido_view_token(
        arg0: &leoex::ido::IdoView
    ): address {
        abort 0
    }

    public entry fun invest(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun launch(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun launch_preview(
        arg0: u64
    ): (u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    public fun pool_tokens_for(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): u64 {
        abort 0
    }

    public entry fun post_message(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun refund(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun sale_tokens(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ): u64 {
        abort 0
    }

    public entry fun switch_dex(
        arg0: &signer,
        arg1: u64,
        arg2: u8
    ) {
        abort 0
    }

    public fun vested(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: u64
    ): u64 {
        abort 0
    }
}
