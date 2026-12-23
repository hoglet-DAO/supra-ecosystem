/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::large_packages`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::large_packages {

    struct StagingArea has key {
        metadata_serialized: vector<u8>,
        code: supra_framework::smart_table::SmartTable<u64, vector<u8>>,
        last_module_idx: u64,
    }

    public entry fun cleanup_staging_area(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun stage_code_chunk(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u16>,
        arg3: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun stage_code_chunk_and_publish_to_account(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u16>,
        arg3: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun stage_code_chunk_and_publish_to_object(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u16>,
        arg3: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun stage_code_chunk_and_upgrade_object_code(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u16>,
        arg3: vector<vector<u8>>,
        arg4: supra_framework::object::Object<supra_framework::code::PackageRegistry>
    ) {
        abort 0
    }
}
