# Style Guide

## Tipografia

**Font principal:** Roboto  
**Fonte:** Google Fonts — `https://fonts.google.com/specimen/Roboto`

| Uso | Variante | Tamanho | Peso |
|---|---|---|---|
| Título de tela | Roboto | 28px | Bold 700 |
| Subtítulo | Roboto | 20px | Medium 500 |
| Corpo de texto | Roboto | 16px | Regular 400 |
| Caption / label | Roboto | 12px | Regular 400 |
| Botão | Roboto | 14px | Medium 500 |

---

## Paleta de Cores

### Primárias

| Nome | Hex | Uso |
|---|---|---|
| `primary` | `#003C33` | Cor principal — fundos, botões primários |
| `primary-light` | `#005C4E` | Hover, estados ativos |
| `primary-dark` | `#002620` | Sombras, bordas |
| `on-primary` | `#FFFFFF` | Texto sobre fundo primary |

### Secundárias

| Nome | Hex | Uso |
|---|---|---|
| `secondary` | `#C8A96E` | Destaques, pistas descobertas, ícones dourados |
| `secondary-light` | `#E0C98A` | Hover sobre secondary |
| `on-secondary` | `#1A1A1A` | Texto sobre fundo secondary |

### Neutras

| Nome | Hex | Uso |
|---|---|---|
| `background` | `#0D1F1C` | Fundo geral do jogo |
| `surface` | `#122B26` | Cards, painéis, overlays |
| `surface-variant` | `#1A3830` | Superfícies elevadas |
| `outline` | `#2E524A` | Bordas, divisores |
| `on-background` | `#E8F0EE` | Texto sobre background |
| `on-surface` | `#D4E4E0` | Texto sobre surface |

### Semânticas

| Nome | Hex | Uso |
|---|---|---|
| `success` | `#4CAF82` | Pista confirmada, acusação correta |
| `error` | `#CF6679` | Acusação errada, alerta |
| `warning` | `#E8A838` | Atenção, pista inconclusiva |
| `info` | `#5BA4CF` | Dica, informação neutra |

---

## Sombras e Elevação

```
elevation-1: 0 1px 4px rgba(0, 0, 0, 0.4)   — cards
elevation-2: 0 4px 12px rgba(0, 0, 0, 0.5)  — overlays
elevation-3: 0 8px 24px rgba(0, 0, 0, 0.6)  — modais
```

---

## Bordas e Raios

| Token | Valor | Uso |
|---|---|---|
| `radius-sm` | 4px | Badges, chips |
| `radius-md` | 8px | Botões, inputs |
| `radius-lg` | 16px | Cards, painéis |
| `radius-xl` | 24px | Modais, bottom sheets |

---

## Espaçamento (grid de 8px)

| Token | Valor |
|---|---|
| `space-1` | 4px |
| `space-2` | 8px |
| `space-3` | 12px |
| `space-4` | 16px |
| `space-6` | 24px |
| `space-8` | 32px |
| `space-12` | 48px |
| `space-16` | 64px |

---

## Tokens Flutter (lib/core/theme/app_theme.dart)

```dart
class AppColors {
  static const primary        = Color(0xFF003C33);
  static const primaryLight   = Color(0xFF005C4E);
  static const primaryDark    = Color(0xFF002620);
  static const secondary      = Color(0xFFC8A96E);
  static const background     = Color(0xFF0D1F1C);
  static const surface        = Color(0xFF122B26);
  static const surfaceVariant = Color(0xFF1A3830);
  static const outline        = Color(0xFF2E524A);
  static const onPrimary      = Color(0xFFFFFFFF);
  static const onBackground   = Color(0xFFE8F0EE);
  static const onSurface      = Color(0xFFD4E4E0);
  static const success        = Color(0xFF4CAF82);
  static const error          = Color(0xFFCF6679);
  static const warning        = Color(0xFFE8A838);
}

class AppTextStyles {
  static const _base = TextStyle(fontFamily: 'Roboto', color: AppColors.onBackground);

  static final title    = _base.copyWith(fontSize: 28, fontWeight: FontWeight.w700);
  static final subtitle = _base.copyWith(fontSize: 20, fontWeight: FontWeight.w500);
  static final body     = _base.copyWith(fontSize: 16, fontWeight: FontWeight.w400);
  static final caption  = _base.copyWith(fontSize: 12, fontWeight: FontWeight.w400);
  static final button   = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w500);
}
```

---

## Atmosfera Visual

O tema do jogo é **mistério noir com influência de manuscritos antigos**.

- Fundos escuros com verde-petróleo profundo (`#003C33`)
- Destaques dourados (`#C8A96E`) para pistas e elementos importantes
- Tipografia limpa (Roboto) contrastando com a estética sombria
- Sombras generosas para criar profundidade nas cenas
