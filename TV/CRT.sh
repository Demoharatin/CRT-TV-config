#!/bin/bash
set -e

INTERNAL="eDP-1"
OUTPUT="VGA-1"
MODE="1024x576i_50_perfect"
#MODELINE="20.00 1024 1056 1152 1280 576 577 582 625 interlace -hsync -vsync"
MODELINE="20.00 960 1024 1120 1280 540 560 565 625 interlace -hsync -vsync"

# 1. Тимчасово перемикаємо VGA на авто або вимикаємо, щоб звільнити режим перед видаленням
xrandr --output "$OUTPUT" --auto 2>/dev/null || true

# 2. Повне очищення: відв'язуємо від порту і видаляємо старий режим з пам'яті Xorg
xrandr --delmode "$OUTPUT" "$MODE" 2>/dev/null || true
xrandr --rmmode "$MODE" 2>/dev/null || true

# 3. Чисте створення та реєстрація режиму
xrandr --newmode "$MODE" $MODELINE
xrandr --addmode "$OUTPUT" "$MODE"

# 4. Активація: eDP-1 основний, VGA-1 праворуч із новою роздільною здатністю
xrandr --output "$INTERNAL" --primary --auto \
       --output "$OUTPUT" --mode "$MODE" --right-of "$INTERNAL"
       
       
#MODELINE = "ПіксельКлок   H_act  H_sync_start  H_sync_end  H_total   V_act  V_sync_start  V_sync_end  V_total  [прапорці]"
#                            │          └──────┬──────┘         │       │          └──────┬──────┘        │
#                       Ширина роб.        Положення          15.625  Висота          Положення         50 Гц
#                          столу             зсуву             кГц     роб.             зсуву           поле
#                                         (вліво/вправо)              столу          (вгору/вниз)
