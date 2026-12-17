/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::outcome_factory`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::outcome_factory {

    struct TokenMap has key {
        market_to_token: supra_framework::table::Table<vector<u8>, address>,
    }

    public(friend) fun transfer(
        arg0: address,
        arg1: u8,
        arg2: address,
        arg3: address,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun create_token(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u8,
        arg6: supra_framework::string::String,
        arg7: supra_framework::string::String
    ): address {
        abort 0
    }

    public(friend) fun burn_outcome_from(
        arg0: address,
        arg1: u8,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_token_address(
        arg0: address,
        arg1: u8
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_balance(
        arg0: address,
        arg1: u8,
        arg2: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_token_supply(
        arg0: address,
        arg1: u8
    ): u64 {
        abort 0
    }

    public fun hash_address_u8(
        arg0: address,
        arg1: u8
    ): vector<u8> {
        abort 0
    }

    public(friend) fun mint_outcome_to(
        arg0: address,
        arg1: u8,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }
}
