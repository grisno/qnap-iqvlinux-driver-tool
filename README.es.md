# qnap-iqvlinux-driver-tool

Toolkit no oficial para compilar y utilizar de forma controlada el driver Intel `iqvlinux` en sistemas QNAP con kernel `5.10.60-qnap` y arquitectura x86_64.

El repositorio mantiene separado el código fuente GPL-2.0 de Intel `iqvlinux` 1.2.0.3 de los binarios generados en cada Release y compila el módulo contra los metadatos ABI exactos del kernel QNAP.

## Objetivo

| Elemento | Valor |
| --- | --- |
| Versión del proyecto | `1.0.0` |
| Versión Intel iqvlinux | `1.2.0.3` |
| Kernel | `5.10.60-qnap` |
| Arquitectura | `x86_64` |
| Vermagic esperado | `5.10.60-qnap SMP mod_unload` |
| CONFIG_MODVERSIONS | desactivado |
| Firma de módulos | desactivada |

## Funcionamiento de GitHub Actions

Un push normal solo valida estructura, versiones, sintaxis shell y checksum del buildkit. No compila ningún `.ko` ni guarda artifacts de Actions.

Al crear un tag como `v1.0.0`, el workflow de Release extrae el buildkit QNAP, compila `iqvlinux.ko`, verifica ELF x86_64, versión, vermagic y símbolos contra `Module.symvers`, genera los paquetes y publica la Release.

## Uso en QNAP

```sh
sh ./runtime/load-iqvlinux.sh
sh ./runtime/status.sh
sh ./runtime/collect-state.sh
sh ./runtime/unload-iqvlinux.sh
```

El cargador no descarga `ixgbe`, no cambia el binding PCI, no instala el módulo de forma persistente y no escribe EEPROM/NVM. `/dev/nal` se crea con permisos `0600`.

## Herramientas Intel de NVM

El repositorio no distribuye `nvmupdate64e`, imágenes de firmware, bases de configuración de actualización ni volcados EEPROM. Consulta `tools/README.md`.

## Advertencia de seguridad

`iqvlinux` permite acceso privilegiado de bajo nivel a PCI/MMIO/DMA mediante `/dev/nal`. Debe utilizarse únicamente durante diagnósticos controlados y descargarse después.

## Licencia

Consulta [LICENSE](LICENSE) y [NOTICE.md](NOTICE.md).

Proyecto comunitario independiente, no afiliado ni soportado por Intel o QNAP.
