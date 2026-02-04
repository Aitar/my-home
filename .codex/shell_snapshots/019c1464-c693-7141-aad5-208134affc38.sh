# Snapshot file
# Unset all aliases to avoid conflicts with functions
unalias -a 2>/dev/null || true
# Functions
__conda_activate () {
	if [ -n "${CONDA_PS1_BACKUP:+x}" ]
	then
		PS1="$CONDA_PS1_BACKUP" 
		\unset CONDA_PS1_BACKUP
	fi
	\local ask_conda
	ask_conda="$(PS1="${PS1:-}" __conda_exe shell.posix "$@")"  || \return
	\eval "$ask_conda"
	__conda_hashr
}
__conda_exe () {
	(
		"$CONDA_EXE" $_CE_M $_CE_CONDA "$@"
	)
}
__conda_hashr () {
	if [ -n "${ZSH_VERSION:+x}" ]
	then
		\rehash
	elif [ -n "${POSH_VERSION:+x}" ]
	then
		:
	else
		\hash -r
	fi
}
__conda_reactivate () {
	\local ask_conda
	ask_conda="$(PS1="${PS1:-}" __conda_exe shell.posix reactivate)"  || \return
	\eval "$ask_conda"
	__conda_hashr
}
conda () {
	\local cmd="${1-__missing__}"
	case "$cmd" in
		(activate | deactivate) __conda_activate "$@" ;;
		(install | update | upgrade | remove | uninstall) __conda_exe "$@" || \return
			__conda_reactivate ;;
		(*) __conda_exe "$@" ;;
	esac
}

# setopts 2
setopt nohashdirs
setopt login

# aliases 3
alias gemini-pro='gemini -m gemini-3-pro-preview'
alias run-help=man
alias which-command=whence

# exports 55
export ANTHROPIC_API_KEY=local-proxy
export ANTHROPIC_BASE_URL=http://127.0.0.1:8082
export BUNDLED_DEBUGPY_PATH=/Users/tal/.cursor/extensions/ms-python.debugpy-2025.18.0-darwin-arm64/bundled/libs/debugpy
export CLASSPATH=''
export CODEX_MANAGED_BY_NPM=1
export COLORTERM=truecolor
export COMMAND_MODE=unix2003
export CONDA_DEFAULT_ENV=base
export CONDA_EXE=/opt/anaconda3/bin/conda
export CONDA_PREFIX=/opt/anaconda3
export CONDA_PROMPT_MODIFIER='(base) '
export CONDA_PYTHON_EXE=/opt/anaconda3/bin/python
export CONDA_SHLVL=1
export CURSOR_TRACE_ID=c3fc74ba931f40e4b8378faba27f40c5
export DISPLAY=/private/tmp/com.apple.launchd.npjkBWB23e/org.xquartz:0
export GIT_ASKPASS=/Applications/Cursor.app/Contents/Resources/app/extensions/git/dist/askpass.sh
export GSETTINGS_SCHEMA_DIR=/opt/anaconda3/share/glib-2.0/schemas
export GSETTINGS_SCHEMA_DIR_CONDA_BACKUP=''
export HDC_SERVER_PORT=7035
export HOME=/Users/tal
export HOMEBREW_API_DOMAIN=https://mirrors.ustc.edu.cn/homebrew-bottles/api
export HOMEBREW_BOTTLE_DOMAIN=https://mirrors.ustc.edu.cn/homebrew-bottles
export HOMEBREW_CELLAR=/opt/homebrew/Cellar
export HOMEBREW_PIP_INDEX_URL=https://pypi.mirrors.ustc.edu.cn/simple
export HOMEBREW_PREFIX=/opt/homebrew
export HOMEBREW_REPOSITORY=/opt/homebrew
export INFOPATH=/opt/homebrew/share/info:/opt/homebrew/share/info:/opt/homebrew/share/info:
export LANG=en_US.UTF-8
export LOGNAME=tal
export MallocNanoZone=0
export PYDEVD_DISABLE_FILE_VALIDATION=1
export SHELL=/bin/zsh
export SKILL_SEEKERS_GEMINI_MODEL=gemini-3.0-flash
export SSH_AUTH_SOCK=/private/tmp/com.apple.launchd.SgZZPyAgyn/Listeners
export TERM=xterm-256color
export TERM_PROGRAM=vscode
export TERM_PROGRAM_VERSION=2.5.0-pre.10.patch.0
export TMPDIR=/var/folders/8x/p_zj59y53g78rv5c9z0cqvn40000gp/T/
export USER=tal
export USER_ZDOTDIR=/Users/tal
export VSCODE_DEBUGPY_ADAPTER_ENDPOINTS=/Users/tal/.cursor/extensions/ms-python.debugpy-2025.18.0-darwin-arm64/.noConfigDebugAdapterEndpoints/endpoint-686c29c1a1706674.txt
export VSCODE_GIT_ASKPASS_EXTRA_ARGS=''
export VSCODE_GIT_ASKPASS_MAIN=/Applications/Cursor.app/Contents/Resources/app/extensions/git/dist/askpass-main.js
export VSCODE_GIT_ASKPASS_NODE='/Applications/Cursor.app/Contents/Frameworks/Cursor Helper (Plugin).app/Contents/MacOS/Cursor Helper (Plugin)'
export VSCODE_GIT_IPC_AUTH_TOKEN=78bb345930de9fba0f838cf9f4a7702dfbbe603a40df23374ad26f40fea9eb14
export VSCODE_GIT_IPC_HANDLE=/var/folders/8x/p_zj59y53g78rv5c9z0cqvn40000gp/T/vscode-git-23d5b44416.sock
export VSCODE_INJECTION=1
export VSCODE_PROFILE_INITIALIZED=1
export XPC_FLAGS=0x0
export XPC_SERVICE_NAME=0
export ZDOTDIR=/Users/tal
export _CE_CONDA=''
export _CE_M=''
export __CFBundleIdentifier=com.todesktop.230313mzl4w4u92
export __CF_USER_TEXT_ENCODING=0x1F6:0x19:0x34
