/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::twap`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::twap {

    struct TwapProgress has drop, store {
        twap_hash: vector<u8>,
        parts_filled: u16,
        next_valid_time: u64,
    }

    struct TwapRegistry has key {
        plans: supra_framework::table::Table<address, supra_framework::table::Table<u64, hoglet_intents::twap::TwapProgress>>,
    }

    #[view]
    public fun get_twap_progress(arg0: address, arg1: u64): (u16, u64) {
        abort 0
    }

    #[view]
    public fun preview_twap_bcs(arg0: address, arg1: address, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u16, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: address, arg13: bool): vector<u8> {
        abort 0
    }

    public entry fun settle_twap_part_direct(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u16, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: u64) {
        abort 0
    }

    public entry fun settle_twap_part_single(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: address, arg5: u64, arg6: u64, arg7: u16, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: address, arg14: bool, arg15: vector<u8>, arg16: vector<u8>, arg17: vector<u8>, arg18: vector<address>, arg19: vector<address>) {
        abort 0
    }

}
