/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::referral`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::referral {

    struct Funded has drop, store {
        program: address,
        amount: u64,
    }

    struct Program has key {
        token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        quote: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        fee: u64,
        creator: address,
        referrer_bps: u64,
        buyer_bps: u64,
        end: u64,
        budget: u64,
        paid: u64,
        volume: u64,
        extend_ref: supra_framework::object::ExtendRef,
        earned: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct ProgramCreated has drop, store {
        program: address,
        token: address,
        creator: address,
        budget: u64,
        referrer_bps: u64,
        buyer_bps: u64,
        end: u64,
    }

    struct ReferralBuy has drop, store {
        program: address,
        buyer: address,
        referrer: address,
        supra_in: u64,
        tokens_out: u64,
        referrer_reward: u64,
        buyer_bonus: u64,
    }

    struct Registry has key {
        programs: vector<address>,
        by_token: supra_framework::smart_table::SmartTable<address, vector<address>>,
    }

    struct Withdrawn has drop, store {
        program: address,
        amount: u64,
    }

    public entry fun buy(arg0: &signer, arg1: address, arg2: address, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun create_program(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        abort 0
    }

    public fun create_program_from(arg0: address, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: supra_framework::fungible_asset::FungibleAsset, arg4: u64, arg5: u64, arg6: u64): address {
        abort 0
    }

    #[view]
    public fun earned_by(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun fund(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    #[view]
    public fun program_count(): u64 {
        abort 0
    }

    #[view]
    public fun program_info(arg0: address): (address, u64, address, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun programs_of(arg0: address): vector<address> {
        abort 0
    }

    public entry fun withdraw_unused(arg0: &signer, arg1: address) {
        abort 0
    }

}
