/// Interface extracted from Supra mainnet ABI for `0x81d6612bb40d99e79fa99114a82953a3a19971b37b147ea269ce4a535288fbb8::dao_treasury`.
/// Signatures only; all function bodies abort.
module dao_router::dao_treasury {

    struct DonationCoinEvent has drop, store {
        dao_address: address,
        donor: address,
        coin_type: supra_framework::string::String,
        amount: u64,
        auto_wrapped: bool,
        timestamp: u64,
    }

    struct DonationFAEvent has drop, store {
        dao_address: address,
        donor: address,
        metadata_address: address,
        amount: u64,
        timestamp: u64,
    }

    struct DonationNFTEvent has drop, store {
        dao_address: address,
        donor: address,
        nft_address: address,
        is_wrapped_v1: bool,
        timestamp: u64,
    }

    public entry fun donate_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun donate_fa(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun donate_nft(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::object::Object<0x4::token::Token>
    ) {
        abort 0
    }

    public entry fun donate_nft_v1(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64
    ) {
        abort 0
    }
}
