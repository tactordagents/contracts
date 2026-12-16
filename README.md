# Tactord Contracts

A local Solidity reference implementation of the CRE allocation rule. This is an EVM computation prototype, not a deployed protocol or a custody contract.

```sh
forge build
forge test
```

The caller supplies already ordered requests and per-request partial allocation flags. The pure function returns allocations and remaining capacity without state changes or external calls. Solidity uses unsigned integers, unlike the safe integer range of the JavaScript implementation. Intent validation, ordering, and duplicate handling remain the caller's responsibility.

The implementation is not audited and has not been deployed to Robinhood Chain or any other network. No token address, RPC, private key, deployment script or transfer function is included. Production settlement would require a separate threat model, permission checks, atomic reservations and integration tests.

[CRE specification](https://github.com/tactordagents/spec) · MIT.
