module nft::nft;

// === Imports ===
use sui::package::{Publisher};
use sui::display;
use std::string::String;
use std::string::utf8;
use sui::display::Display;

// === Errors ===

// === Constants ===

// === Structs ===

public struct NFT has drop {}

public struct MintingCapability has key, store{
    id : UID,
}

public struct HeroNft has key, store{
    id: UID,
    name: String,
    description: String,
    image_url: String
}

// === Events ===

// === Method Aliases ===

// === Public Functions ===
public fun mint_nft_with_cap (_mint_cap: &MintingCapability, ctx: &mut TxContext){
    
}
// === View Functions ===

// === Admin Functions ===

// === Package Functions ===

// === Private Functions ===
fun init (otw: NFT, ctx: &mut TxContext){
    let sender = tx_context::sender(ctx);
    let publisher: Publisher = sui::package::claim(otw, ctx);



    let mut display: Display<HeroNft> = display::new<HeroNft>(&publisher, ctx);
    let fields = vector[
        utf8(b"name"),
        utf8(b"description"),
        utf8(b"image_url"),
        utf8(b"creator")
    ];
    let values = vector[
        utf8(b"{name}"),
        utf8(b"{description}"),
        utf8(b"{image_url}"),
        utf8(b"SuiWorkshop Novi Sad")
    ];

    let mint_cap: MintingCapability = MintingCapability {
        id: object::new(ctx),
    };
    let nft: HeroNft = HeroNft {
        id: object::new(ctx),
        name: utf8(b"Hero NFT"),
        description: utf8(b"This is a hero NFT"),
        image_url: utf8(b"https://example.com/hero.png")
    };
    display::add_multiple(&mut display, fields, values);
    transfer::public_transfer(publisher, ctx.sender());
    transfer::public_transfer(mint_cap, ctx.sender());
    transfer::public_transfer(display, ctx.sender());
}

// === Test Functions ===