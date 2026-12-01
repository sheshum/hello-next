: << 'CMDBLOCK'
@echo off
REM Cross-platform polyglot wrapper for sdlc-factory helper scripts.
REM On Windows: cmd.exe runs the batch portion, which finds bash and has it run
REM this same file, so both platforms share the logic at the bottom.
REM On Unix: the shell skips the batch portion (a heredoc fed to the no-op ":").
REM
REM Helper scripts use extensionless filenames (e.g. "sdlc-preflight" not
REM "sdlc-preflight.sh") so Claude Code's Windows auto-detection -- which
REM prepends "bash" to any command containing .sh -- doesn't interfere.
REM
REM Keep this file LF-only, and do not add goto or labels: cmd.exe can fail to
REM find labels in LF-only files.
REM
REM Usage: run-script.cmd <script-name> [args...]

REM Delayed expansion would strip "!" from arguments.
setlocal DisableDelayedExpansion

REM Git for Windows in its standard locations, then bash.exe on PATH, skipping
REM the WSL launchers, which cannot open Windows paths.
set "BASH_EXE="
if exist "%ProgramFiles%\Git\bin\bash.exe" set "BASH_EXE=%ProgramFiles%\Git\bin\bash.exe"
if not defined BASH_EXE if exist "%ProgramFiles(x86)%\Git\bin\bash.exe" set "BASH_EXE=%ProgramFiles(x86)%\Git\bin\bash.exe"
if not defined BASH_EXE if exist "%LocalAppData%\Programs\Git\bin\bash.exe" set "BASH_EXE=%LocalAppData%\Programs\Git\bin\bash.exe"
if not defined BASH_EXE for /f "delims=" %%B in ('where $PATH:bash.exe 2^>nul ^| findstr /v /i "System32 WindowsApps"') do if not defined BASH_EXE set "BASH_EXE=%%B"

REM A missing interpreter is an error: a stage that silently skips its script
REM would proceed on stale assumptions.
if not defined BASH_EXE echo run-script.cmd: no bash interpreter found >&2
if not defined BASH_EXE exit /b 1

REM %* forwards every argument with its original quoting, including empty ones.
"%BASH_EXE%" "%~f0" %*
exit /b %ERRORLEVEL%
CMDBLOCK

# Keep this part POSIX sh: with no shebang line, the caller's shell may be sh.
if [ -z "${1-}" ]; then
    echo "run-script.cmd: missing script name" >&2
    exit 1
fi

SCRIPT_NAME="$1"
shift

case "$SCRIPT_NAME" in
    */* | *\\*)
        printf 'run-script.cmd: script name must not contain a path: %s\n' "$SCRIPT_NAME" >&2
        exit 1
        ;;
esac

# On Windows $0 arrives with backslashes.
SELF="$(printf '%s' "$0" | tr '\\' '/')"
SCRIPT_DIR="$(cd "$(dirname "$SELF")" && pwd)" || exit 1

exec bash "${SCRIPT_DIR}/${SCRIPT_NAME}" "$@"
