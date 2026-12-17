/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::crystara_admin_blindbox_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::crystara_admin_blindbox_v1 {

    struct Decimal has store {
        value: u64,
        scale: u8,
    }

    struct PlatformFeeSettings has key {
        blindbox_platformFee_Percent: crystara::crystara_admin_blindbox_v1::Decimal,
        nft_totalRoyalty_Percent: crystara::crystara_admin_blindbox_v1::Decimal,
        nft_RoyaltiesToCreator_Percent: crystara::crystara_admin_blindbox_v1::Decimal,
        nft_RoyaltiesToPlatform_Percent: crystara::crystara_admin_blindbox_v1::Decimal,
        signer_cap: supra_framework::account::SignerCapability,
    }

    public fun decimal_add(
        arg0: &crystara::crystara_admin_blindbox_v1::Decimal,
        arg1: &crystara::crystara_admin_blindbox_v1::Decimal
    ): crystara::crystara_admin_blindbox_v1::Decimal {
        abort 0
    }

    public fun decimal_create(
        arg0: u64,
        arg1: u8
    ): crystara::crystara_admin_blindbox_v1::Decimal {
        abort 0
    }

    public fun decimal_divide(
        arg0: &crystara::crystara_admin_blindbox_v1::Decimal,
        arg1: &crystara::crystara_admin_blindbox_v1::Decimal
    ): crystara::crystara_admin_blindbox_v1::Decimal {
        abort 0
    }

    public fun decimal_multiply(
        arg0: &crystara::crystara_admin_blindbox_v1::Decimal,
        arg1: &crystara::crystara_admin_blindbox_v1::Decimal
    ): crystara::crystara_admin_blindbox_v1::Decimal {
        abort 0
    }

    public fun decimal_subtract(
        arg0: &crystara::crystara_admin_blindbox_v1::Decimal,
        arg1: &crystara::crystara_admin_blindbox_v1::Decimal
    ): crystara::crystara_admin_blindbox_v1::Decimal {
        abort 0
    }
}
