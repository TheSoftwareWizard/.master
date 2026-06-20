#!/bin/sh

SUCCESS='\033[32m' # Green
SECTION='\033[35m' # Magenta
INPUT='\033[36m' # Cyan
VALUE='\033[4;34m' # Blue + Underline
INDICATOR='\033[33m' # Yellow
ERROR='\033[31m' # Red
NC='\033[0m' # Reset(end) color

XDG_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
NEW_FONT_DIR="/home/$USER/.local/share/fonts"

printf "${SECTION}Making font dir${NC}${INDICATOR}: ${NC}${VALUE}$NEW_FONT_DIR${NC}${INDICATOR} ; ${NC}${SECTION}if it doesn't exist...${NC}\n"
mkdir -p "$NEW_FONT_DIR" 
printf "${SUCCESS}Font dir exists (now)!${NC}\n"

printf "${SECTION}Finding and copying fonts to font dir...${NC}\n"
printf "${SECTION}In config dir${INDICATOR}:${NC} ${VALUE}$XDG_CONFIG_DIR/.fonts/${NC}${INDICATOR} ; ${NC} ${SECTION}Found these fonts${NC}${INDICATOR}: ${NC}\n"
mkdir -p "$XDG_CONFIG_DIR/.fonts/"
find "$XDG_CONFIG_DIR/.fonts/" -type f -name '*.ttf' -exec env NEW_FONTS_DIR="$NEW_FONT_DIR" V_COLOR="$VALUE" R_COLOR="$NC" sh -c '
	for f in "$@"; do
		printf "\t%b%s%b\n" "$V_COLOR" "${f##*/}" "$R_COLOR"
		cp -f "$f" "$NEW_FONTS_DIR"/
	done
' sh {} +
printf "${SUCCESS}Copied fonts to font dir!${NC}\n"

printf "${SECTION}Caching fonts...${NC}\n"
CACHED_FONTS=$(fc-cache -fv | grep "$NEW_FONT_DIR:") 
printf "${VALUE}$CACHED_FONTS${NC}\n"
printf "${SUCCESS}Fonts cached!${NC}\n"

printf "${SUCCESS}[FONT CONFIG DONE]${NC}\n"
