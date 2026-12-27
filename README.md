# MemePassport

Private buyer, public fairness. Prove you qualify for a memecoin launch without showing your main wallet.

## What it does
Passport tier from wallet age and holding history, public launch rules locked by commitment, one claim per nullifier, selective receipt, cap check, registry contract for BSC testnet.

## Honest scope
Salted hash commitment, not a zero knowledge proof. Four.meme integration is read only in this hackathon build. No real token launch, no deposit, no KYC.

## Run tests
`node --test`

## Security
Threat model covers bot multi wallet, replay, dev rule changes, cap violation, wallet linking, salt guessing and registry abuse. See NASKAH-KERANGKA-PIKIRAN.md.
