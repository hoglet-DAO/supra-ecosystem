/// Interface derived from the project testnet source for `hoglet_intents::token_profile`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::token_profile {

    public fun classify_token(owner: address, token: address): u8 {
        abort 0
    }

    public fun profile_unknown(): u8 {
        abort 0
    }

    public fun profile_vanilla(): u8 {
        abort 0
    }

    public fun profile_deposit_only(): u8 {
        abort 0
    }

    public fun profile_withdraw_only(): u8 {
        abort 0
    }

    public fun profile_deposit_and_withdraw(): u8 {
        abort 0
    }

    public fun profile_derived_only(): u8 {
        abort 0
    }

}
