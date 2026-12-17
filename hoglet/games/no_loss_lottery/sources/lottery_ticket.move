/// Interface extracted from Supra mainnet ABI for `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0::lottery_ticket`.
/// Signatures only; all function bodies abort. Not original upstream source.
module no_loss_lottery::lottery_ticket {

    friend no_loss_lottery::no_loss_lottery;

    struct Passport has key {
        wallet: address,
        minted_at: u64,
    }

    struct PassportCollection has key {
        creator_extend_ref: supra_framework::object::ExtendRef,
        collection_name: supra_framework::string::String,
    }

    struct PassportMinted has drop, store {
        wallet: address,
        passport: address,
    }

    struct PassportRegistry has key {
        passports: supra_framework::table::Table<address, address>,
        minted: u64,
        enabled: bool,
    }

    public(friend) fun ensure_passport(arg0: address, arg1: address) {
        abort 0
    }

    #[view]
    public fun get_ticket_address(arg0: address, arg1: address): (address) {
        abort 0
    }

    public(friend) fun init_collection(arg0: &signer) {
        abort 0
    }

    public(friend) fun set_enabled(arg0: address, arg1: bool) {
        abort 0
    }

}
