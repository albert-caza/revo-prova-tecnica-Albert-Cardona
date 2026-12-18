# Revo - Prova tècnica (Albert Cardona)

Solució als 4 exercicis de la prova tècnica de REVO, escrits en **Swift** com a un únic Swift Package.

## Com executar cada exercici

Tots es llancen des de l'arrel del repositori. El flag `-q` amaga els missatges de compilació i només mostra la sortida del programa.

| Exercici | Comanda |
|---|---|
| 1. Collections (GitHubScore) | `swift run -q GitHubScore` |
| 2. Collections 2 (ProductsStore) | `swift run -q ProductsStore` |
| 3. Refactor (MoviesStore) | `swift run -q MoviesStore` |
| 4. Testing (PrimesNumbers) | `swift test` |

Els tests es troben a `Tests/PrimesNumbersTests/` i cobreixen `primes(upTo:)`. Per tenir una sortida més nitida als tests de PrimesNumbers executar:

```bash
swift test 2>&1 | grep -E "Test Case.*(passed|failed)|Executed [0-9]+ tests"
```
