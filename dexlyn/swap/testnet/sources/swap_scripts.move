/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::swap_scripts`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::swap_scripts {

    public entry fun calculate_swap_result(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun collect_rewarder_for_three(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: address,
        arg5: address
    ) {
        abort 0
    }

    public entry fun collect_rewarder_for_two(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: address
    ) {
        abort 0
    }

    public entry fun exact_input_for_router_three(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public entry fun exact_input_for_router_two(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }

    public entry fun exact_output_for_router_three(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public entry fun exact_output_for_router_two(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }

    public entry fun extact_input_for_router_one(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address
    ) {
        abort 0
    }

    public entry fun extact_output_for_router_one(
        arg0: signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address
    ) {
        abort 0
    }

    public entry fun fetch_positions(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun fetch_ticks(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity_for_three(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity_for_two(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }

}
