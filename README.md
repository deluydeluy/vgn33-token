# Vega Nikola 33 (VGN33)

Jeton du projet **VEGA SPACE AI** ([vegaspaceai.com](https://vegaspaceai.com)), pôle d’intelligence artificielle de **Cyber Pléiade OÜ (Estonie)**.

VGN33 est le véhicule prévu pour financer le développement de VEGA SPACE AI. Ce n’est pas une part du capital de la société et il ne donne droit à aucun dividende. Aucune promesse de rendement. Les jetons ne sont pas encore proposés à la vente.

## Contrat (Ethereum mainnet)

| | |
|---|---|
| Nom | Vega Nikola 33 |
| Symbole | VGN33 |
| Réseau | Ethereum (mainnet) |
| Contrat | [`0xBB5B9f22390136cFE981E9a46a82BEef24A0F875`](https://etherscan.io/address/0xBB5B9f22390136cFE981E9a46a82BEef24A0F875) |
| Transaction de création | [`0x7cbabfe194c4eebcdb4b8909a6b4f86e62dc6f6403478dba78f7eaa1a24b2e37`](https://etherscan.io/tx/0x7cbabfe194c4eebcdb4b8909a6b4f86e62dc6f6403478dba78f7eaa1a24b2e37) |
| Bloc | 26 545 481 (2 décembre 2026) |
| Quantité fixe | 150 000 000 (18 décimales) |
| Brûlage | oui |
| Émission supplémentaire | non |
| Destinataire au déploiement | `0xF36d6a96392706B71267e46325853988AddDC4ca` (toute la quantité) |
| Prix de référence | 0,02 € par jeton (prix de vente prévu, **pas** une promesse de peg ni de rachat) |
| Société émettrice | Cyber Pléiade OÜ (Estonie) |
| Source vérifiée | [Sourcify — correspondance exacte](https://repo.sourcify.dev/1/0xBB5B9f22390136cFE981E9a46a82BEef24A0F875) |

Page d’ajout à MetaMask (logo inclus) : [vgn33-deploy.vercel.app/ajouter](https://vgn33-deploy.vercel.app/ajouter).

Présentation : [vegaspaceai.com/vgn33](https://vegaspaceai.com/vgn33/).  
Investissement (ouverture prochaine) : [vegaspaceai.com/investissement](https://vegaspaceai.com/investissement/).

## Répartition prévue

Toute la quantité est d’abord sur le portefeuille indiqué ci-dessus. La répartition se fait ensuite par transferts (et, pour l’équipe, vers un contrat de vesting, durée encore à confirmer) :

| Poste | Part | Quantité |
|---|---|---|
| Réserve VEGA | 60 % | 90 000 000 |
| Investisseurs | 20 % | 30 000 000 |
| Équipe (verrouillée 1 à 2 ans) | 10 % | 15 000 000 |
| Bonus / partenaires | 10 % | 15 000 000 |

Cette répartition est prévue et susceptible d’évoluer. Elle n’est publiée que dans ce dépôt, pas sur les pages publiques du site.

## Un projet de technologie, autour de l’intelligence artificielle

Équipe : **Dr Stéphane Deluy de Ganay**, fondateur, et l’équipe d’employés IA de Staff IA 2035. Aucun autre membre humain n’est ajouté ici.

### Ce qui existe déjà (faits vérifiables)

- **Plateforme VEGA SPACE AI** — [vegaspaceai.com](https://vegaspaceai.com) : laboratoire expérimental et pôle de démonstration en intelligence artificielle.
- **Héphaïstos** — en ligne depuis le 1er décembre 2026, [hephaistos-vega-space-ai.vercel.app](https://hephaistos-vega-space-ai.vercel.app) et [fiche sur le site](https://vegaspaceai.com/projets/hephaistos/). Chiffres publiés sur la page du projet : 509 932 sites miniers de sources officielles, test à l’aveugle avec une AUC de 0,716 en Espagne et au Portugal, connexion réelle à Sentinel-2 et Landsat (modèle de fondation Prithvi-EO-2.0).
- **Staff IA 2035** — [staff-ia-2035-site.vercel.app](https://staff-ia-2035-site.vercel.app) : application d’employés IA, avec un salon d’activité visible. Parmi les métiers présentés sur le site : Auguste (directeur), Clémence (secrétaire), un commercial, Octave (trader), et d’autres agents spécialisés (rédactrice, comptable en lecture seule, juriste, etc.). Rien ne sort sans validation humaine, d’après le site.
- **VGN33** — créé le 2 décembre 2026 sur Ethereum, source vérifiée sur Sourcify (correspondance exacte du bytecode de création et d’exécution).

### Feuille de route

- **Fait** : plateforme VEGA SPACE AI ; Héphaïstos (1er décembre 2026) ; création de VGN33 (2 décembre 2026).
- **Prévu** : construction de Cassandre et de Séléné Minéralis, prévue pour début décembre 2026 ; fiche d’information Etherscan ; livre blanc MiCA avant toute vente ; ouverture des achats ultérieurement.

## Logo

Fichiers dans `logo/` : `vgn33_logo_256.png` (256×256, pour les portefeuilles et Etherscan), `vgn33_logo_512.jpg`, `vgn33_logo.jpg`.

### Affichage du logo (feuille de route)

1. **Portefeuille** — page `wallet_watchAsset` : [vgn33-deploy.vercel.app/ajouter](https://vgn33-deploy.vercel.app/ajouter). Si le jeton est déjà dans MetaMask sans logo, le masquer d’abord puis le rajouter depuis cette page.
2. **Etherscan** — textes prêts dans [`docs/etherscan-token-info.md`](docs/etherscan-token-info.md). La soumission du formulaire Etherscan demande un compte et une signature depuis le portefeuille `0xF36d…DC4ca` ; elle n’est pas faite depuis ce dépôt.
3. **CoinGecko** — demande d’ajout ultérieure, une fois le jeton en circulation et les conditions de CoinGecko réunies.

Une liste au format Uniswap Token Lists se trouve dans [`tokenlist.json`](tokenlist.json), avec l’URL publique du logo.

## Fichiers

- `src/VegaToken.sol` — le contrat
- `remix/VegaToken.flattened.sol` — source aplatie (Remix / vérification)
- `src/TeamVesting.sol` — verrouillage optionnel de la part équipe (durée à confirmer)
- `test/VegaToken.t.sol` — tests locaux Foundry
- `deploy-page/` — pages statiques de création et d’ajout à MetaMask
- `docs/etherscan-token-info.md` — textes pour le formulaire Etherscan

Compilation : Solidity 0.8.31, optimiseur 200 runs, evmVersion osaka.

```bash
forge install OpenZeppelin/openzeppelin-contracts
forge build
forge test -vv
```

Les tests tournent sur une chaîne locale uniquement.
