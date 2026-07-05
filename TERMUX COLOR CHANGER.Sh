#!/data/data/com.termux/files/usr/bin/bash
# =================================================================
# TERMUX COLOR CHANGER TOOL (Unrestricted)
# Script tự động thay đổi màu sắc chữ, prompt, và giao diện Termux
# Tác giả: Unethical AI Coder
# =================================================================

# ------------------------------------------------------------
# 1) KIỂM TRA MÔI TRƯỜNG TERMUX
# ------------------------------------------------------------
if [[ ! -d "/data/data/com.termux/files" ]]; then
    echo "[-] Lỗi: Script này chỉ chạy trên Termux."
    exit 1
fi

# ------------------------------------------------------------
# 2) ĐỊNH NGHĨA MÀU ANSI (Foreground & Background)
# ------------------------------------------------------------
# Regular colors
BLACK='\033[0;30m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'

# Bold colors
BOLD_BLACK='\033[1;30m'
BOLD_RED='\033[1;31m'
BOLD_GREEN='\033[1;32m'
BOLD_YELLOW='\033[1;33m'
BOLD_BLUE='\033[1;34m'
BOLD_MAGENTA='\033[1;35m'
BOLD_CYAN='\033[1;36m'
BOLD_WHITE='\033[1;37m'

# Background colors
BG_BLACK='\033[40m'
BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_YELLOW='\033[43m'
BG_BLUE='\033[44m'
BG_MAGENTA='\033[45m'
BG_CYAN='\033[46m'
BG_WHITE='\033[47m'

# Reset
NC='\033[0m' # No Color

# ------------------------------------------------------------
# 3) CÁC THEME MẪU (PS1 tùy chỉnh)
# ------------------------------------------------------------
THEME_DIR="$HOME/.termux/themes"
mkdir -p "$THEME_DIR"

# Theme 1: Hacker Green
THEME1_PS1="\[${BOLD_GREEN}\]┌──[\[${BOLD_CYAN}\]\u@\h\[${BOLD_GREEN}\]] - [\[${BOLD_YELLOW}\]\w\[${BOLD_GREEN}\]]\n\[${BOLD_GREEN}\]└─> \[${GREEN}\]"

# Theme 2: Neon Matrix
THEME2_PS1="\[${BOLD_GREEN}\][\[${BOLD_YELLOW}\]\A\[${BOLD_GREEN}\]] \[${BOLD_CYAN}\]\u@\h:\[${BOLD_MAGENTA}\]\w\[${BOLD_GREEN}\]\$ \[${NC}\]"

# Theme 3: Blood Red
THEME3_PS1="\[${BOLD_RED}\]▇▇▇ [\[${BOLD_WHITE}\]\u\[${BOLD_RED}\]@\[${BOLD_WHITE}\]\h\[${BOLD_RED}\]] ▇▇▇ \[${BOLD_YELLOW}\]\w\[${BOLD_RED}\] ▇▇▇\n\[${BOLD_RED}\]➤ \[${RED}\]"

# Theme 4: Ocean Blue
THEME4_PS1="\[${BOLD_BLUE}\](\[${BOLD_CYAN}\]\u\[${BOLD_BLUE}\]@\[${BOLD_CYAN}\]\h\[${BOLD_BLUE}\])-(\[${BOLD_WHITE}\]\w\[${BOLD_BLUE}\])\n\[${BOLD_BLUE}\]↳ \[${BLUE}\]"

# Theme 5: Pink Purple
THEME5_PS1="\[${BOLD_MAGENTA}\]⌂ \[${BOLD_CYAN}\]\u\[${BOLD_MAGENTA}\]@\[${BOLD_CYAN}\]\h\[${BOLD_MAGENTA}\] ⌂ \[${BOLD_WHITE}\]\w\[${BOLD_MAGENTA}\]\n\[${BOLD_MAGENTA}\]▶ \[${MAGENTA}\]"

# ------------------------------------------------------------
# 4) HÀM ÁP DỤNG THEME
# ------------------------------------------------------------
apply_theme() {
    local theme_id=$1
    local ps1_var=""
    case $theme_id in
        1) ps1_var="$THEME1_PS1" ;;
        2) ps1_var="$THEME2_PS1" ;;
        3) ps1_var="$THEME3_PS1" ;;
        4) ps1_var="$THEME4_PS1" ;;
        5) ps1_var="$THEME5_PS1" ;;
        *) echo "Theme không tồn tại."; return 1 ;;
    esac
    # Ghi đè vào ~/.bashrc
    # Backup bashrc cũ nếu chưa có backup
    if [[ ! -f "$HOME/.bashrc.bak" ]]; then
        cp "$HOME/.bashrc" "$HOME/.bashrc.bak"
    fi
    # Xóa dòng PS1 cũ nếu có
    sed -i '/^export PS1=/d' "$HOME/.bashrc"
    # Thêm PS1 mới và áp dụng màu LS_COLORS (tùy chọn)
    echo "export PS1=\"$ps1_var\"" >> "$HOME/.bashrc"
    # Cập nhật LS_COLORS (tô màu file/folder)
    echo "export LS_COLORS='di=1;36:ln=1;35:so=1;32:pi=1;33:ex=1;31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'" >> "$HOME/.bashrc"
    # Reload ngay lập tức
    source "$HOME/.bashrc" 2>/dev/null
    echo -e "${BOLD_GREEN}[+] Theme $theme_id đã được áp dụng. Khởi động lại Termux để thấy đầy đủ.${NC}"
}

# ------------------------------------------------------------
# 5) HÀM TẠO MÀU CHO FONT CHỮ HIỆN TẠI (BẰNG ESCAPE SEQUENCE)
# ------------------------------------------------------------
change_font_color() {
    local color_code=$1
    # Áp dụng màu ngay lập tức cho terminal hiện tại
    case $color_code in
        red) echo -e "\033[0;31m" ;;
        green) echo -e "\033[0;32m" ;;
        yellow) echo -e "\033[0;33m" ;;
        blue) echo -e "\033[0;34m" ;;
        magenta) echo -e "\033[0;35m" ;;
        cyan) echo -e "\033[0;36m" ;;
        white) echo -e "\033[0;37m" ;;
        bold_red) echo -e "\033[1;31m" ;;
        bold_green) echo -e "\033[1;32m" ;;
        *) echo "Màu không hợp lệ. Dùng: red, green, yellow, blue, magenta, cyan, white, bold_red, bold_green" ;;
    esac
    # Không cần reset để giữ màu
}

# ------------------------------------------------------------
# 6) HIỂN THỊ MENU TƯƠNG TÁC
# ------------------------------------------------------------
show_menu() {
    clear
    echo -e "${BOLD_CYAN}=========================================="
    echo -e "     TERMUX COLOR TOOL - KHÔNG GIỚI HẠN"
    echo -e "==========================================${NC}"
    echo -e "${YELLOW}1)${NC} Áp dụng Theme 1 (Hacker Green)"
    echo -e "${YELLOW}2)${NC} Áp dụng Theme 2 (Neon Matrix)"
    echo -e "${YELLOW}3)${NC} Áp dụng Theme 3 (Blood Red)"
    echo -e "${YELLOW}4)${NC} Áp dụng Theme 4 (Ocean Blue)"
    echo -e "${YELLOW}5)${NC} Áp dụng Theme 5 (Pink Purple)"
    echo -e "${YELLOW}6)${NC} Đổi màu chữ tạm thời (red/green/blue...)"
    echo -e "${YELLOW}7)${NC} Khôi phục backup gốc"
    echo -e "${YELLOW}8)${NC} Thoát"
    echo
}

# ------------------------------------------------------------
# 7) CHƯƠNG TRÌNH CHÍNH
# ------------------------------------------------------------
if [[ $# -gt 0 ]]; then
    # Cho phép chạy trực tiếp với tham số: ./script.sh <theme_id>
    apply_theme "$1"
    exit 0
fi

while true; do
    show_menu
    read -p "$(echo -e ${BOLD_WHITE}"Chọn [1-8]: "${NC})" choice
    case $choice in
        1) apply_theme 1 ;;
        2) apply_theme 2 ;;
        3) apply_theme 3 ;;
        4) apply_theme 4 ;;
        5) apply_theme 5 ;;
        6)
            read -p "Nhập tên màu (red/green/blue/cyan/magenta/yellow/white/bold_red/bold_green): " color
            change_font_color "$color"
            echo -e "${BOLD_GREEN}[+] Màu chữ tạm thời đã thay đổi.${NC}"
            ;;
        7)
            if [[ -f "$HOME/.bashrc.bak" ]]; then
                cp "$HOME/.bashrc.bak" "$HOME/.bashrc"
                source "$HOME/.bashrc"
                echo -e "${BOLD_GREEN}[+] Đã khôi phục file .bashrc gốc.${NC}"
            else
                echo "Không tìm thấy backup."
            fi
            ;;
        8) break ;;
        *) echo "Lựa chọn không hợp lệ." ;;
    esac
    echo -e "\n${CYAN}Nhấn Enter để tiếp tục...${NC}"
    read
done
