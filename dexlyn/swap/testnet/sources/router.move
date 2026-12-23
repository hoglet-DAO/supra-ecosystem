/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::router`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::router {

    public fun add_liquidity<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: u64,
        arg2: supra_framework::coin::Coin<T1>,
        arg3: u64
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>, supra_framework::coin::Coin<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>) {
        abort 0
    }

    #[view]
    public fun calc_optimal_coin_values<T0, T1, T2>(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64) {
        abort 0
    }

    public fun convert_with_current_price(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_amount_in<T0, T1, T2>(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_amount_out<T0, T1, T2>(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_cumulative_prices<T0, T1, T2>(): (u128, u128, u64) {
        abort 0
    }

    #[view]
    public fun get_dao_fee<T0, T1, T2>(): u64 {
        abort 0
    }

    #[view]
    public fun get_dao_fees_config<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_decimals_scales<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_fee<T0, T1, T2>(): u64 {
        abort 0
    }

    #[view]
    public fun get_fees_config<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_pool<T0, T1, T2>(): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_reserves_for_lp_coins<T0, T1, T2>(
        arg0: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_reserves_size<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun is_swap_exists<T0, T1, T2>(): bool {
        abort 0
    }

    public fun register_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun remove_liquidity<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>,
        arg1: u64,
        arg2: u64
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

    public fun swap_coin_for_coin_unchecked<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: u64
    ): supra_framework::coin::Coin<T1> {
        abort 0
    }

    public fun swap_coin_for_exact_coin<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: u64
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

    public fun swap_exact_coin_for_coin<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: u64
    ): supra_framework::coin::Coin<T1> {
        abort 0
    }

}
