/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::settlement_utils`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::settlement_utils {

    public fun build_route(arg0: address, arg1: vector<u8>, arg2: vector<address>, arg3: vector<address>): vector<hoglet_agg::types::RouteStep> {
        abort 0
    }

    public fun build_routes(arg0: address, arg1: vector<vector<u8>>, arg2: vector<vector<address>>, arg3: vector<vector<address>>): vector<vector<hoglet_agg::types::RouteStep>> {
        abort 0
    }

    public fun deliver_and_measure_delta(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset, arg2: bool): u64 {
        abort 0
    }

    public fun deposit_fa(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun is_supra_fa(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): bool {
        abort 0
    }

}
