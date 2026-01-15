#!/usr/bin/env bash

load_config() {
    local config_file="$BASE_DIR/limeseeker.conf"

    # Läs in filen om den finns
    if [[ -f "$config_file" ]]; then
        source "$config_file"
    fi

    # ----------------------------------------
    # Sätt standardvärden (Defaults)
    # Används om variabeln saknas i conf-filen
    # ----------------------------------------

    # Standardmapp för rapporter
    : "${LOG_DIR:="$BASE_DIR/reports"}"

    # Standardvärde för publika skanningar (Säkerhet)
    : "${ALLOW_PUBLIC_SCAN:="false"}"

    # Standardvärde för Nmap timing
    : "${NMAP_TIMING:="T3"}"
    
    # Standardvärde för max antal rader i output
    : "${MAX_DISPLAY_LINES:=10}"
    
    # Om LOG_DIR inte börjar med / (är relativ), lägg till BASE_DIR framför
    if [[ "$LOG_DIR" != /* ]]; then
        LOG_DIR="$BASE_DIR/$LOG_DIR"
    fi
}