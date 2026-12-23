# Current SupraNova EVM ABI (documented surface)

There is **no complete public ABI**. As of 2026-12-22:

- Etherscan has no verified source or ABI for the TokenBridge, Hypernova,
  TokenVault or FeeOperator implementations, nor for their ERC1967 proxies
  (the API answers `Contract source code not verified`).
- `supranova.ai` is behind a Cloudflare challenge, so bundled ABIs cannot be read.
- The upstream repo is outdated (see `README.md`).

What follows is only the integration surface that Supra documents, plus
selectors checked against the deployed bytecode. It is not a complete ABI.

## TokenBridge proxy (Ethereum mainnet `0x4ef3DE5d92C9d5D49205C3Ee16F84A1F538e70f5`)

| Function | Selector | Evidence |
|---|---|---|
| `sendTokens(uint64 chainId, address token, uint256 amount, bytes32 receiver, bytes32 payload)` | `0xe297b8e5` | Selector in deployed bytecode and in mainnet transactions |
| `sendNative(uint64 chainId, bytes32 receiver, bytes32 payload) payable` | `0x7f894677` | Selector in deployed bytecode and in mainnet transactions |
| `inboundTokenFee(uint64 chainId, uint256 amount, address token) returns (uint64 finalAmount, uint64 feeCutToService, uint64 relayerReward, uint256 dust)` | `0xd245b8c1` | Selector in deployed bytecode; signature documented |
| `nativeToken() returns (address)` | `0xe1758bd8` | Selector in deployed bytecode |

Other documented entry points whose signatures are not published (do not guess):
`receiveTokensFromSupra`, `receiveNativeFromSupra`.

## Upstream interfaces are historical

Selectors from `interfaces/upstream/ITokenBridgeService.sol` that are **not** in
the deployed TokenBridge bytecode:

| Function | Selector |
|---|---|
| `sendTokens(address tokenAddr, uint256 amount, bytes32 receiverAddr, bytes32 payload, uint64 toChainId)` | `0xc4b76fc9` |
| `sendNative(bytes32 receiverAddr, uint256 amount, bytes32 payload, uint64 toChainId)` | `0x74bc5ff9` |

The parameter order and the types changed, so calls built from the upstream
interface will not work against mainnet.

## Related deployed selectors

- Hypernova (implementation `0x63930b53...7b6b30`): `postMessage(bytes,uint64)`
  = `0x31742f35` is still present, plus `0x97564d90`, the function called by
  TokenBridge.
- TokenVault (implementation `0x700cedab...1f31a6`): `nativeToken()` =
  `0xe1758bd8` and `0xb4392018` (called by TokenBridge) are present. The
  upstream `release(address,uint256,address)` = `0x15f41501` is **not**.

## Verification method

Runtime bytecode was fetched from a public Ethereum RPC, walked as EVM opcodes,
and every `PUSH4` dispatcher constant collected; method IDs were cross-checked
against Etherscan transaction lists. This proves selectors, not full signatures.
