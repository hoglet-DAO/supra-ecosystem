/// Interface derived from the project mainnet source for `hoglet_intents::settlement_utils`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::settlement_utils {

    public fun build_route(start_token_in: address, dex_ids: vector<u8>, pools: vector<address>, token_outs: vector<address>): vector<hoglet_agg::types::RouteStep> {
        abort 0
    }

    public fun build_routes(start_token_in: address, dex_ids_list: vector<vector<u8>>, pools_list: vector<vector<address>>, token_outs_list: vector<vector<address>>): vector<vector<hoglet_agg::types::RouteStep>> {
        abort 0
    }

    public fun deposit_fa(recipient: address, asset: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun is_supra_fa(meta: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): bool {
        abort 0
    }

    public fun deliver_and_measure_delta(recipient: address, asset: supra_framework::fungible_asset::FungibleAsset, unwrap_supra_out: bool): u64 {
        abort 0
    }

}
