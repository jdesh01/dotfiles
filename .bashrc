#!/bin/bash
# ===========================================================================
# File: ~/.bashrc
# Author: John DeShano
# Created: 2025-10-02
# Last Updated: 2025-11-17
# ===========================================================================



# ==================================================
#  General Settings
# ==================================================
# Shell Prompt
export PS1='\[\e[38;5;202m\]\u@\h\[\e[90m\][\w]\[\e[94m\]#\[\e[0m\] '

# Color
force_color_print=yes

# Default editor
export EDITOR=/usr/bin/vim

# Disable Command History
unset HISTFILE

# Set Command History Size
export HISTFILESIZE=20

# CD autocorrect typo
shopt -s cdspell

export ORGANIZATION="jdlab.xyz"

# Disable mail checking
unset MAILCHECK



# ==================================================
#  Load Aliases
# ==================================================
if [ -f ~/.bash_aliases ]; then
	. ~/.bash_aliases
fi



# ==================================================
#  Enable TMUX
# ==================================================
if command -v tmux &> /dev/null && [[ $TERM != "screen" ]] && [ -z "$TMUX" ]; then
	if tmux has-session 2> /dev/null; then
		exec tmux attach
	fi
fi



# ===========================================================================
#  Function: update_file
#  Description: Updates a file based on file path, and a URL
#  Parameters:
#   [1] Path of the file to update
#   [2] URL to check for updates
# ===========================================================================
function update_file() {
	# ==================================================
	#  Function Parameters
	# ==================================================
	if [[ $# -ne 2 ]]; then
		echo "[update_file] Invalid parameter count. Expected 2, got $#"
		return 1
	fi

	FILE_PATH=$1
	FILE_URL=$2


	# ==================================================
	#  Validate File & Get Hash
	# ==================================================
	if [ -f "$FILE_PATH" ]; then
		FILE_HASH=$(sha256sum "$FILE_PATH" | awk '{print $1}');
	fi


	# ==================================================
	#  Get New File Contents & Hash
	# ==================================================
	NEW_FILE=$(wget -q -O - "$FILE_URL")
	NEW_FILE_HASH=$(echo "$NEW_FILE" | sha256sum | awk '{print $1}')


	# ==================================================
	#  Validate hashes, if matching, skip
	# ==================================================
	if [ "$FILE_HASH" == "$NEW_FILE_HASH" ]; then
		return 0;
	fi


	# ==================================================
	#  Prompt user to update
	# ==================================================
	echo "[update_file] '$FILE_PATH' is out of date.";
	
	while true; do
		read -p "[update_file] Do you want to update this file (y/n/less): " UPDATE_CHOICE

		if [[ ${UPDATE_CHOICE,,} == "y" ]]; then
			break;
		elif [[ ${UPDATE_CHOICE,,} == "n" ]]; then
			echo -e "Skipping...\n"
			return;
		elif [[ ${UPDATE_CHOICE,,} == "less" ]]; then
			echo "$NEW_FILE" | less
		fi
	done

	# ==================================================
	#  Replace the file
	# ==================================================
	echo "Updating $FILE_PATH..."
	echo "$NEW_FILE" > "$FILE_PATH"
	echo -e "Done.\n"
}



# ===========================================================================
#  Update Files
# ===========================================================================
GIST_URL="https://gist.githubusercontent.com/jdesh01/0160d5327591ec955bb89a53131e2674/raw"
FILE_NAMES=(".bash_aliases" ".bashrc" ".bash_profile" ".bash_logout" ".vimrc")

for FILE_NAME in "${FILE_NAMES[@]}"; do
	update_file "$HOME/$FILE_NAME" "$GIST_URL/$FILE_NAME"
done

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
