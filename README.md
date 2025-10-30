# Foundry Upgradeable Smart Contracts

A minimal implementation of upgradeable smart contracts using the UUPS (Universal Upgradeable Proxy Standard) pattern with Foundry.

## Overview

This project demonstrates how to:
- Deploy upgradeable smart contracts using UUPS proxies
- Upgrade contract implementations while preserving state
- Test upgradeable contracts in Foundry
- Use OpenZeppelin's upgradeable contract libraries

## Project Structure
```
foundry-upgrades/
├── lib/                    # Dependencies
├── script/
│   ├── DeployBox.s.sol    # Deployment script for BoxV1
│   └── UpgradeBox.s.sol   # Upgrade script to BoxV2
├── src/
│   ├── BoxV1.sol          # Initial implementation
│   └── BoxV2.sol          # Upgraded implementation
├── test/
│   └── DeployAndUpgradeTest.t.sol  # Upgrade tests
└── foundry.toml           # Foundry configuration
```

## Contracts

### BoxV1
- Initial implementation with basic storage
- UUPS upgradeable pattern
- Owner-controlled upgrades
- Version tracking

### BoxV2
- Upgraded implementation
- Adds `setNumber()` functionality
- Maintains storage layout compatibility
- Incremented version number

## Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Git

### Installation
```bash
# Clone the repository
git clone <your-repo-url>
cd foundry-upgrades

# Install dependencies
forge install

# Build contracts
forge build
```

### Testing
```bash
# Run all tests
forge test

# Run with verbosity
forge test -vvvv

# Run specific test
forge test --match-test testUpgrades
```

## How Upgrades Work

1. **Deploy Proxy**: Points to BoxV1 implementation
2. **User Interactions**: All calls delegated to BoxV1
3. **Deploy BoxV2**: New implementation deployed
4. **Upgrade**: Proxy updated to point to BoxV2
5. **State Preserved**: All storage remains intact
```
User → Proxy (Storage) → BoxV1 (Logic)
                    ↓ Upgrade
User → Proxy (Storage) → BoxV2 (Logic) ✅ Same storage!
```

## Dependencies

- [OpenZeppelin Contracts Upgradeable](https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable)
- [Foundry DevOps](https://github.com/Cyfrin/foundry-devops)

## Resources

- [OpenZeppelin Upgrades](https://docs.openzeppelin.com/upgrades-plugins/1.x/)
- [EIP-1822: UUPS](https://eips.ethereum.org/EIPS/eip-1822)
- [EIP-1967: Proxy Storage Slots](https://eips.ethereum.org/EIPS/eip-1967)
- [Foundry Book](https://book.getfoundry.sh/)


## Initial Commit
```
feat: implement UUPS upgradeable smart contract pattern

- Add BoxV1 with basic storage and version tracking
- Add BoxV2 with setNumber functionality
- Implement DeployBox script for initial deployment
- Implement UpgradeBox script for upgrades
- Add comprehensive test suite for deployment and upgrades
- Configure OpenZeppelin upgradeable contracts
- Add foundry-devops for deployment tracking

Storage layout maintained across versions for safe upgrades.
Owner-controlled upgrade mechanism using UUPS pattern.
```

## Alternative Commit Messages (if committing in stages)

### For initial setup:
```
chore: initialize foundry project with upgradeable contracts setup

- Configure foundry.toml
- Install OpenZeppelin upgradeable contracts
- Install foundry-devops tools
- Set up project structure
```

### For contracts:
```
feat: add BoxV1 and BoxV2 upgradeable implementations

- Implement BoxV1 with UUPS upgradeability
- Implement BoxV2 with additional setNumber feature
- Maintain storage layout compatibility
- Add version tracking for both implementations
```

### For scripts:
```
feat: add deployment and upgrade scripts

- Add DeployBox.s.sol for initial proxy deployment
- Add UpgradeBox.s.sol for upgrading to V2
- Integrate foundry-devops for deployment tracking
- Handle ownership and authorization properly
```

### For tests:
```
test: add comprehensive upgrade testing suite

- Test initial deployment of BoxV1
- Test upgrade from V1 to V2
- Verify state preservation across upgrades
- Test new V2 functionality
- Validate version tracking
```

## Semantic Commit Types

Use these prefixes for future commits:

- `feat:` New features
- `fix:` Bug fixes
- `docs:` Documentation changes
- `test:` Test additions/changes
- `refactor:` Code refactoring
- `chore:` Maintenance tasks
- `perf:` Performance improvements
- `style:` Code style changes

## Example Future Commits
```
feat: add BoxV3 with additional features

fix: resolve storage collision in upgrade path

docs: update README with deployment instructions

test: add edge case tests for upgrade scenarios

refactor: optimize gas usage in setNumber function

chore: update OpenZeppelin dependencies to v5.0