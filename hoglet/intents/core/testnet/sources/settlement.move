/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::settlement`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::settlement {

    struct IntentFillReceipt {
        intent_hash: vector<u8>,
        solver: address,
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        fill_amount_in: u64,
        remaining_amount_in: u64,
        required_min_out: u64,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
        mode: u8,
    }

    public(friend) fun assert_valid_limit_order_intent(arg0: &hoglet_intents::types::Intent, arg1: u64) {
        abort 0
    }

    public fun close_intent_fill(arg0: supra_framework::fungible_asset::FungibleAsset, arg1: hoglet_intents::settlement::IntentFillReceipt) {
        abort 0
    }

    public fun open_intent_fill(arg0: &signer, arg1: hoglet_intents::types::Intent, arg2: vector<u8>, arg3: vector<u8>, arg4: u64): (supra_framework::fungible_asset::FungibleAsset, hoglet_intents::settlement::IntentFillReceipt) {
        abort 0
    }

    public(friend) fun open_intent_fill_with_mode(arg0: &signer, arg1: hoglet_intents::types::Intent, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: u8): (supra_framework::fungible_asset::FungibleAsset, hoglet_intents::settlement::IntentFillReceipt) {
        abort 0
    }

    public(friend) fun open_limit_order_fill(arg0: &signer, arg1: hoglet_intents::types::Intent, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64, arg4: u64, arg5: vector<u8>): (supra_framework::fungible_asset::FungibleAsset, hoglet_intents::settlement::IntentFillReceipt) {
        abort 0
    }

    #[view]
    public fun preview_intent_bcs(arg0: address, arg1: address, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u16, arg11: u64, arg12: address, arg13: bool): vector<u8> {
        abort 0
    }

    public entry fun settle_hog_match(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u16, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: u64, arg18: address, arg19: address, arg20: address, arg21: address, arg22: u64, arg23: u64, arg24: u64, arg25: u64, arg26: u64, arg27: u64, arg28: u16, arg29: u64, arg30: address, arg31: bool, arg32: vector<u8>, arg33: vector<u8>, arg34: u64) {
        abort 0
    }

    public entry fun settle_intent_direct(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u16, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: u64, arg18: u64) {
        abort 0
    }

    public entry fun settle_intent_single(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u16, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: u64, arg18: vector<u8>, arg19: vector<address>, arg20: vector<address>) {
        abort 0
    }

    public entry fun settle_intent_split(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u16, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: u64, arg18: vector<u64>, arg19: vector<vector<u8>>, arg20: vector<vector<address>>, arg21: vector<vector<address>>) {
        abort 0
    }

}
