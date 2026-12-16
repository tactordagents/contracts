# Tactord Contracts

<p><img src="https://raw.githubusercontent.com/tactordagents/Tactord/main/public/tactord.svg" width="42" alt="Tactord mark"></p>

[![CI](https://github.com/tactordagents/contracts/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/tactordagents/contracts/actions/workflows/test.yml)

[Website](https://tactord.com) · [Ecosystem](https://github.com/tactordagents) · [Changelog](CHANGELOG.md)

A local Solidity reference implementation of the CRE allocation rule. This is an EVM computation prototype, not a deployed protocol or a custody contract.

```sh
forge build
forge test
```

The caller supplies already ordered requests and per-request partial allocation flags. The pure function returns allocations and remaining capacity without state changes or external calls. Solidity uses unsigned integers, unlike the safe integer range of the JavaScript implementation. Intent validation, ordering, and duplicate handling remain the caller's responsibility.

The implementation is not audited and has not been deployed to Robinhood Chain or any other network. No RPC, private key, deployment script or transfer function is included in the reference implementation. Production settlement would require a separate threat model, permission checks, atomic reservations and integration tests.

[CRE specification](https://github.com/tactordagents/spec) · MIT.

## Tactord token

Ticker: **$TACTORD**  
Token contract address (project-supplied): `0x1d0c2ed0b02d2e6660b3ca6dd5f983e98d2681f4`

For project information, see the [official profile](https://github.com/tactordagents). The token address is not a deployment address for the CRE engine or reference contracts and is not required to run this repository.
