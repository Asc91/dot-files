#!/usr/bin/env bash
#
# check_external_monitor.sh
#
# Detects whether an external monitor is connected under Hyprland.
# Laptop panel is assumed to match "eDP-*" (standard on Linux).
#
# Exit codes:
#   0 = external monitor connected
#   1 = no external monitor connected
#   2 = hyprctl/jq not available or hyprctl call failed
#
# Usage:
#   ./check_external_monitor.sh            # just check, use exit code
#   ./check_external_monitor.sh -v          # verbose, prints names
#
# Can also be sourced to get LAPTOP / EXTERNAL variables:
#   source ./check_external_monitor.sh
#   echo "$EXTERNAL"

set -euo pipefail

STATE="${1:-}"
if [[ "$STATE" != "open" && "$STATE" != "closed" ]]; then
  LID_STATE_FILE=$(find /proc/acpi/button/lid -name state 2>/dev/null | head -n1)
  if [[ -n "$LID_STATE_FILE" ]] && grep -q closed "$LID_STATE_FILE"; then
    STATE="closed"
  else
    STATE="open"
  fi
fi

# --- sanity checks -----------------------------------------------------
if ! command -v hyprctl >/dev/null 2>&1; then
  echo "Error: hyprctl not found." >&2
  exit 2
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "Error: jq not found. Install with: sudo pacman -S jq" >&2
  exit 2
fi

MONITORS_JSON=$(hyprctl monitors -j 2>/dev/null) || {
  echo "Error: failed to query hyprctl monitors." >&2
  exit 2
}

# --- parse ---------------------------------------------------------------
LAPTOP="eDP-1"
EXTERNAL=$(echo "$MONITORS_JSON" | jq -r '.[] | select(.name | test("^eDP") | not) | .name' | head -n1)
EXTERNAL_RESOLUTION="preferred"  # External monitor resolution@refresh
LAPTOP_RESOLUTION="1920x1080"    # Laptop monitor resolution@refresh
EXTERNAL_SCALE="1"               # External monitor scaling factor
LAPTOP_SCALE="1"                 # Laptop monitor scaling factor
EXTERNAL_POSITION="auto"         # External monitor position
LAPTOP_POSITION_DUAL="auto-left" # Laptop position in dual mode
LAPTOP_POSITION_SOLO="auto-left" # Laptop position when alone
# Workspace distribution
EXTERNAL_WS="${EXTERNAL_WS:-1 2 3 4 5}" # Workspaces for external monitor
LAPTOP_WS="${LAPTOP_WS:-6 7 8 9 10}"    # Workspaces for laptop monitor

# --- report ----------------------------------------------------------------
if [[ "$STATE" == "closed" ]]; then
  if [[ -n "$EXTERNAL" ]]; then
    notify-send "External Only"
    # Enable external and disable laptop using configured values
    hyprctl eval "hl.monitor({output = '${EXTERNAL}', mode = '${EXTERNAL_RESOLUTION}', position = '${LAPTOP_POSITION_SOLO}', scale = ${EXTERNAL_SCALE}})"
    sleep 0.25
    hyprctl eval "hl.monitor({ output = '${LAPTOP}', disabled = true })"
    sleep 0.25

  else
    notify-send "Lock System"
    hyprctl eval "hl.monitor({ output = '${LAPTOP}', disabled = false})"
    ../scripts/LockScreen.sh
  fi
else
  if [[ -n "$EXTERNAL" ]]; then
    notify-send "Dual Monitor"
    hyprctl eval "hl.monitor({ output = '${LAPTOP}', disabled = false})"
    sleep 0.25
    hyprctl eval "hl.monitor({output = '${LAPTOP}', mode = '${LAPTOP_RESOLUTION}', position = '${LAPTOP_POSITION_SOLO}', scale = ${LAPTOP_SCALE}})"
    sleep 0.25
    hyprctl eval "hl.monitor({output = '${EXTERNAL}', mode = '${EXTERNAL_RESOLUTION}', position = '${EXTERNAL_POSITION}', scale = ${EXTERNAL_SCALE}})"

  else
    notify-send "Laptop Only"
    hyprctl eval "hl.monitor({ output = '${LAPTOP}', disabled = false})"
    sleep 0.25
    hyprctl eval "hl.monitor({output = '${LAPTOP}', mode = '${LAPTOP_RESOLUTION}', position = '${LAPTOP_POSITION_SOLO}', scale = ${LAPTOP_SCALE}})"
    sleep 0.25
    # external will be null, hyprland will probably handle this
    # hyprctl eval 'hl.monitor({ output = ${EXTERNAL}, disabled = true })'
  fi
fi
