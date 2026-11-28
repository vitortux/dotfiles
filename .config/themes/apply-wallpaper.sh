#!/bin/sh

set -eu

themes_root="$HOME/.config/themes"
theme_dir="$themes_root/current"

if [ "$#" -eq 2 ] && [ "$1" = "--file" ]; then
    wallpaper=$2
    [ -n "$wallpaper" ] || {
        printf 'Wallpaper vazio.\n' >&2
        exit 1
    }
else
    if [ "$#" -eq 2 ] && [ "$1" = "--theme" ]; then
        case "$2" in
            ''|*[!A-Za-z0-9_-]*)
                printf 'Nome de tema inválido: %s\n' "$2" >&2
                exit 2
                ;;
        esac
        theme_dir="$themes_root/$2"
    elif [ "$#" -ne 0 ]; then
        printf 'Uso: apply-wallpaper.sh [--theme nome-do-tema | --file caminho]\n' >&2
        exit 2
    fi

    wallpaper_file="$theme_dir/wallpaper"

    # Ao trocar de tema, um wallpaper ausente mantém a imagem atual.
    [ -f "$wallpaper_file" ] || exit 0
    wallpaper=$(cat "$wallpaper_file")
    [ -n "$wallpaper" ] || {
        printf 'Wallpaper vazio: %s\n' "$wallpaper_file" >&2
        exit 1
    }

    # Caminhos relativos são relativos à pasta do tema.
    case "$wallpaper" in
        /*) ;;
        *) wallpaper="$theme_dir/$wallpaper" ;;
    esac
fi

[ -f "$wallpaper" ] || {
    printf 'Wallpaper não encontrado: %s\n' "$wallpaper" >&2
    exit 1
}

awww img "$wallpaper" \
    --transition-type grow \
    --transition-pos center \
    --transition-duration 0.8 \
    --transition-fps 60
