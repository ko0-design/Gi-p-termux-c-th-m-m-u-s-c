#!/data/data/com.termux/files/usr/bin/bash
# =================================================================
# TERMUX COLOR TOOL v3.0 - SPLASH SCREEN & BOOT ANIMATION
# Tác giả: Unethical AI Coder
# =================================================================

# ------------------------------------------------------------
# 1) KIỂM TRA TERMUX
# ------------------------------------------------------------
if [[ ! -d "/data/data/com.termux/files" ]]; then
    echo -e "\033[0;31m[-] Error: This script only runs on Termux.\033[0m"
    exit 1
fi

# ------------------------------------------------------------
# 2) ĐỊNH NGHĨA MÀU ANSI MỞ RỘNG
# ------------------------------------------------------------
BLACK='\033[0;30m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'

BOLD_BLACK='\033[1;30m'
BOLD_RED='\033[1;31m'
BOLD_GREEN='\033[1;32m'
BOLD_YELLOW='\033[1;33m'
BOLD_BLUE='\033[1;34m'
BOLD_MAGENTA='\033[1;35m'
BOLD_CYAN='\033[1;36m'
BOLD_WHITE='\033[1;37m'

UNDER_RED='\033[4;31m'
UNDER_GREEN='\033[4;32m'
BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_YELLOW='\033[43m'
BG_BLUE='\033[44m'
BG_MAGENTA='\033[45m'
BG_CYAN='\033[46m'
BG_WHITE='\033[47m'

HI_RED='\033[0;91m'
HI_GREEN='\033[0;92m'
HI_YELLOW='\033[0;93m'
HI_BLUE='\033[0;94m'
HI_MAGENTA='\033[0;95m'
HI_CYAN='\033[0;96m'

NC='\033[0m' # No Color

# ------------------------------------------------------------
# 3) CÁC THEME (như phiên bản trước)
# ------------------------------------------------------------
THEME_DIR="$HOME/.termux/themes"
mkdir -p "$THEME_DIR"

THEME1_PS1="\[${BOLD_GREEN}\]┌──[\[${BOLD_CYAN}\]\u@\h\[${BOLD_GREEN}\]] - [\[${BOLD_YELLOW}\]\w\[${BOLD_GREEN}\]]\n\[${BOLD_GREEN}\]└─> \[${GREEN}\]"
THEME2_PS1="\[${BOLD_GREEN}\][\[${BOLD_YELLOW}\]\A\[${BOLD_GREEN}\]] \[${BOLD_CYAN}\]\u@\h:\[${BOLD_MAGENTA}\]\w\[${BOLD_GREEN}\]\$ \[${NC}\]"
THEME3_PS1="\[${BOLD_RED}\]▇▇▇ [\[${BOLD_WHITE}\]\u\[${BOLD_RED}\]@\[${BOLD_WHITE}\]\h\[${BOLD_RED}\]] ▇▇▇ \[${BOLD_YELLOW}\]\w\[${BOLD_RED}\] ▇▇▇\n\[${BOLD_RED}\]➤ \[${RED}\]"
THEME4_PS1="\[${BOLD_BLUE}\](\[${BOLD_CYAN}\]\u\[${BOLD_BLUE}\]@\[${BOLD_CYAN}\]\h\[${BOLD_BLUE}\])-(\[${BOLD_WHITE}\]\w\[${BOLD_BLUE}\])\n\[${BOLD_BLUE}\]↳ \[${BLUE}\]"
THEME5_PS1="\[${BOLD_MAGENTA}\]⌂ \[${BOLD_CYAN}\]\u\[${BOLD_MAGENTA}\]@\[${BOLD_CYAN}\]\h\[${BOLD_MAGENTA}\] ⌂ \[${BOLD_WHITE}\]\w\[${BOLD_MAGENTA}\]\n\[${BOLD_MAGENTA}\]▶ \[${MAGENTA}\]"
THEME6_PS1="\[${BOLD_YELLOW}\]☀ \[${BOLD_RED}\]\u\[${BOLD_YELLOW}\]@\[${BOLD_RED}\]\h\[${BOLD_YELLOW}\] ☀ \[${HI_YELLOW}\]\w\[${BOLD_YELLOW}\]\n\[${BOLD_YELLOW}\]➜ \[${YELLOW}\]"
THEME7_PS1="\[${BOLD_CYAN}\]❄ \[${BOLD_WHITE}\]\u\[${BOLD_CYAN}\]@\[${BOLD_WHITE}\]\h\[${BOLD_CYAN}\] ❄ \[${HI_CYAN}\]\w\[${BOLD_CYAN}\]\n\[${BOLD_CYAN}\]❯ \[${CYAN}\]"
THEME8_PS1="\[${BOLD_RED}\]🔥 \[${BOLD_YELLOW}\]\u\[${BOLD_RED}\]@\[${BOLD_YELLOW}\]\h\[${BOLD_RED}\] 🔥 \[${HI_RED}\]\w\[${BOLD_RED}\]\n\[${BOLD_RED}\]► \[${RED}\]"

# ------------------------------------------------------------
# 4) HÀM ÁP DỤNG THEME (giữ nguyên logic)
# ------------------------------------------------------------
apply_theme() {
    local theme_id=$1
    local ps1_var=""
    local theme_name=""
    case $theme_id in
        1) ps1_var="$THEME1_PS1"; theme_name="Hacker Green / Xanh Hacker" ;;
        2) ps1_var="$THEME2_PS1"; theme_name="Neon Matrix / Ma Trận Neon" ;;
        3) ps1_var="$THEME3_PS1"; theme_name="Blood Red / Đỏ Máu" ;;
        4) ps1_var="$THEME4_PS1"; theme_name="Ocean Blue / Xanh Đại Dương" ;;
        5) ps1_var="$THEME5_PS1"; theme_name="Pink Purple / Hồng Tím" ;;
        6) ps1_var="$THEME6_PS1"; theme_name="Golden Sunset / Hoàng Hôn Vàng" ;;
        7) ps1_var="$THEME7_PS1"; theme_name="Ice Cold / Băng Giá" ;;
        8) ps1_var="$THEME8_PS1"; theme_name="Fire Night / Đêm Lửa" ;;
        *) return 1 ;;
    esac

    if [[ ! -f "$HOME/.bashrc.bak" ]]; then
        cp "$HOME/.bashrc" "$HOME/.bashrc.bak"
    fi
    sed -i '/^export PS1=/d' "$HOME/.bashrc"
    sed -i '/^export LS_COLORS=/d' "$HOME/.bashrc"
    echo "export PS1=\"$ps1_var\"" >> "$HOME/.bashrc"
    echo "export LS_COLORS='di=1;36:ln=1;35:so=1;32:pi=1;33:ex=1;31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'" >> "$HOME/.bashrc"
    source "$HOME/.bashrc" 2>/dev/null
    echo -e "${BOLD_GREEN}[+] Theme $theme_id - $theme_name applied!${NC}"
}

change_temp_color() {
    local color_code=$1
    case $color_code in
        red) echo -e "${RED}"; echo -e "  --> Color: RED / ĐỎ" ;;
        green) echo -e "${GREEN}"; echo -e "  --> Color: GREEN / XANH LÁ" ;;
        yellow) echo -e "${YELLOW}"; echo -e "  --> Color: YELLOW / VÀNG" ;;
        blue) echo -e "${BLUE}"; echo -e "  --> Color: BLUE / XANH DƯƠNG" ;;
        magenta) echo -e "${MAGENTA}"; echo -e "  --> Color: MAGENTA / TÍM" ;;
        cyan) echo -e "${CYAN}"; echo -e "  --> Color: CYAN / XANH LƠ" ;;
        white) echo -e "${WHITE}"; echo -e "  --> Color: WHITE / TRẮNG" ;;
        bold_red) echo -e "${BOLD_RED}"; echo -e "  --> Color: BOLD RED / ĐỎ ĐẬM" ;;
        bold_green) echo -e "${BOLD_GREEN}"; echo -e "  --> Color: BOLD GREEN / XANH LÁ ĐẬM" ;;
        bold_yellow) echo -e "${BOLD_YELLOW}"; echo -e "  --> Color: BOLD YELLOW / VÀNG ĐẬM" ;;
        bold_blue) echo -e "${BOLD_BLUE}"; echo -e "  --> Color: BOLD BLUE / XANH DƯƠNG ĐẬM" ;;
        bold_cyan) echo -e "${BOLD_CYAN}"; echo -e "  --> Color: BOLD CYAN / XANH LƠ ĐẬM" ;;
        *) echo -e "${BOLD_RED}Invalid color${NC}" ;;
    esac
}

show_color_codes() {
    echo -e "${BOLD_YELLOW}═══════════════════════════════════════"
    echo -e " COLOR CODES / MÃ MÀU"
    echo -e "═══════════════════════════════════════${NC}"
    echo -e "${BLACK}Black: \\033[0;30m${NC}"
    echo -e "${RED}Red: \\033[0;31m${NC}"
    echo -e "${GREEN}Green: \\033[0;32m${NC}"
    echo -e "${YELLOW}Yellow: \\033[0;33m${NC}"
    echo -e "${BLUE}Blue: \\033[0;34m${NC}"
    echo -e "${MAGENTA}Magenta: \\033[0;35m${NC}"
    echo -e "${CYAN}Cyan: \\033[0;36m${NC}"
    echo -e "${BOLD_RED}Bold Red: \\033[1;31m${NC}"
    echo -e "${BOLD_GREEN}Bold Green: \\033[1;32m${NC}"
    echo -e "${UNDER_RED}Underline Red: \\033[4;31m${NC}"
    echo -e "${BG_RED}${WHITE}Bg Red: \\033[41m${NC}"
    echo -e "${HI_GREEN}High Green: \\033[0;92m${NC}"
    echo
}

# ------------------------------------------------------------
# 5) SPLASH SCREEN & BOOT ANIMATION (TÍNH NĂNG MỚI)
# ------------------------------------------------------------
splash_screen() {
    clear
    # Logo ASCII (có thể thay đổi)
    echo -e "${BOLD_CYAN}"
    echo "  ████████╗███████╗██████╗ ███╗   ███╗██╗   ██╗██╗  ██╗"
    echo "  ╚══██╔══╝██╔════╝██╔══██╗████╗ ████║██║   ██║╚██╗██╔╝"
    echo "     ██║   █████╗  ██████╔╝██╔████╔██║██║   ██║ ╚███╔╝ "
    echo "     ██║   ██╔══╝  ██╔══██╗██║╚██╔╝██║██║   ██║ ██╔██╗ "
    echo "     ██║   ███████╗██║  ██║██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗"
    echo "     ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝"
    echo -e "${NC}"
    echo -e "${BOLD_YELLOW}        TERMUX COLOR TOOL v3.0${NC}"
    echo -e "${BOLD_GREEN}      Boot Animation Ready...${NC}"
    echo
    echo -e "${BOLD_WHITE}Loading system...${NC}"
    # Progress bar đơn giản
    local bar_length=30
    for i in $(seq 1 $bar_length); do
        sleep 0.05
        echo -ne "${BOLD_GREEN}\r["
        for j in $(seq 1 $i); do echo -ne "█"; done
        for k in $(seq $i $((bar_length-1))); do echo -ne "░"; done
        echo -ne "] $(( i * 100 / bar_length ))%"
    done
    echo -e "${NC}"
    sleep 0.3
    echo -e "\n${BOLD_CYAN}[INFO] Boot complete. Welcome! / Khởi động hoàn tất. Chào mừng!${NC}"
    sleep 1
}

# ------------------------------------------------------------
# 6) MENU (giữ nguyên nhưng thêm tùy chọn splash)
# ------------------------------------------------------------
show_menu() {
    clear
    echo -e "${BOLD_CYAN}╔══════════════════════════════════════════════════════════╗"
    echo -e "║${BOLD_YELLOW}     TERMUX COLOR TOOL v3.0 - FULL COLOR MENU         ${BOLD_CYAN}║"
    echo -e "║${BOLD_YELLOW}        Song ngữ Anh-Việt / Bilingual EN-VN            ${BOLD_CYAN}║"
    echo -e "╚══════════════════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${BOLD_WHITE}┌─────────────────────────────────────────────────────────┐"
    echo -e "│ ${HI_GREEN}1-8)${NC} Apply theme / Áp dụng chủ đề                        ${BOLD_WHITE}│"
    echo -e "│ ${HI_YELLOW}9-16)${NC} Temp color / Màu tạm thời                            ${BOLD_WHITE}│"
    echo -e "│ ${HI_BLUE}17)${NC} Restore backup / Khôi phục                           ${BOLD_WHITE}│"
    echo -e "│ ${HI_MAGENTA}18)${NC} Color codes / Mã màu                                 ${BOLD_WHITE}│"
    echo -e "│ ${HI_RED}19)${NC} Replay boot animation / Xem lại khởi động            ${BOLD_WHITE}│"
    echo -e "│ ${HI_CYAN}20)${NC} Exit / Thoát                                          ${BOLD_WHITE}│"
    echo -e "└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# ------------------------------------------------------------
# 7) CHƯƠNG TRÌNH CHÍNH
# ------------------------------------------------------------
# Kiểm tra đối số dòng lệnh
if [[ "$1" == "--no-splash" ]]; then
    echo -e "${YELLOW}[!] Booting without splash screen...${NC}"
else
    splash_screen
fi

# Nếu có đối số theme_id (1-8) thì áp dụng và thoát
if [[ $# -gt 0 && "$1" =~ ^[1-8]$ ]]; then
    apply_theme "$1"
    exit 0
fi

while true; do
    show_menu
    echo -ne "${BOLD_WHITE}[?] Choose / Chọn [1-20]: ${NC}"
    read choice
    case $choice in
        1|2|3|4|5|6|7|8) apply_theme "$choice" ;;
        9) change_temp_color "red" ;;
        10) change_temp_color "green" ;;
        11) change_temp_color "yellow" ;;
        12) change_temp_color "blue" ;;
        13) change_temp_color "magenta" ;;
        14) change_temp_color "cyan" ;;
        15) change_temp_color "bold_red" ;;
        16) change_temp_color "bold_green" ;;
        17)
            if [[ -f "$HOME/.bashrc.bak" ]]; then
                cp "$HOME/.bashrc.bak" "$HOME/.bashrc"
                source "$HOME/.bashrc"
                echo -e "${BOLD_GREEN}[+] Restored original .bashrc${NC}"
            else
                echo -e "${BOLD_RED}[-] No backup found${NC}"
            fi
            ;;
        18) show_color_codes ;;
        19) splash_screen ;;
        20) echo -e "${BOLD_GREEN}[+] Exiting...${NC}"; break ;;
        *) echo -e "${BOLD_RED}Invalid choice${NC}" ;;
    esac
    echo -e "\n${CYAN}[!] Press Enter to continue...${NC}"
    read
done
