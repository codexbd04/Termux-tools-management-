#!/data/data/com.termux/files/usr/bin/bash

# ==========================================================
#   CODEX BD v3.10 - Futuristic Termux Tool & Package Manager
#   Developer: Khokon Talukdar | Brand: codex-bd
# ==========================================================

APP_NAME="CODEX BD"
BRAND_TAG="codex-bd"
DEV_NAME="Khokon Talukdar"
VERSION="3.10.0"

BASE_DIR="$HOME/.codexbd"
TOOLS_DIR="$BASE_DIR/tools"
SCRIPTS_DIR="$BASE_DIR/scripts"
REGISTRY_FILE="$BASE_DIR/registry.db"

mkdir -p "$TOOLS_DIR" "$SCRIPTS_DIR"
touch "$REGISTRY_FILE"

# Colors & Futuristic Palette
RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"

RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
MAGENTA="\033[1;35m"
CYAN="\033[1;36m"
WHITE="\033[1;37m"

B_RED="\033[1;91m"
B_GREEN="\033[1;92m"
B_YELLOW="\033[1;93m"
B_BLUE="\033[1;94m"
B_MAGENTA="\033[1;95m"
B_CYAN="\033[1;96m"

NEON_CYAN="\033[38;5;51m"
NEON_PINK="\033[38;5;205m"
NEON_PURPLE="\033[38;5;135m"
NEON_LIME="\033[38;5;118m"
NEON_GOLD="\033[38;5;220m"
NEON_ICE="\033[38;5;123m"
HUD_CYAN="\033[48;5;23m\033[38;5;51m\033[1m"
HUD_PINK="\033[48;5;53m\033[38;5;213m\033[1m"
HUD_PURPLE="\033[48;5;54m\033[38;5;225m\033[1m"
HUD_DARK="\033[48;5;235m\033[38;5;123m\033[1m"

divider() {
    echo -e "${NEON_CYAN}════════════════════════════════════════════════════════════${RESET}"
}

sub_divider() {
    echo -e "${DIM}${NEON_PURPLE}────────────────────────────────────────────────────────────${RESET}"
}

pause_msg() {
    echo ""
    sub_divider
    read -rp "$(echo -e "  ${NEON_GOLD}⏎ Press [Enter] to continue...${RESET}")"
}

count_git_fast() {
    local c=0
    for base in "$TOOLS_DIR" "$HOME"; do
        for d in "$base"/*; do
            [ -d "$d/.git" ] && ((c++))
        done
    done
    echo "$c"
}

count_scripts_fast() {
    local c=0
    for dir in "$SCRIPTS_DIR" "$HOME"; do
        for f in "$dir"/*.sh "$dir"/*.py "$dir"/*.js "$dir"/*.pl; do
            [ -f "$f" ] && ((c++))
        done
    done
    echo "$c"
}

guideline_box() {
    local cols inner i
    cols=$(tput cols 2>/dev/null || echo 44)
    inner=$((cols - 6))
    [ "$inner" -lt 26 ] && inner=26
    [ "$inner" -gt 52 ] && inner=52

    local border_line=""
    for (( i=0; i<inner+2; i++ )); do
        border_line="${border_line}-"
    done

    printf "  ${B_GREEN}+%s+${RESET}\n" "$border_line"
    printf "  ${B_GREEN}|${RESET} ${B_RED}${BOLD}>> CODEX-BD SERIAL GUIDELINES${RESET}\n"
    printf "  ${B_GREEN}+%s+${RESET}\n" "$border_line"

    local -a g_serials=("[01]" "[02]" "[03]" "[04]")
    local -a g_colors=("${B_GREEN}" "${B_RED}" "${B_GREEN}" "${B_RED}")
    local -a g_items=(
        "Serial [1-5]: View & remove items"
        "Installer Hub [6]: Add tools/pkgs"
        "All Delete [7]: Bulk cleanup mode"
        "Holo-Shell [8]: Fast live terminal"
    )

    local max_txt=$((inner - 5))
    [ "$max_txt" -lt 16 ] && max_txt=16

    for idx in "${!g_items[@]}"; do
        local s_tag="${g_serials[$idx]}"
        local s_col="${g_colors[$idx]}"
        local g_txt="${g_items[$idx]:0:$max_txt}"
        printf "\r  ${B_GREEN}|${RESET} ${s_col}${BOLD}%s${RESET} ${DIM}%s${RESET}" "$s_tag" "$g_txt"
        sleep 0.03 2>/dev/null || true
        printf "\r  ${B_GREEN}|${RESET} ${s_col}${BOLD}%s %s${RESET}\n" "$s_tag" "$g_txt"
    done

    printf "  ${B_GREEN}+%s+${RESET}\n\n" "$border_line"
}

banner() {
    clear
    echo -e "${NEON_CYAN}${BOLD}"
    cat << "EOF"
   ██████╗ ██████╗ ██████╗ ███████╗██╗  ██╗    ██████╗ ██████╗ 
  ██╔════╝██╔═══██╗██╔══██╗██╔════╝╚██╗██╔╝    ██╔══██╗██╔══██╗
  ██║     ██║   ██║██║  ██║█████╗   ╚███╔╝     ██████╔╝██║  ██║
  ██║     ██║   ██║██║  ██║██╔══╝   ██╔██╗     ██╔══██╗██║  ██║
  ╚██████╗╚██████╔╝██████╔╝███████╗██╔╝ ██╗    ██████╔╝██████╔╝
   ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝    ╚═════╝ ╚═════╝ 
EOF
    echo -e "${RESET}"
    guideline_box
    echo -e "  ${NEON_PINK}◈${RESET} ${WHITE}${BOLD}${APP_NAME}${RESET} ${NEON_CYAN}v${VERSION}${RESET} ${DIM}(${BRAND_TAG}) │ Dev: ${NEON_ICE}${DEV_NAME}${RESET}"
    divider

    local git_cnt=0 script_cnt=0 pkg_cnt=0 dep_cnt=0
    git_cnt=$(count_git_fast)
    script_cnt=$(count_scripts_fast)
    if command -v apt-mark >/dev/null 2>&1; then
        pkg_cnt=$(apt-mark showmanual 2>/dev/null | wc -l | tr -d ' ')
        dep_cnt=$(apt-mark showauto 2>/dev/null | wc -l | tr -d ' ')
    fi

    echo -e "  ${NEON_LIME}● Git:${RESET} ${WHITE}${git_cnt:-0}${RESET}  ${NEON_PINK}● Scripts:${RESET} ${WHITE}${script_cnt:-0}${RESET}  ${NEON_GOLD}● Pkgs:${RESET} ${WHITE}${pkg_cnt:-0}${RESET}  ${NEON_CYAN}● Deps:${RESET} ${WHITE}${dep_cnt:-0}${RESET}"
    divider
    echo ""
}

# ==========================================================
# [1] GITHUB REPOSITORY TOOLS (LIST + DELETE BY SERIAL)
# ==========================================================
menu_github_tools() {
    while true; do
        banner
        echo -e "  ${NEON_LIME}${BOLD}◈ [1] GITHUB REPOSITORY TOOLS${RESET}"
        sub_divider

        local -a names=()
        local -a paths=()
        local idx=1

        for base in "$TOOLS_DIR" "$HOME"; do
            for dir in "$base"/*; do
                if [ -d "$dir/.git" ]; then
                    local tname repo
                    tname=$(basename "$dir")
                    repo=$(git -C "$dir" config --get remote.origin.url 2>/dev/null || echo "Git Repo")
                    names+=("$tname")
                    paths+=("$dir")
                    echo -e "  ${NEON_LIME}[$idx]${RESET} ${WHITE}${BOLD}$tname${RESET} ${DIM}($repo)${RESET}"
                    ((idx++))
                fi
            done
        done

        if [ "${#names[@]}" -eq 0 ]; then
            echo -e "  ${NEON_GOLD}[!] No GitHub tools installed yet.${RESET}"
            pause_msg
            return
        fi

        echo ""
        sub_divider
        echo -e "  ${DIM}Type serial number(s) to DELETE (e.g., 1 or 1 2), or [0] to go back:${RESET}"
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_PINK}DEL-GIT${NEON_PURPLE}] ❯❯ ${RESET}")" input_val
        [ -z "$input_val" ] || [ "$input_val" = "0" ] && return

        local clean="${input_val//,/ }"
        local -a del_n=()
        local -a del_p=()
        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#names[@]}" ]; then
                del_n+=("${names[$((num - 1))]}")
                del_p+=("${paths[$((num - 1))]}")
            fi
        done

        if [ "${#del_n[@]}" -gt 0 ]; then
            echo -e "\n  ${NEON_GOLD}Target GitHub Tools: ${WHITE}${del_n[*]}${RESET}"
            read -rp "$(echo -e "  ${B_RED}Delete selected? [y/N]: ${RESET}")" conf
            if [[ "$conf" =~ ^[Yy]$ ]]; then
                for i in "${!del_p[@]}"; do
                    rm -rf "${del_p[$i]}"
                    grep -v "^${del_n[$i]}|" "$REGISTRY_FILE" > "${REGISTRY_FILE}.tmp" 2>/dev/null && mv "${REGISTRY_FILE}.tmp" "$REGISTRY_FILE"
                    echo -e "  ${NEON_LIME}[✔] Deleted: ${WHITE}${del_n[$i]}${RESET}"
                done
                pause_msg
            fi
        else
            echo -e "  ${B_RED}[!] Invalid serial number.${RESET}"
            sleep 1
        fi
    done
}

# ==========================================================
# [2] CUSTOM TERMUX SCRIPTS (LIST + DELETE BY SERIAL)
# ==========================================================
menu_custom_scripts() {
    while true; do
        banner
        echo -e "  ${NEON_PINK}${BOLD}◈ [2] CUSTOM TERMUX SCRIPTS${RESET}"
        sub_divider

        local -a s_names=()
        local -a s_paths=()
        local idx=1

        for dir in "$SCRIPTS_DIR" "$HOME"; do
            for f in "$dir"/*.sh "$dir"/*.py "$dir"/*.js "$dir"/*.pl; do
                if [ -f "$f" ]; then
                    s_names+=("$(basename "$f")")
                    s_paths+=("$f")
                    echo -e "  ${NEON_PINK}[$idx]${RESET} ${WHITE}${BOLD}$(basename "$f")${RESET} ${DIM}($dir)${RESET}"
                    ((idx++))
                fi
            done
        done

        for b in "$SCRIPTS_DIR"/*; do
            if [ -f "$b" ] && [ -x "$b" ]; then
                local bname
                bname=$(basename "$b")
                if [[ ! " ${s_names[*]} " =~ " ${bname} " ]]; then
                    s_names+=("$bname")
                    s_paths+=("$b")
                    echo -e "  ${NEON_CYAN}[$idx]${RESET} ${NEON_LIME}${BOLD}$bname${RESET} ${DIM}($SCRIPTS_DIR)${RESET}"
                    ((idx++))
                fi
            fi
        done

        if [ "${#s_names[@]}" -eq 0 ]; then
            echo -e "  ${NEON_GOLD}[!] No custom scripts found.${RESET}"
            pause_msg
            return
        fi

        echo ""
        sub_divider
        echo -e "  ${DIM}Type serial number(s) to DELETE (e.g., 1 or 1 3), or [0] to go back:${RESET}"
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_PINK}DEL-SCR${NEON_PURPLE}] ❯❯ ${RESET}")" input_val
        [ -z "$input_val" ] || [ "$input_val" = "0" ] && return

        local clean="${input_val//,/ }"
        local -a del_n=()
        local -a del_p=()
        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#s_names[@]}" ]; then
                del_n+=("${s_names[$((num - 1))]}")
                del_p+=("${s_paths[$((num - 1))]}")
            fi
        done

        if [ "${#del_n[@]}" -gt 0 ]; then
            echo -e "\n  ${NEON_GOLD}Target Scripts: ${WHITE}${del_n[*]}${RESET}"
            read -rp "$(echo -e "  ${B_RED}Delete selected? [y/N]: ${RESET}")" conf
            if [[ "$conf" =~ ^[Yy]$ ]]; then
                for i in "${!del_p[@]}"; do
                    local base_cmd
                    base_cmd=$(basename "${del_p[$i]}")
                    base_cmd="${base_cmd%.*}"
                    rm -f "${del_p[$i]}" "$PREFIX/bin/$base_cmd"
                    echo -e "  ${NEON_LIME}[✔] Deleted Script: ${WHITE}${del_n[$i]}${RESET}"
                done
                pause_msg
            fi
        else
            echo -e "  ${B_RED}[!] Invalid serial number.${RESET}"
            sleep 1
        fi
    done
}

# ==========================================================
# [3] TERMUX PACKAGES (LIST + UNINSTALL BY SERIAL)
# ==========================================================
menu_termux_packages() {
    while true; do
        banner
        echo -e "  ${NEON_GOLD}${BOLD}◈ [3] INSTALLED TERMUX PACKAGES (pkg)${RESET}"
        sub_divider

        if ! command -v apt-mark >/dev/null 2>&1; then
            echo -e "  ${B_RED}[✘] apt-mark not available.${RESET}"
            pause_msg
            return
        fi

        local raw_pkgs
        raw_pkgs=$(apt-mark showmanual 2>/dev/null | sort)
        if [ -z "$raw_pkgs" ]; then
            echo -e "  ${NEON_GOLD}[!] No manually installed Termux packages found.${RESET}"
            pause_msg
            return
        fi

        local -a pkg_arr=()
        local idx=1
        while IFS= read -r p; do
            [ -z "$p" ] && continue
            pkg_arr+=("$p")
            printf "  ${NEON_GOLD}%-4s${RESET} ${WHITE}%s${RESET}\n" "[$idx]" "$p"
            ((idx++))
        done <<< "$raw_pkgs"

        echo ""
        sub_divider
        echo -e "  ${DIM}Type serial number(s) to UNINSTALL (e.g., 2 or 2 4), or [0] to go back:${RESET}"
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_GOLD}DEL-PKG${NEON_PURPLE}] ❯❯ ${RESET}")" input_val
        [ -z "$input_val" ] || [ "$input_val" = "0" ] && return

        local clean="${input_val//,/ }"
        local -a rem_list=()
        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#pkg_arr[@]}" ]; then
                rem_list+=("${pkg_arr[$((num - 1))]}")
            fi
        done

        if [ "${#rem_list[@]}" -gt 0 ]; then
            echo -e "\n  ${NEON_GOLD}Selected Packages: ${WHITE}${rem_list[*]}${RESET}"
            read -rp "$(echo -e "  ${B_RED}Uninstall selected packages? [y/N]: ${RESET}")" conf
            if [[ "$conf" =~ ^[Yy]$ ]]; then
                pkg uninstall -y "${rem_list[@]}"
                echo -e "\n  ${NEON_LIME}[✔] Uninstalled: ${WHITE}${rem_list[*]}${RESET}"
                pause_msg
            fi
        else
            echo -e "  ${B_RED}[!] Invalid serial number.${RESET}"
            sleep 1
        fi
    done
}

# ==========================================================
# [4] SYSTEM DEPENDENCIES (LIST + REMOVE BY SERIAL)
# ==========================================================
menu_dependencies() {
    while true; do
        banner
        echo -e "  ${NEON_CYAN}${BOLD}◈ [4] SYSTEM DEPENDENCIES (Auto-Installed)${RESET}"
        sub_divider

        if ! command -v apt-mark >/dev/null 2>&1; then
            echo -e "  ${B_RED}[✘] apt-mark not available.${RESET}"
            pause_msg
            return
        fi

        local raw_deps
        raw_deps=$(apt-mark showauto 2>/dev/null | sort)
        if [ -z "$raw_deps" ]; then
            echo -e "  ${NEON_GOLD}[!] No auto-installed dependencies found.${RESET}"
            pause_msg
            return
        fi

        local -a dep_arr=()
        local idx=1
        while IFS= read -r d; do
            [ -z "$d" ] && continue
            dep_arr+=("$d")
            printf "  ${NEON_CYAN}%-4s${RESET} ${WHITE}%s${RESET}\n" "[$idx]" "$d"
            ((idx++))
        done <<< "$raw_deps"

        echo ""
        sub_divider
        echo -e "  ${DIM}Type serial number(s) to REMOVE (e.g., 1 or 1 5), or [0] to go back:${RESET}"
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_CYAN}DEL-DEP${NEON_PURPLE}] ❯❯ ${RESET}")" input_val
        [ -z "$input_val" ] || [ "$input_val" = "0" ] && return

        local clean="${input_val//,/ }"
        local -a rem_deps=()
        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#dep_arr[@]}" ]; then
                rem_deps+=("${dep_arr[$((num - 1))]}")
            fi
        done

        if [ "${#rem_deps[@]}" -gt 0 ]; then
            echo -e "\n  ${NEON_GOLD}Selected Dependencies: ${WHITE}${rem_deps[*]}${RESET}"
            read -rp "$(echo -e "  ${B_RED}Remove selected dependencies? [y/N]: ${RESET}")" conf
            if [[ "$conf" =~ ^[Yy]$ ]]; then
                apt purge -y "${rem_deps[@]}"
                echo -e "\n  ${NEON_LIME}[✔] Removed dependencies: ${WHITE}${rem_deps[*]}${RESET}"
                pause_msg
            fi
        else
            echo -e "  ${B_RED}[!] Invalid serial number.${RESET}"
            sleep 1
        fi
    done
}

# ==========================================================
# [5] INSTALLED LIBRARIES (LIST + UNINSTALL BY SERIAL)
# ==========================================================
menu_libraries() {
    while true; do
        banner
        echo -e "  ${NEON_ICE}${BOLD}◈ [5] INSTALLED LIBRARIES (pip & npm)${RESET}"
        sub_divider

        local -a lib_types=()
        local -a lib_names=()
        local idx=1

        if command -v pip >/dev/null 2>&1 || command -v pip3 >/dev/null 2>&1; then
            local pip_cmd
            command -v pip3 >/dev/null 2>&1 && pip_cmd="pip3" || pip_cmd="pip"
            while IFS= read -r line_item; do
                local pkg_n
                pkg_n=$(echo "$line_item" | cut -d'=' -f1)
                [ -z "$pkg_n" ] && continue
                lib_types+=("pip")
                lib_names+=("$pkg_n")
                printf "  ${NEON_LIME}%-4s${RESET} ${WHITE}%-24s${RESET} ${DIM}[Python pip]${RESET}\n" "[$idx]" "$line_item"
                ((idx++))
            done < <($pip_cmd list --format=freeze 2>/dev/null)
        fi

        if command -v npm >/dev/null 2>&1; then
            while IFS= read -r n_item; do
                [ -z "$n_item" ] && continue
                local clean_n
                clean_n=$(echo "$n_item" | sed 's/@[^@]*$//')
                lib_types+=("npm")
                lib_names+=("$clean_n")
                printf "  ${NEON_GOLD}%-4s${RESET} ${WHITE}%-24s${RESET} ${DIM}[Node npm -g]${RESET}\n" "[$idx]" "$clean_n"
                ((idx++))
            done < <(npm list -g --depth=0 2>/dev/null | grep -E "├──|└──" | sed 's/[├└]── //')
        fi

        if [ "${#lib_names[@]}" -eq 0 ]; then
            echo -e "  ${NEON_GOLD}[!] No pip or npm libraries found.${RESET}"
            pause_msg
            return
        fi

        echo ""
        sub_divider
        echo -e "  ${DIM}Type serial number(s) to UNINSTALL (e.g., 1 or 1 2), or [0] to go back:${RESET}"
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_ICE}DEL-LIB${NEON_PURPLE}] ❯❯ ${RESET}")" input_val
        [ -z "$input_val" ] || [ "$input_val" = "0" ] && return

        local clean="${input_val//,/ }"
        local -a pip_del=()
        local -a npm_del=()
        local -a labels_del=()

        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#lib_names[@]}" ]; then
                local sel_i=$((num - 1))
                labels_del+=("${lib_names[$sel_i]}")
                if [ "${lib_types[$sel_i]}" = "pip" ]; then
                    pip_del+=("${lib_names[$sel_i]}")
                else
                    npm_del+=("${lib_names[$sel_i]}")
                fi
            fi
        done

        if [ "${#labels_del[@]}" -gt 0 ]; then
            echo -e "\n  ${NEON_GOLD}Selected Libraries: ${WHITE}${labels_del[*]}${RESET}"
            read -rp "$(echo -e "  ${B_RED}Uninstall selected libraries? [y/N]: ${RESET}")" conf
            if [[ "$conf" =~ ^[Yy]$ ]]; then
                if [ "${#pip_del[@]}" -gt 0 ]; then
                    local p_cmd
                    command -v pip3 >/dev/null 2>&1 && p_cmd="pip3" || p_cmd="pip"
                    $p_cmd uninstall -y "${pip_del[@]}"
                fi
                if [ "${#npm_del[@]}" -gt 0 ]; then
                    npm uninstall -g "${npm_del[@]}"
                fi
                echo -e "\n  ${NEON_LIME}[✔] Uninstalled: ${WHITE}${labels_del[*]}${RESET}"
                pause_msg
            fi
        else
            echo -e "  ${B_RED}[!] Invalid serial number.${RESET}"
            sleep 1
        fi
    done
}

# ==========================================================
# HELPER: INSTALL ALL OR CUSTOM BY SERIAL
# ==========================================================
install_all_or_custom() {
    local mode_type="$1"
    shift
    local -a items=("$@")

    echo ""
    local idx=1
    for it in "${items[@]}"; do
        echo -e "  ${NEON_CYAN}[$idx]${RESET} ${WHITE}$it${RESET}"
        ((idx++))
    done
    echo ""
    echo -e "  ${DIM}Type 'all' to install ALL, or serial number(s) (e.g., 1 3):${RESET}"
    read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_LIME}INSTALL${NEON_PURPLE}] ❯❯ ${RESET}")" sel_raw
    [ -z "$sel_raw" ] && return

    local -a chosen=()
    if [[ "${sel_raw,,}" = "all" ]]; then
        chosen=("${items[@]}")
    else
        local clean="${sel_raw//,/ }"
        for num in $clean; do
            if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#items[@]}" ]; then
                chosen+=("${items[$((num - 1))]}")
            fi
        done
    fi

    if [ "${#chosen[@]}" -eq 0 ]; then
        echo -e "  ${B_RED}[!] Nothing selected.${RESET}"
        pause_msg
        return
    fi

    echo -e "\n  ${NEON_CYAN}[*] Installing (${mode_type}): ${WHITE}${chosen[*]}${RESET}"
    case "$mode_type" in
        pkg|dep)
            pkg install -y "${chosen[@]}"
            ;;
        pip)
            if ! command -v pip >/dev/null 2>&1 && ! command -v pip3 >/dev/null 2>&1; then
                pkg install -y python
            fi
            local p_cmd
            command -v pip3 >/dev/null 2>&1 && p_cmd="pip3" || p_cmd="pip"
            $p_cmd install "${chosen[@]}"
            ;;
        git)
            if ! command -v git >/dev/null 2>&1; then
                pkg install -y git
            fi
            for repo_entry in "${chosen[@]}"; do
                local t_name="${repo_entry%%|*}"
                local t_url="${repo_entry##*|}"
                if [ ! -d "$TOOLS_DIR/$t_name" ]; then
                    echo -e "  ${NEON_CYAN}→ Cloning $t_name...${RESET}"
                    git clone --depth 1 "$t_url" "$TOOLS_DIR/$t_name"
                    chmod -R +x "$TOOLS_DIR/$t_name"/*.sh 2>/dev/null
                    echo "$t_name|$t_url|$(date +%Y-%m-%d)" >> "$REGISTRY_FILE"
                else
                    echo -e "  ${NEON_GOLD}[!] $t_name already exists.${RESET}"
                fi
            done
            ;;
    esac
    echo -e "\n  ${NEON_LIME}[✔] Installation completed!${RESET}"
    pause_msg
}

# ==========================================================
# [6] INSTALLER HUB (TOOLS, PACKAGES, LIBRARIES, DEPS)
# ==========================================================
menu_installer_hub() {
    while true; do
        banner
        echo -e "  ${NEON_LIME}${BOLD}◈ [6] CODEX BD INSTALLER HUB${RESET}"
        sub_divider
        echo -e "  ${NEON_LIME}[1]${RESET} ${WHITE}Termux Tools (GitHub Repos)${RESET}      ${DIM}(All or Custom Serial)${RESET}"
        echo -e "  ${NEON_GOLD}[2]${RESET} ${WHITE}Termux Packages (pkg)${RESET}            ${DIM}(All or Custom Serial)${RESET}"
        echo -e "  ${NEON_ICE}[3]${RESET} ${WHITE}Libraries (Python pip)${RESET}             ${DIM}(All or Custom Serial)${RESET}"
        echo -e "  ${NEON_CYAN}[4]${RESET} ${WHITE}Dependencies (Core Build/Net)${RESET}    ${DIM}(All or Custom Serial)${RESET}"
        echo -e "  ${B_RED}[0]${RESET} ${WHITE}Back to Main Menu${RESET}"
        echo ""
        sub_divider
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${NEON_LIME}HUB${NEON_PURPLE}] ❯❯ ${RESET}")" ichoice
        echo ""

        case "$ichoice" in
            1)
                banner
                echo -e "  ${NEON_LIME}${BOLD}► TERMUX TOOLS (GITHUB REPOSITORIES)${RESET}"
                local -a git_presets=(
                    "termux-api|https://github.com/termux/termux-api.git"
                    "termux-packages|https://github.com/termux/termux-packages.git"
                )
                install_all_or_custom "git" "${git_presets[@]}"
                ;;
            2)
                banner
                echo -e "  ${NEON_GOLD}${BOLD}► TERMUX PACKAGES (pkg)${RESET}"
                local -a pkg_presets=("git" "python" "nodejs" "curl" "wget" "nmap" "openssh" "tmux" "jq")
                install_all_or_custom "pkg" "${pkg_presets[@]}"
                ;;
            3)
                banner
                echo -e "  ${NEON_ICE}${BOLD}► LIBRARIES (PYTHON PIP)${RESET}"
                local -a lib_presets=("requests" "rich" "flask" "httpx" "beautifulsoup4" "colorama")
                install_all_or_custom "pip" "${lib_presets[@]}"
                ;;
            4)
                banner
                echo -e "  ${NEON_CYAN}${BOLD}► DEPENDENCIES (SYSTEM DEPS)${RESET}"
                local -a dep_presets=("clang" "make" "cmake" "openssl" "libffi" "zlib" "libxml2" "libxslt")
                install_all_or_custom "dep" "${dep_presets[@]}"
                ;;
            0) return ;;
            *) echo -e "  ${B_RED}[!] Invalid option.${RESET}"; sleep 1 ;;
        esac
    done
}

# ==========================================================
# [7] ALL DELETE MANAGER
# ==========================================================
menu_all_delete() {
    while true; do
        banner
        echo -e "  ${B_RED}${BOLD}◈ [7] ALL DELETE MANAGER${RESET}"
        sub_divider
        echo -e "  ${NEON_LIME}[1]${RESET} ${WHITE}Delete All GitHub Tools${RESET}"
        echo -e "  ${NEON_PINK}[2]${RESET} ${WHITE}Delete All Custom Scripts${RESET}"
        echo -e "  ${NEON_GOLD}[3]${RESET} ${WHITE}Uninstall All Manual Termux Packages${RESET}"
        echo -e "  ${NEON_CYAN}[4]${RESET} ${WHITE}Clean Unused Auto Dependencies (autoremove)${RESET}"
        echo -e "  ${B_RED}[5]${RESET} ${WHITE}WIPE ALL (Git Tools + Custom Scripts + CODEX Data)${RESET}"
        echo -e "  ${NEON_ICE}[0]${RESET} ${WHITE}Back to Main Menu${RESET}"
        echo ""
        sub_divider
        read -rp "$(echo -e "  ${NEON_PURPLE}╭─[${B_RED}WIPE${NEON_PURPLE}] ❯❯ ${RESET}")" dchoice
        echo ""

        case "$dchoice" in
            1)
                read -rp "$(echo -e "  ${B_RED}Delete ALL GitHub tools in CODEX BD & Home? [y/N]: ${RESET}")" c1
                if [[ "$c1" =~ ^[Yy]$ ]]; then
                    rm -rf "$TOOLS_DIR"/*
                    for d in "$HOME"/*; do [ -d "$d/.git" ] && rm -rf "$d"; done
                    : > "$REGISTRY_FILE"
                    echo -e "  ${NEON_LIME}[✔] All GitHub repository tools deleted!${RESET}"
                    pause_msg
                fi
                ;;
            2)
                read -rp "$(echo -e "  ${B_RED}Delete ALL Custom Scripts? [y/N]: ${RESET}")" c2
                if [[ "$c2" =~ ^[Yy]$ ]]; then
                    rm -rf "$SCRIPTS_DIR"/*
                    echo -e "  ${NEON_LIME}[✔] All custom scripts deleted!${RESET}"
                    pause_msg
                fi
                ;;
            3)
                if command -v apt-mark >/dev/null 2>&1; then
                    local all_manual
                    all_manual=$(apt-mark showmanual 2>/dev/null | tr '\n' ' ')
                    if [ -n "$all_manual" ]; then
                        echo -e "  ${NEON_GOLD}Packages to uninstall:${RESET} $all_manual"
                        read -rp "$(echo -e "  ${B_RED}Uninstall all manual packages? [y/N]: ${RESET}")" c3
                        if [[ "$c3" =~ ^[Yy]$ ]]; then
                            pkg uninstall -y $all_manual
                            echo -e "  ${NEON_LIME}[✔] All manual packages uninstalled!${RESET}"
                            pause_msg
                        fi
                    fi
                fi
                ;;
            4)
                read -rp "$(echo -e "  ${NEON_GOLD}Run apt autoremove -y to clean unused dependencies? [y/N]: ${RESET}")" c4
                if [[ "$c4" =~ ^[Yy]$ ]]; then
                    apt autoremove -y
                    echo -e "  ${NEON_LIME}[✔] Unused dependencies cleaned!${RESET}"
                    pause_msg
                fi
                ;;
            5)
                read -rp "$(echo -e "  ${B_RED}${BOLD}WARNING: Delete ALL Git tools, custom scripts, and ~/.codexbd data? [y/N]: ${RESET}")" c5
                if [[ "$c5" =~ ^[Yy]$ ]]; then
                    rm -rf "$TOOLS_DIR"/* "$SCRIPTS_DIR"/* "$REGISTRY_FILE"
                    for d in "$HOME"/*; do [ -d "$d/.git" ] && rm -rf "$d"; done
                    echo -e "  ${NEON_LIME}[✔] All tools, scripts, and registry data wiped!${RESET}"
                    pause_msg
                fi
                ;;
            0) return ;;
            *) echo -e "  ${B_RED}[!] Invalid option.${RESET}"; sleep 1 ;;
        esac
    done
}

# ==========================================================
# [8] ULTRA-FUTURISTIC HOLO-SHELL (CODEX-BD SHELL)
# ==========================================================
shell_header() {
    clear
    echo -e "${NEON_CYAN}${BOLD}╔════════════════════════════════════════════════════════════╗${RESET}"
    echo -e "${NEON_CYAN}${BOLD}║${RESET}  ${HUD_PINK} ✦ CODEX-BD HOLO-SHELL v${VERSION} ${RESET} ${HUD_PURPLE} ${BRAND_TAG} ${RESET} ${NEON_ICE}${BOLD}${DEV_NAME}${RESET} ${NEON_CYAN}${BOLD}║${RESET}"
    echo -e "${NEON_CYAN}${BOLD}║${RESET}  ${DIM}CMD: ${NEON_LIME}help${DIM} · ${NEON_GOLD}status${DIM} · ${NEON_CYAN}sysinfo${DIM} · ${NEON_PINK}tools${DIM} · ${NEON_PURPLE}pkgs${DIM} · ${WHITE}menu${DIM} · ${B_RED}exit${RESET} ${NEON_CYAN}${BOLD}║${RESET}"
    echo -e "${NEON_CYAN}${BOLD}╚════════════════════════════════════════════════════════════╝${RESET}"
    echo ""
}

custom_shell() {
    shell_header

    local cmd_count=0
    local last_status="ONLINE"
    local last_color="${NEON_LIME}"

    while true; do
        local cur_dir now_hm
        cur_dir=$(basename "$PWD")
        [ -z "$cur_dir" ] && cur_dir="/"
        now_hm=$(date +%H:%M 2>/dev/null || echo "00:00")
        ((cmd_count++))

        local top_bar
        top_bar=$(echo -e "${NEON_CYAN}┏━[${NEON_PINK}#${cmd_count}${NEON_CYAN}]${RESET}${HUD_CYAN} ⚡ ${BRAND_TAG} ${RESET}${HUD_DARK} 🕒 ${now_hm} ${RESET}${HUD_PURPLE} 📁 ${cur_dir} ${RESET} ${NEON_PURPLE}▸${RESET} ${last_color}${BOLD}${last_status}${RESET}")
        local prompt_str
        prompt_str=$(echo -e "${top_bar}\n${NEON_CYAN}┗━━${NEON_PINK}◈${NEON_LIME}❯❯${RESET} ")

        IFS= read -r -e -p "$prompt_str" shell_cmd
        [ -z "$shell_cmd" ] && { ((cmd_count--)); continue; }

        case "$shell_cmd" in
            exit|quit)
                echo ""
                echo -e "  ${NEON_PINK}◈${RESET} ${WHITE}${BOLD}CODEX-BD Holo-Shell${RESET} ${DIM}session closed.${RESET}"
                sleep 0.5
                return
                ;;
            menu|dashboard)
                return
                ;;
            clear|cls)
                shell_header
                last_status="SYNCED"
                last_color="${NEON_CYAN}"
                ;;
            help)
                echo ""
                echo -e "  ${NEON_CYAN}${BOLD}◈ CODEX-BD HOLO-SHELL COMMANDS${RESET}"
                echo -e "  ${NEON_LIME}  status  ${RESET}${DIM}→ Live count of Git tools, scripts, packages & deps${RESET}"
                echo -e "  ${NEON_GOLD}  sysinfo ${RESET}${DIM}→ Termux architecture, OS, storage & shell info${RESET}"
                echo -e "  ${NEON_PINK}  tools   ${RESET}${DIM}→ Open GitHub Repository Tools manager${RESET}"
                echo -e "  ${NEON_PURPLE}  pkgs    ${RESET}${DIM}→ Open Termux Packages manager${RESET}"
                echo -e "  ${NEON_ICE}  menu    ${RESET}${DIM}→ Return to CODEX BD main dashboard${RESET}"
                echo -e "  ${NEON_CYAN}  clear   ${RESET}${DIM}→ Refresh holo-shell screen${RESET}"
                echo -e "  ${B_RED}  exit    ${RESET}${DIM}→ Exit holo-shell${RESET}"
                echo -e "  ${DIM}  Tip: Any standard command (ls, pwd, git, python, pkg) runs natively.${RESET}"
                echo ""
                last_status="✔ HELP"
                last_color="${NEON_LIME}"
                ;;
            status)
                local g_c s_c p_c d_c
                g_c=$(count_git_fast)
                s_c=$(count_scripts_fast)
                p_c=$(apt-mark showmanual 2>/dev/null | wc -l | tr -d ' ')
                d_c=$(apt-mark showauto 2>/dev/null | wc -l | tr -d ' ')
                echo ""
                echo -e "  ${NEON_LIME}● Git:${RESET} ${WHITE}${BOLD}${g_c:-0}${RESET}  ${NEON_PINK}● Scripts:${RESET} ${WHITE}${BOLD}${s_c:-0}${RESET}  ${NEON_GOLD}● Pkgs:${RESET} ${WHITE}${BOLD}${p_c:-0}${RESET}  ${NEON_CYAN}● Deps:${RESET} ${WHITE}${BOLD}${d_c:-0}${RESET}"
                echo ""
                last_status="✔ LIVE"
                last_color="${NEON_LIME}"
                ;;
            sysinfo)
                local arch_info disk_info
                arch_info=$(uname -m 2>/dev/null || echo "Unknown")
                disk_info=$(df -h "$HOME" 2>/dev/null | awk 'NR==2 {print $3 " / " $2 " (" $5 ")"}')
                echo ""
                echo -e "  ${NEON_CYAN}${BOLD}◈ SYSTEM TELEMETRY${RESET}"
                echo -e "  ${NEON_PURPLE}  • Developer :${RESET} ${NEON_ICE}${DEV_NAME}${RESET}"
                echo -e "  ${NEON_PURPLE}  • Arch      :${RESET} ${WHITE}${arch_info}${RESET}"
                echo -e "  ${NEON_PURPLE}  • Home Disk :${RESET} ${WHITE}${disk_info:-N/A}${RESET}"
                echo -e "  ${NEON_PURPLE}  • Prefix    :${RESET} ${DIM}${PREFIX:-/data/data/com.termux/files/usr}${RESET}"
                echo ""
                last_status="✔ SYSINFO"
                last_color="${NEON_CYAN}"
                ;;
            tools)
                menu_github_tools
                shell_header
                last_status="✔ TOOLS"
                last_color="${NEON_LIME}"
                ;;
            pkgs)
                menu_termux_packages
                shell_header
                last_status="✔ PKGS"
                last_color="${NEON_GOLD}"
                ;;
            *)
                local t_start t_end t_diff
                t_start=$SECONDS
                if eval "$shell_cmd"; then
                    t_end=$SECONDS
                    t_diff=$((t_end - t_start))
                    last_status="✔ ${t_diff}s"
                    last_color="${NEON_LIME}"
                else
                    t_end=$SECONDS
                    t_diff=$((t_end - t_start))
                    last_status="✘ ERR (${t_diff}s)"
                    last_color="${B_RED}"
                fi
                ;;
        esac
    done
}

# ==========================================================
# MAIN MENU
# ==========================================================
main_menu() {
    while true; do
        banner
        echo -e "  ${NEON_LIME}${BOLD}[1]${RESET} ${WHITE}GitHub Repository Tools${RESET}      ${DIM}(View & Delete by Serial)${RESET}"
        echo -e "  ${NEON_PINK}${BOLD}[2]${RESET} ${WHITE}Custom Termux Scripts${RESET}        ${DIM}(View & Delete by Serial)${RESET}"
        echo -e "  ${NEON_GOLD}${BOLD}[3]${RESET} ${WHITE}Termux Packages${RESET}              ${DIM}(View & Uninstall by Serial)${RESET}"
        echo -e "  ${NEON_CYAN}${BOLD}[4]${RESET} ${WHITE}System Dependencies${RESET}          ${DIM}(View & Remove by Serial)${RESET}"
        echo -e "  ${NEON_ICE}${BOLD}[5]${RESET} ${WHITE}Installed Libraries${RESET}          ${DIM}(pip/npm View & Remove)${RESET}"
        sub_divider
        echo -e "  ${NEON_LIME}${BOLD}[6]${RESET} ${NEON_LIME}Installer Hub${RESET}                  ${DIM}(Tools, Pkgs, Libs, Deps)${RESET}"
        echo -e "  ${B_RED}${BOLD}[7]${RESET} ${B_RED}All Delete${RESET}                     ${DIM}(Bulk / Full Cleanup)${RESET}"
        echo -e "  ${NEON_PURPLE}${BOLD}[8]${RESET} ${NEON_PURPLE}Holo-Shell${RESET}                     ${DIM}(Futuristic CODEX-BD Shell)${RESET}"
        echo -e "  ${WHITE}${BOLD}[0]${RESET} ${DIM}Exit CODEX BD${RESET}"
        echo ""
        divider
        read -rp "$(echo -e "  ${NEON_CYAN}┏━${RESET}${HUD_CYAN} ⚡ ${BRAND_TAG} ${RESET}${NEON_PURPLE}─[${NEON_ICE}0-8${NEON_PURPLE}]${NEON_PINK}◈${NEON_LIME}❯❯ ${RESET}")" choice
        echo ""

        case "$choice" in
            1) menu_github_tools ;;
            2) menu_custom_scripts ;;
            3) menu_termux_packages ;;
            4) menu_dependencies ;;
            5) menu_libraries ;;
            6) menu_installer_hub ;;
            7) menu_all_delete ;;
            8) custom_shell ;;
            0) echo -e "  ${NEON_CYAN}${BOLD}CODEX BD (${BRAND_TAG}) closed.${RESET}\n"; exit 0 ;;
            *) echo -e "  ${B_RED}[!] Invalid option. Choose 0-8.${RESET}"; sleep 1 ;;
        esac
    done
}

main_menu
