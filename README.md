# Cryptocurrency UI

Una interfaz de usuario móvil moderna, limpia y de alta fidelidad desarrollada en **Flutter**, diseñada para la gestión, visualización y transacciones de criptoactivos. 

El proyecto destaca por su enfoque ergonómico en la disposición de elementos financieros y el uso de componentes dinámicos para el seguimiento de carteras de inversión.

### Demo en Video
🎬 [Haz clic aquí para ver el video demostrativo de la aplicación](https://x.com/gugu_async/status/1656533377040752641)

### Inspiración del Diseño
La interfaz de usuario se desarrolló tomando como base el diseño publicado en **Dribbble**. Puedes ver la referencia visual aquí:

![Diseño de Referencia](https://cdn.dribbble.com/userupload/35317119/file/original-4671ac1a04108fa6e83776cd36dcf45a.png?resize=1600x1200&vertical=center) 

* **Concepto de Referencia:** [Ver Shot en Dribbble](https://dribbble.com/shots/17417758-Cryptocurrency-App-Mobile)


> ⚠️ **Nota de Propósito:** Este repositorio es una **Prueba de Concepto (PoC)** enfocada en el desarrollo de la interfaz de usuario (UI/UX), arquitecturas limpias de presentación y manejo de estado dinámico. Siéntete libre de clonarlo, bifurcarlo (*fork*) y utilizar el código como base para tus propios desarrollos.

---

## 🚀 Características Clave (UI)

La aplicación gestiona los flujos financieros a través de tres módulos visuales principales:

### 1. Tablero Principal (Dashboard Financiero)
- **Control de Balance:** Despliegue destacado del balance total de la cuenta del usuario.
- **Acciones Rápidas (CTA):** Acceso inmediato a las operaciones de **Enviar**, **Intercambiar (Swap)** y **Recibir** activos.
- **Monitoreo de Mercado:** Listado interactivo con la cotización en tiempo real de criptomonedas clave:
  - Bitcoin (BTC)
  - Ethereum (ETH)
  - Boxels Plus (BPL)
  - Tether (USDT)
- **Indicadores de Rendimiento:** Despliegue visual analítico de porcentajes de ganancias o pérdidas (rendimiento positivo/negativo con códigos de color optimizados).

### 2. Vista de Detalle del Activo (Asset Insights)
- **Estadísticas de la Moneda:** Pantalla dedicada por cada criptoactivo que muestra gráficos o métricas del comportamiento de su valor.
- **Historial de Operaciones:** Sección de movimientos recientes y transacciones ejecutadas de forma exclusiva con la moneda seleccionada.
- **Módulo de Fondeo:** Botón de acción rápida para la recarga (*Top-up*) de saldo del activo.

### 3. Pasarela de Recepción (Gateway QR)
- **Código QR Dinámico:** Pantalla dedicada a la recepción de fondos mediante la generación visual de un código QR enlazado a la dirección de la billetera.
- **Compartición Rápida:** Botón nativo para copiar o compartir la dirección pública de la *wallet* a través de otras aplicaciones.

---

## 🛠️ Requisitos del Sistema y Tecnologías

El proyecto saca provecho de las optimizaciones modernas del lenguaje Dart, específicamente de los **Constructor Tear-offs** (inferencia de tipos en constructores implícitos como funciones de primera clase). Debido a esto, se establecen los siguientes requisitos mínimos de SDK:

- **Dart SDK:** `>= 2.15.0`
- **Flutter SDK:** `>= 2.8.0`

### Dependencias Principales

- **[Flutter Riverpod](https://pub.dev/packages/flutter_riverpod):** Utilizado para la gestión del estado global del tema (`ThemeMode`), garantizando desacoplamiento, testabilidad y renderizado eficiente.

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_riverpod: ^3.3.2
  flutter_svg: ^2.3.0
  google_fonts: ^8.1.0
```
