#!/data/data/com.termux/files/usr/bin/bash
# =================================================================
# TERMUX COLOR CHANGER TOOL v2.0 - FULL COLOR MENU EN/VN
# Script tự động thay đổi màu sắc chữ, prompt, giao diện Termux
# Tác giả: Unethical AI Coder
# =================================================================

# ------------------------------------------------------------
# 1) KIỂM TRA MÔI TRƯỜNG TERMUX
# ------------------------------------------------------------
if [[ ! -d "/data/data/com.termux/files" ]]; then
    echo -e "\033[0;31m[-] Error: This script only runs on Termux.\033[0m"
    echo -e "\033[0;31m[-] Lỗi: Script này chỉ chạy trên Termux.\033[0m"
    exit 1
fi

# ------------------------------------------------------------
# 2) ĐỊNH NGHĨA MÀU ANSI MỞ RỘNG
# ------------------------------------------------------------
# Regular colors - Màu thường
BLACK='\033[0;30m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'

# Bold colors - Màu đậm
BOLD_BLACK='\033[1;30m'
BOLD_RED='\033[1;31m'
BOLD_GREEN='\033[1;32m'
BOLD_YELLOW='\033[1;33m'
BOLD_BLUE='\033[1;34m'
BOLD_MAGENTA='\033[1;35m'
BOLD_CYAN='\033[1;36m'
BOLD_WHITE='\033[1;37m'

# Underline colors - Màu gạch chân
UNDER_RED='\033[4;31m'
UNDER_GREEN='\033[4;32m'
UNDER_YELLOW='\033[4;33m'
UNDER_BLUE='\033[4;34m'
UNDER_CYAN='\033[4;36m'

# Background colors - Màu nền
BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_YELLOW='\033[43m'
BG_BLUE='\033[44m'
BG_MAGENTA='\033[45m'
BG_CYAN='\033[46m'
BG_WHITE='\033[47m'

# High intensity - Màu sáng
HI_RED='\033[0;91m'
HI_GREEN='\033[0;92m'
HI_YELLOW='\033[0;93m'
HI_BLUE='\033[0;94m'
HI_MAGENTA='\033[0;95m'
HI_CYAN='\033[0;96m'

# Reset - Đặt lại màu
NC='\033[0m'

# ------------------------------------------------------------
# 3) CÁC THEME MẪU (PS1 tùy chỉnh)
# ------------------------------------------------------------
THEME_DIR="$HOME/.termux/themes"
mkdir -p "$THEME_DIR"

# Theme 1: Hacker Green - Xanh Hacker
THEME1_PS1="\[${BOLD_GREEN}\]┌──[\[${BOLD_CYAN}\]\u@\h\[${BOLD_GREEN}\]] - [\[${BOLD_YELLOW}\]\w\[${BOLD_GREEN}\]]\n\[${BOLD_GREEN}\]└─> \[${GREEN}\]"

# Theme 2: Neon Matrix - Ma Trận Neon
THEME2_PS1="\[${BOLD_GREEN}\][\[${BOLD_YELLOW}\]\A\[${BOLD_GREEN}\]] \[${BOLD_CYAN}\]\u@\h:\[${BOLD_MAGENTA}\]\w\[${BOLD_GREEN}\]\$ \[${NC}\]"

# Theme 3: Blood Red - Đỏ Máu
THEME3_PS1="\[${BOLD_RED}\]▇▇▇ [\[${BOLD_WHITE}\]\u\[${BOLD_RED}\]@\[${BOLD_WHITE}\]\h\[${BOLD_RED}\]] ▇▇▇ \[${BOLD_YELLOW}\]\w\[${BOLD_RED}\] ▇▇▇\n\[${BOLD_RED}\]➤ \[${RED}\]"

# Theme 4: Ocean Blue - Xanh Đại Dương
THEME4_PS1="\[${BOLD_BLUE}\](\[${BOLD_CYAN}\]\u\[${BOLD_BLUE}\]@\[${BOLD_CYAN}\]\h\[${BOLD_BLUE}\])-(\[${BOLD_WHITE}\]\w\[${BOLD_BLUE}\])\n\[${BOLD_BLUE}\]↳ \[${BLUE}\]"

# Theme 5: Pink Purple - Hồng Tím
THEME5_PS1="\[${BOLD_MAGENTA}\]⌂ \[${BOLD_CYAN}\]\u\[${BOLD_MAGENTA}\]@\[${BOLD_CYAN}\]\h\[${BOLD_MAGENTA}\] ⌂ \[${BOLD_WHITE}\]\w\[${BOLD_MAGENTA}\]\n\[${BOLD_MAGENTA}\]▶ \[${MAGENTA}\]"

# Theme 6: Golden Sunset - Hoàng Hôn Vàng
THEME6_PS1="\[${BOLD_YELLOW}\]☀ \[${BOLD_RED}\]\u\[${BOLD_YELLOW}\]@\[${BOLD_RED}\]\h\[${BOLD_YELLOW}\] ☀ \[${HI_YELLOW}\]\w\[${BOLD_YELLOW}\]\n\[${BOLD_YELLOW}\]➜ \[${YELLOW}\]"

# Theme 7: Ice Cold - Băng Giá
THEME7_PS1="\[${BOLD_CYAN}\]❄ \[${BOLD_WHITE}\]\u\[${BOLD_CYAN}\]@\[${BOLD_WHITE}\]\h\[${BOLD_CYAN}\] ❄ \[${HI_CYAN}\]\w\[${BOLD_CYAN}\]\n\[${BOLD_CYAN}\]❯ \[${CYAN}\]"

# Theme 8: Fire Night - Đêm Lửa
THEME8_PS1="\[${BOLD_RED}\]🔥 \[${BOLD_YELLOW}\]\u\[${BOLD_RED}\]@\[${BOLD_YELLOW}\]\h\[${BOLD_RED}\] 🔥 \[${HI_RED}\]\w\[${BOLD_RED}\]\n\[${BOLD_RED}\]► \[${RED}\]"

# ------------------------------------------------------------
# 4) HÀM ÁP DỤNG THEME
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
        *) echo -e "${BOLD_RED}Theme does not exist / Theme không tồn tại.${NC}"; return 1 ;;
    esac

    # Backup bashrc cũ nếu chưa có backup
    if [[ ! -f "$HOME/.bashrc.bak" ]]; then
        cp "$HOME/.bashrc" "$HOME/.bashrc.bak"
    fi

    # Xóa dòng PS1 cũ nếu có
    sed -i '/^export PS1=/d' "$HOME/.bashrc"
    sed -i '/^export LS_COLORS=/d' "$HOME/.bashrc"

    # Thêm PS1 mới và áp dụng màu LS_COLORS (tô màu file/folder)
    echo "export PS1=\"$ps1_var\"" >> "$HOME/.bashrc"

    # Cập nhật LS_COLORS - LS_COLORS for colored directory/file listing
    echo "export LS_COLORS='di=1;36:ln=1;35:so=1;32:pi=1;33:ex=1;31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'" >> "$HOME/.bashrc"

    # Reload ngay lập tức
    source "$HOME/.bashrc" 2>/dev/null

    echo -e "${BOLD_GREEN}[+] Theme $theme_id - $theme_name applied successfully!${NC}"
    echo -e "${BOLD_GREEN}[+] Theme $theme_id - $theme_name đã được áp dụng!${NC}"
    echo -e "${YELLOW}[!] Restart Termux for full effect. / Khởi động lại Termux để thấy đầy đủ.${NC}"
}

# ------------------------------------------------------------
# 5) HÀM THAY ĐỔI MÀU CHỮ TẠM THỜI
# ------------------------------------------------------------
change_temp_color() {
    local color_code=$1
    case $color_code in
        red) echo -e "${RED}"; echo -e "  --> Color changed to RED / Đã đổi sang màu ĐỎ" ;;
        green) echo -e "${GREEN}"; echo -e "  --> Color changed to GREEN / Đã đổi sang màu XANH LÁ" ;;
        yellow) echo -e "${YELLOW}"; echo -e "  --> Color changed to YELLOW / Đã đổi sang màu VÀNG" ;;
        blue) echo -e "${BLUE}"; echo -e "  --> Color changed to BLUE / Đã đổi sang màu XANH DƯƠNG" ;;
        magenta) echo -e "${MAGENTA}"; echo -e "  --> Color changed to MAGENTA / Đã đổi sang màu TÍM" ;;
        cyan) echo -e "${CYAN}"; echo -e "  --> Color changed to CYAN / Đã đổi sang màu XANH LƠ" ;;
        white) echo -e "${WHITE}"; echo -e "  --> Color changed to WHITE / Đã đổi sang màu TRẮNG" ;;
        bold_red) echo -e "${BOLD_RED}"; echo -e "  --> Color changed to BOLD RED / Đã đổi sang màu ĐỎ ĐẬM" ;;
        bold_green) echo -e "${BOLD_GREEN}"; echo -e "  --> Color changed to BOLD GREEN / Đã đổi sang màu XANH LÁ ĐẬM" ;;
        bold_yellow) echo -e "${BOLD_YELLOW}"; echo -e "  --> Color changed to BOLD YELLOW / Đã đổi sang màu VÀNG ĐẬM" ;;
        bold_blue) echo -e "${BOLD_BLUE}"; echo -e "  --> Color changed to BOLD BLUE / Đã đổi sang màu XANH DƯƠNG ĐẬM" ;;
        bold_cyan) echo -e "${BOLD_CYAN}"; echo -e "  --> Color changed to BOLD CYAN / Đã đổi sang màu XANH LƠ ĐẬM" ;;
        hi_red) echo -e "${HI_RED}"; echo -e "  --> Color changed to HI RED / Đã đổi sang màu ĐỎ SÁNG" ;;
        *) echo -e "${BOLD_RED}Invalid color / Màu không hợp lệ.${NC}" ;;
    esac
}

# ------------------------------------------------------------
# 6) HIỂN THỊ MENU ĐẦY MÀU SẮC (SONG NGỮ ANH-VIỆT)
# ------------------------------------------------------------
show_menu() {
    clear
    echo -e "${BOLD_CYAN}╔══════════════════════════════════════════════════════════╗"
    echo -e "║${BOLD_YELLOW}     TERMUX COLOR TOOL v2.0 - FULL COLOR MENU         ${BOLD_CYAN}║"
    echo -e "║${BOLD_YELLOW}        Song ngữ Anh-Việt / Bilingual EN-VN            ${BOLD_CYAN}║"
    echo -e "╚══════════════════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${BOLD_WHITE}┌─────────────────────────────────────────────────────────┐"
    echo -e "│ ${BOLD_GREEN}THEMES / CHỦ ĐỀ:                                        ${BOLD_WHITE}│"
    echo -e "├─────────────────────────────────────────────────────────┤"
    echo -e "│ ${HI_GREEN}1)${NC} ${GREEN}Hacker Green${NC} / ${GREEN}Xanh Hacker${NC}                              ${BOLD_WHITE}│"
    echo -e "│ ${HI_CYAN}2)${NC} ${CYAN}Neon Matrix${NC} / ${CYAN}Ma Trận Neon${NC}                              ${BOLD_WHITE}│"
    echo -e "│ ${HI_RED}3)${NC} ${RED}Blood Red${NC} / ${RED}Đỏ Máu${NC}                                     ${BOLD_WHITE}│"
    echo -e "│ ${HI_BLUE}4)${NC} ${BLUE}Ocean Blue${NC} / ${BLUE}Xanh Đại Dương${NC}                            ${BOLD_WHITE}│"
    echo -e "│ ${HI_MAGENTA}5)${NC} ${MAGENTA}Pink Purple${NC} / ${MAGENTA}Hồng Tím${NC}                               ${BOLD_WHITE}│"
    echo -e "│ ${HI_YELLOW}6)${NC} ${YELLOW}Golden Sunset${NC} / ${YELLOW}Hoàng Hôn Vàng${NC}                        ${BOLD_WHITE}│"
    echo -e "│ ${BOLD_CYAN}7)${NC} ${BOLD_CYAN}Ice Cold${NC} / ${BOLD_CYAN}Băng Giá${NC}                                  ${BOLD_WHITE}│"
    echo -e "│ ${BOLD_RED}8)${NC} ${BOLD_RED}Fire Night${NC} / ${BOLD_RED}Đêm Lửa${NC}                                 ${BOLD_WHITE}│"
    echo -e "├─────────────────────────────────────────────────────────┤"
    echo -e "│ ${BOLD_YELLOW}TEMPORARY COLOR / MÀU TẠM THỜI:                          ${BOLD_WHITE}│"
    echo -e "├─────────────────────────────────────────────────────────┤"
    echo -e "│ ${RED}9)${NC}  ${RED}Red${NC} / ${RED}Đỏ${NC}                                          ${BOLD_WHITE}│"
    echo -e "│ ${GREEN}10)${NC} ${GREEN}Green${NC} / ${GREEN}Xanh lá${NC}                                    ${BOLD_WHITE}│"
    echo -e "│ ${YELLOW}11)${NC} ${YELLOW}Yellow${NC} / ${YELLOW}Vàng${NC}                                     ${BOLD_WHITE}│"
    echo -e "│ ${BLUE}12)${NC} ${BLUE}Blue${NC} / ${BLUE}Xanh dương${NC}                                 ${BOLD_WHITE}│"
    echo -e "│ ${MAGENTA}13)${NC} ${MAGENTA}Magenta${NC} / ${MAGENTA}Tím${NC}                                   ${BOLD_WHITE}│"
    echo -e "│ ${CYAN}14)${NC} ${CYAN}Cyan${NC} / ${CYAN}Xanh lơ${NC}                                     ${BOLD_WHITE}│"
    echo -e "│ ${BOLD_RED}15)${NC} ${BOLD_RED}Bold Red${NC} / ${BOLD_RED}Đỏ đậm${NC}                                ${BOLD_WHITE}│"
    echo -e "│ ${BOLD_GREEN}16)${NC} ${BOLD_GREEN}Bold Green${NC} / ${BOLD_GREEN}Xanh lá đậm${NC}                          ${BOLD_WHITE}│"
    echo -e "├─────────────────────────────────────────────────────────┤"
    echo -e "│ ${BOLD_WHITE}OPTIONS / TÙY CHỌN KHÁC:                                ${BOLD_WHITE}│"
    echo -e "├─────────────────────────────────────────────────────────┤"
    echo -e "│ ${HI_RED}17)${NC} ${BOLD_RED}Restore backup${NC} / ${BOLD_RED}Khôi phục bản sao lưu${NC}                ${BOLD_WHITE}│"
    echo -e "│ ${HI_YELLOW}18)${NC} ${BOLD_YELLOW}Show current color codes${NC} / ${BOLD_YELLOW}Hiện mã màu hiện tại${NC}     ${BOLD_WHITE}│"
    echo -e "│ ${HI_BLUE}19)${NC} ${BOLD_BLUE}Exit / Thoát${NC}                                     ${BOLD_WHITE}│"
    echo -e "└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# ------------------------------------------------------------
# 7) HIỂN THỊ BẢNG MÃ MÀU HIỆN TẠI
# ------------------------------------------------------------
show_color_codes() {
    echo -e "${BOLD_YELLOW}═════════════════════════════════════════════"
    echo -e " CURRENT COLOR CODES / MÃ MÀU HIỆN TẠI"
    echo -e "═════════════════════════════════════════════${NC}"
    echo -e "${BLACK}Black / Đen: \\\\033[0;30m${NC}"
    echo -e "${RED}Red / Đỏ: \\\\033[0;31m${NC}"
    echo -e "${GREEN}Green / Xanh lá: \\\\033[0;32m${NC}"
    echo -e "${YELLOW}Yellow / Vàng: \\\\033[0;33m${NC}"
    echo -e "${BLUE}Blue / Xanh dương: \\\\033[0;34m${NC}"
    echo -e "${MAGENTA}Magenta / Tím: \\\\033[0;35m${NC}"
    echo -e "${CYAN}Cyan / Xanh lơ: \\\\033[0;36m${NC}"
    echo -e "${WHITE}White / Trắng: \\\\033[0;37m${NC}"
    echo -e "${BOLD_RED}Bold Red / Đỏ đậm: \\\\033[1;31m${NC}"
    echo -e "${BOLD_GREEN}Bold Green / Xanh lá đậm: \\\\033[1;32m${NC}"
    echo -e "${BOLD_YELLOW}Bold Yellow / Vàng đậm: \\\\033[1;33m${NC}"
    echo -e "${BOLD_BLUE}Bold Blue / Xanh dương đậm: \\\\033[1;34m${NC}"
    echo -e "${BOLD_CYAN}Bold Cyan / Xanh lơ đậm: \\\\033[1;36m${NC}"
    echo -e "${UNDER_RED}Underline Red / Đỏ gạch chân: \\\\033[4;31m${NC}"
    echo -e "${BG_RED}${WHITE}Background Red / Nền đỏ: \\\\033[41m${NC}"
    echo -e "${BG_GREEN}Background Green / Nền xanh lá: \\\\033[42m${NC}"
    echo -e "${HI_GREEN}High Intensity Green / Xanh lá sáng: \\\\033[0;92m${NC}"
    echo
    echo -e "${YELLOW}Usage / Cách dùng: echo -e \"\\\\033[0;31mYour Text Here\\\\033[0m\"${NC}"
}

# ------------------------------------------------------------
# 8) CHƯƠNG TRÌNH CHÍNH
# ------------------------------------------------------------
if [[ $# -gt 0 ]]; then
    # Cho phép chạy trực tiếp với tham số: ./script.sh <theme_id>
    if [[ "$1" =~ ^[0-9]+$ ]] && [ "$1" -ge 1 ] && [ "$1" -le 8 ]; then
        apply_theme "$1"
    else
        echo -e "${BOLD_RED}Usage / Cách dùng: $0 <theme_id 1-8>${NC}"
    fi
    exit 0
fi

while true; do
    show_menu
    echo -e -n "${BOLD_WHITE}[?] Choose / Chọn [1-19]: ${NC}"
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
                echo -e "${BOLD_GREEN}[+] Restored original .bashrc / Đã khôi phục file .bashrc gốc.${NC}"
            else
                echo -e "${BOLD_RED}[-] Backup not found / Không tìm thấy bản sao lưu.${NC}"
            fi
            ;;
        18) show_color_codes ;;
        19)
            echo -e "${BOLD_GREEN}[+] Exiting... / Đang thoát...${NC}"
            break
            ;;
        *) echo -e "${BOLD_RED}[-] Invalid choice / Lựa chọn không hợp lệ.${NC}" ;;
    esac
    echo -e "\n${CYAN}[!] Press Enter to continue... / Nhấn Enter để tiếp tục...${NC}"
    read
done
