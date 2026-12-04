# SDK wallet validation fixture

This fixture is copied from the MIT-licensed `examples/wallet` at SDK 0.6.8
commit `072352bac1c682505625d60ed6b92ce6618db63c`. Rust code, ABI and measured
resource record are upstream; only the dependency path points to this
repository's pinned guest crate. It allows each participant in the local
vesting journey to use a separately deployed wallet. The fixture and its local
funding are not deployment credentials or production wallet qualification.
