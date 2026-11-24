#!/bin/sh

set -eu

themes_root="$HOME/.config/themes"

fail() {
    printf 'hypr-wallpaper: %s\n' "$*" >&2
    exit 1
}

list_wallpapers() {
    theme_dir=$1
    wallpaper_file="$theme_dir/wallpaper"
    found=0

    if [ -d "$theme_dir/wallpapers" ]; then
        image_dir="$theme_dir/wallpapers"
        source_mode=theme
    elif [ -f "$wallpaper_file" ]; then
        configured=$(cat "$wallpaper_file")
        case "$configured" in
            /*) image_dir=${configured%/*} ;;
            */*) image_dir="$theme_dir/${configured%/*}" ;;
            *) image_dir=$theme_dir ;;
        esac
        source_mode=external
    else
        return 0
    fi

    for image in "$image_dir"/*; do
        [ -f "$image" ] || continue

        extension=${image##*.}
        extension=$(printf '%s' "$extension" | tr '[:upper:]' '[:lower:]')
        case "$extension" in
            png|jpg|jpeg|webp|gif|avif|bmp|tif|tiff) ;;
            *) continue ;;
        esac

        # Hyprland also installs lockscreen samples next to its wallpapers.
        if [ "$source_mode" = external ]; then
            case "${image##*/}" in
                lockdead*) continue ;;
            esac
        fi

        printf '%s\0icon\037thumbnail://%s\n' "${image##*/}" "$image"
        found=1
    done

    # Keep the configured image selectable if it is the only available one.
    if [ "$found" -eq 0 ] && [ -f "$theme_dir/wallpaper" ]; then
        configured=$(cat "$theme_dir/wallpaper")
        case "$configured" in
            /*) image=$configured ;;
            *) image="$theme_dir/$configured" ;;
        esac
        [ -f "$image" ] &&
            printf '%s\0icon\037thumbnail://%s\n' "${image##*/}" "$image"
    fi
}

resolve_wallpaper() {
    wallpaper_name=$1

    case "$wallpaper_name" in
        ''|*/*|.|..)
            fail "Nome de wallpaper inválido: $wallpaper_name"
            ;;
    esac

    candidate="$theme_dir/wallpapers/$wallpaper_name"
    if [ -f "$candidate" ]; then
        wallpaper_reference="wallpapers/$wallpaper_name"
        wallpaper_path=$candidate
        return
    fi

    wallpaper_file="$theme_dir/wallpaper"
    [ -f "$wallpaper_file" ] ||
        fail "Wallpaper não encontrado: $wallpaper_name"

    wallpaper_reference=$(cat "$wallpaper_file")
    case "$wallpaper_reference" in
        /*) wallpaper_dir=${wallpaper_reference%/*} ;;
        */*) wallpaper_dir="$theme_dir/${wallpaper_reference%/*}" ;;
        *) wallpaper_dir=$theme_dir ;;
    esac
    wallpaper_path="$wallpaper_dir/$wallpaper_name"

    [ -f "$wallpaper_path" ] ||
        fail "Wallpaper não encontrado: $wallpaper_name"

    case "$wallpaper_reference" in
        /*) wallpaper_reference=$wallpaper_path ;;
        *) wallpaper_reference="$wallpaper_dir/$wallpaper_name" ;;
    esac
}

main() {
    command -v rofi >/dev/null 2>&1 || fail "Rofi não encontrado."
    command -v awww >/dev/null 2>&1 || fail "awww não encontrado."
    awww query >/dev/null 2>&1 || fail "awww-daemon não está rodando."

    theme_dir=$(readlink -f "$themes_root/current") ||
        fail "Não foi possível resolver o tema ativo."
    case "$theme_dir" in
        "$themes_root"/*) ;;
        *) fail "O link current não aponta para um tema dentro de $themes_root." ;;
    esac
    selected_theme=${theme_dir##*/}

    wallpaper_entries=$(mktemp "${XDG_RUNTIME_DIR:-/tmp}/hypr-wallpaper.XXXXXX")
    trap 'rm -f "$wallpaper_entries"' EXIT HUP INT TERM
    list_wallpapers "$theme_dir" > "$wallpaper_entries"
    [ -s "$wallpaper_entries" ] ||
        fail "Nenhum wallpaper disponível para o tema $selected_theme."

    selected_wallpaper=$(rofi -dmenu -i -no-custom -show-icons \
        -p "Wallpaper · $selected_theme" \
        -theme-str 'window { width: 55%; } element-icon { size: 9em; } listview { lines: 4; }' \
        < "$wallpaper_entries") || exit 0
    [ -n "$selected_wallpaper" ] || exit 0

    resolve_wallpaper "$selected_wallpaper"

    # Lembra a seleção para que o theme switcher restaure este wallpaper.
    temporary_file="$theme_dir/.wallpaper.$$"
    printf '%s\n' "$wallpaper_reference" > "$temporary_file"
    mv -f "$temporary_file" "$theme_dir/wallpaper"

    # Aplica o wallpaper do tema atual.
    "$themes_root/apply-wallpaper.sh" --theme "$selected_theme"
}

main "$@"
