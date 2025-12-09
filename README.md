# NFT Hero System - Sui Workshop

A complete NFT system built on the Sui blockchain, developed during the Sui Workshop in Novi Sad. This project demonstrates core Sui concepts including owned objects, shared objects, programmable transaction blocks (PTBs), and capability-based access control.

## Overview

The NFT Hero System allows users to mint hero NFTs and equip them with weapons. Heroes and weapons are separate tradeable objects, and weapons can be attached to or removed from heroes dynamically. The system tracks global statistics through a shared registry object.

## Features

- **Hero NFT Minting**: Create unique hero characters with custom names, descriptions, and images
- **Weapon System**: Create standalone weapon objects with power attributes
- **Equipment Mechanics**: Equip and unequip weapons to heroes
- **Shared Registry**: Global statistics tracking for all minted NFTs and weapons
- **Admin Controls**: Capability-based minting with MintingCap
- **PTB Composability**: Functions designed for programmable transaction blocks
- **Event Emission**: Track all major actions on-chain

## Project Structure

```
nft/
├── sources/
│   ├── nft.move           # Main NFT module implementation
│   └── nft_tests.move     # Comprehensive test suite
└── Move.toml              # Package configuration
```

## Core Concepts Demonstrated

### Owned Objects
- `HeroNft`: Owned by individual users, can be transferred
- `Weapon`: Standalone tradeable objects
- `MintingCap`: Capability object for admin minting

### Shared Objects
- `NFTRegistry`: Shared object tracking global statistics
- Anyone can read and modify (with proper function calls)
- Demonstrates consensus-based state updates

### Programmable Transaction Blocks
- Functions return objects instead of transferring them
- Enables complex multi-step transactions in a single block
- Example: `mint_nft` -> `create_weapon` -> `equip_weapon` in one PTB

### Capability Pattern
- `MintingCap` required for admin minting functions
- Only capability holders can mint NFTs to arbitrary addresses
- Publisher can create and distribute new capabilities

## Smart Contract Functions

### Public Functions

- `mint_nft()`: Create a new hero NFT (returns object for PTB)
- `create_weapon()`: Create a new weapon (returns object for PTB)
- `equip_weapon()`: Attach a weapon to a hero
- `unequip_weapon()`: Remove a weapon from a hero

### Entry Functions

- `mint_nft_to_sender()`: Mint and transfer NFT to caller
- `mint_weapon_to_sender()`: Create and transfer weapon to caller
- `equip_weapon_entry()`: Entry wrapper for equipping
- `unequip_weapon_to_sender()`: Unequip and transfer to caller

### View Functions

- `get_nft_name()`, `get_nft_description()`, `get_nft_image_url()`
- `has_weapon()`: Check if hero has weapon equipped
- `get_weapon_power()`: Get equipped weapon's power
- `get_total_nfts_minted()`: Global NFT count
- `get_total_weapons_created()`: Global weapon count

### Admin Functions

- `admin_mint_nft()`: Mint NFT to any address (requires MintingCap)
- `create_minting_capability()`: Create new MintingCap (requires Publisher)

## Error Codes

- `EInvalidName (0)`: NFT name is empty or exceeds 50 characters
- `EInvalidDescription (1)`: Description is empty
- `EInvalidImageUrl (2)`: Image URL is empty
- `EWeaponSlotOccupied (3)`: Trying to equip when slot is full
- `ENoWeaponEquipped (4)`: Trying to unequip when no weapon present

## Testing

The project includes a comprehensive test suite covering:

- Basic NFT minting
- Weapon creation and registry tracking
- Weapon equipping and unequipping
- Admin minting with capabilities
- Multiple NFT and weapon tracking
- Error cases and validation

### Running Tests

```bash
sui move test
```

### Test Files

- `test_mint_nft_success`: Verifies basic minting flow
- `test_create_weapon_updates_registry`: Tests weapon creation
- `test_equip_weapon_to_nft`: Tests weapon equipping
- `test_unequip_weapon_from_nft`: Tests weapon removal
- `test_admin_mint_with_capability`: Tests capability-based minting
- `test_multiple_nfts_and_weapons_tracking`: Tests complex scenarios
- `test_cannot_equip_weapon_when_slot_occupied`: Error handling test
- `test_cannot_mint_nft_with_empty_name`: Validation test

## Workshop Notes

This project was created as part of the Sui Workshop in Novi Sad. The code demonstrates:

1. **Object Ownership Models**: Owned vs Shared objects
2. **Capability-Based Security**: Using struct capabilities for access control
3. **PTB Design Patterns**: Functions that return objects for composability
4. **Event-Driven Architecture**: Emitting events for off-chain indexing
5. **Test-Driven Development**: Comprehensive test coverage
6. **Best Practices**: Input validation, proper error handling, clear documentation

## Building and Deployment

### Build the Package

```bash
sui move build
```

### Deploy to Network

```bash
sui client publish --gas-budget 100000000
```

### Initialize Display

The `init` function automatically sets up the Display object with metadata for wallets and explorers.

## Events

The contract emits events for all major actions:

- `NFTMinted`: When a new hero is created
- `WeaponCreated`: When a new weapon is forged
- `WeaponEquipped`: When a weapon is attached to a hero
- `WeaponUnequipped`: When a weapon is removed from a hero

## License

This project was created for educational purposes during the Sui Workshop in Novi Sad.

## Acknowledgments

Created during the Sui Workshop in Novi Sad as a learning resource for understanding Sui Move development patterns and best practices.
