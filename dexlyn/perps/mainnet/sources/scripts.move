/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::scripts`.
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
