/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::scripts`.
/// Signatures only; all function bodies abort.
module dexlyn::scripts {

    public entry fun delegate_account_deposit_fa(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address
    ) {
        abort 0
    }

    public entry fun delegate_account_withdraw_fa(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun house_lp_deposit_fa(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun house_lp_redeem_fa(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

}
