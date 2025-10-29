## Introducción a Foundry y conceptos aplicados

Este repositorio es una introducción práctica a Foundry, un toolkit rápido y moderno para desarrollar, testear y desplegar contratos inteligentes en EVM. Más que detallar contratos específicos, aquí se resumen los conceptos, prácticas y utilidades clave que verás aplicadas en el código y pruebas del proyecto.

### ¿Qué es Foundry?

Foundry es un conjunto de herramientas escrito en Rust para el ecosistema EVM:
- **forge**: construcción, pruebas, formateo, cobertura, gas reports y scripts de despliegue.
- **cast**: utilidades de línea de comando para interactuar con nodos y contratos (leer estado, enviar tx, decodificar datos, etc.).
- **anvil**: nodo local EVM con cuentas prefundidas, forking y control de tiempo/bloques.

Su foco es: velocidad, DX (developer experience), pruebas sólidas, y compatibilidad con estándares (Solidity, EVM, ABIs).

### Estructura típica del proyecto

- `src/`: contratos de Solidity.
- `test/`: pruebas en Solidity (y, si se quiere, en otros lenguajes) usando `forge-std`.
- `script/`: scripts de despliegue/operación con `forge script`.
- `lib/`: dependencias externas (por ejemplo, `forge-std`, `solmate`).
- `foundry.toml`: configuración de Foundry (compilador, versiones, remappings, etc.).
- `remappings.txt`: mapeos de imports para dependencias.

### Guía inicial con Foundry

1) Instala Foundry con Foundryup (ver docs oficiales).  
2) Compila y ejecuta pruebas del proyecto: `forge build` y `forge test`.  
3) Si necesitas un nodo local, usa `anvil`.  
4) Cuando estés listo para automatizar despliegues, revisa `script/` y ejecuta `forge script`.

### Pruebas en Solidity (forge test)

Foundry promueve escribir pruebas en Solidity, cercanas al código que validan, aprovechando utilidades de `forge-std`:

- `Test`: base de pruebas con aserciones (`assertEq`, `assertTrue`, etc.).
- `Vm`: cheatcodes para manipular entorno (avanzar tiempo/bloques, prank/caller, deal/balances, warps, snapshots, etc.).
- `console`/`console2`: logs de depuración.

Patrones comunes en las pruebas del proyecto:
- Configuración con `setUp()` para inicializar estado compartido.
- Uso de `vm.prank`/`vm.startPrank` para simular distintos `msg.sender` y roles.
- Manejo de revert esperados con `vm.expectRevert`.
- Control del tiempo con `vm.warp` y del bloque con `vm.roll`.
- Simulación de balances con `vm.deal`.

### Fuzzing y pruebas de propiedades

Foundry integra fuzzing de entrada automáticamente:
- Define funciones de test con parámetros (por ejemplo, `test_MiFuncion(uint256 x)`) y Foundry generará casos aleatorios.
- Usa `bound(x, min, max)` para restringir dominios.

Pruebas de propiedades que verás aplicadas:
- Invariantes de estado (p. ej., saldos no negativos, sumas conservativas).
- Idempotencia o monotonicidad en funciones.
- Reversión bajo condiciones inválidas.

Para invariantes avanzadas, puede usarse `StdInvariant` (fuzzing de estado continuo) y configurar `invariant` tests.

### Scripts y despliegue

Además de tests, `forge script` permite:
- Desplegar contratos a `anvil`, testnets o mainnet.
- Ejecutar migraciones y tareas operativas (transferencias, configuración de roles, etc.).
- Soporte para `--broadcast` (enviar transacciones) y `--dry-run` (simulaciones). 
- Integración con `--rpc-url`, `--ledger`, `--hardware-wallets`, o `--keystore`.

### Remappings e imports

Al usar librerías (por ejemplo, `forge-std`, `solmate`), los remappings simplifican imports:
- En `remappings.txt` o `foundry.toml`, se mapean prefijos a rutas en `lib/`.
- Ejemplo de import: `import {Test, console} from "forge-std/Test.sol";`.

### Configuración (`foundry.toml`)

Algunos campos comunes:
- `solc_version`: versión de Solidity.
- `optimizer` y `optimizer_runs`: optimizaciones del compilador.
- `remappings`: atajos para imports.
- `ffi`, `evm_version`, `libs`, `src`, `test`, `script`.

### Técnicas utilizadas en los contratos

- **Checks-Effects-Interactions** y/o `ReentrancyGuard` para mitigar reentradas.  
- **Patrones de pago pull-over-push** para evitar DoS por transferencia.  
- **Control de acceso** con `Ownable`/`AccessControl` y separación clara de roles.  
- **Validación explícita de inputs** y revert con errores claros; uso selectivo de `unchecked` con justificación.  
- **Manejo correcto de `fallback`/`receive`**: mínima lógica y límites de gas.  
- **Interacción segura con ERCs** (`IERC20`, `IERC721`, `IERC165`), `safeTransfer` y verificación de retornos.  
- **Aleatoriedad**: demostración de enfoques inseguros vs. simulaciones más seguras y cuándo usar VRF off-chain.  
- **Pruebas de propiedades**: fuzzing con dominios acotados (`bound`) e invariantes básicas (conservación de saldos, no-negatividad, etc.).

### Buenas prácticas y estilo

- Preferir funciones puras/view donde sea posible.
- Validar inputs explícitamente y revertir con errores claros.
- Minimizar superficies de ataque: visibilidades correctas, `external` cuando aplica, y minimizar estados mutables.
- Emplear patrones de actualización segura (por ejemplo, pausable, ownership transfer en dos pasos).
- Revisar informes de gas y optimizar sin comprometer la seguridad.

### Referencia rápida (mínima)

- Compilar: `forge build`  
- Probar: `forge test`  
- Nodo local: `anvil`

### Recursos recomendados

- Documentación oficial de Foundry: `https://book.getfoundry.sh/`
- forge-std (utilidades de test): `https://github.com/foundry-rs/forge-std`
- Awesome Foundry: `https://github.com/crisgarner/awesome-foundry`
- Seguridad en Solidity: `https://docs.soliditylang.org/` (sección seguridad) y `https://consensys.github.io/smart-contract-best-practices/`

---

