#!/bin/bash

set -a
source "$(dirname "$0")/../../.env"
set +a

MAX_HISTORY=30
PROMPT_COLOR="\033[1;32m"
AI_COLOR="\033[1;34m"
ERROR_COLOR="\033[1;31m"
INFO_COLOR="\033[1;33m"
RESET="\033[0m"

# Message history
declare -a HISTORY=()

# ─── Snippets ────────────────────────────────────────────────────────────────
resolve_snippet() {
    local name="$1"
    case "$name" in
        issue)
            echo "What is wrong with this file and how do I fix it?" ;;
        test)
            echo "Write a comprehensive unit test for this file. Use package:flutter_test. Include doc comments for each test case." ;;
        explain)
            echo "Explain what this code does, line by line, in plain English." ;;
        refactor)
            echo "Refactor this code for readability and performance. Keep the public API unchanged." ;;
        docs)
            echo "Write complete documentation comments (///) for every public function, class, and field in this file." ;;
        error)
            echo "Analyze this error message. Explain what caused it and provide the exact fix." ;;
        perf)
            echo "Identify performance bottlenecks in this code and suggest optimizations." ;;
        security)
            echo "Audit this code for security vulnerabilities and suggest fixes." ;;
        *)
            echo -e "${ERROR_COLOR}Unknown snippet: $name${RESET}"
            echo "Available: issue, test, explain, refactor, docs, error, perf, security"
            return 1 ;;
    esac
}

# ─── File reader ─────────────────────────────────────────────────────────────
read_file_content() {
    local filepath="$1"
    if [ -f "$filepath" ]; then
        cat "$filepath"
    else
        echo -e "${ERROR_COLOR}File not found: $filepath${RESET}"
        return 1
    fi
}

# ─── Clipboard reader ────────────────────────────────────────────────────────
read_clipboard() {
    if command -v xclip &>/dev/null; then
        xclip -o -selection clipboard
    elif command -v xsel &>/dev/null; then
        xsel --clipboard --output
    else
        echo -e "${ERROR_COLOR}No clipboard tool found. Install xclip: sudo apt install xclip${RESET}"
        return 1
    fi
}

# ─── History ─────────────────────────────────────────────────────────────────
add_message() {
    local role="$1"
    local content="$2"
    HISTORY+=("{\"role\":\"$role\",\"content\":\"$(echo "$content" | sed 's/"/\\"/g' | tr '\n' ' ')\"}")

    if [ ${#HISTORY[@]} -gt $MAX_HISTORY ]; then
        HISTORY=("${HISTORY[@]:1}")
    fi
}

# ─── Request ─────────────────────────────────────────────────────────────────
send_request() {
    local RESPONSE
    RESPONSE=$(curl -s "$OLLAMA_URL" \
        -H "Content-Type: application/json" \
        -d "{
            \"model\": \"${MODEL}\",
            \"messages\": [
                {\"role\": \"system\", \"content\": \"${SYSTEM_PROMPT_CHAT}\"},
                $(for msg in "${HISTORY[@]}"; do echo "$msg"; done | paste -sd, -)
            ],
            \"temperature\": 0.7,
            \"stream\": false
        }")

    local REPLY
    REPLY=$(echo "$RESPONSE" | python3 -c "import sys,json; print(json.load(sys.stdin)['choices'][0]['message']['content'])" 2>/dev/null)

    if [ -z "$REPLY" ]; then
        echo -e "${AI_COLOR}ai>${RESET} [error: no response from model]"
        return 1
    fi

    echo -e "${AI_COLOR}ai>${RESET} $REPLY"
    add_message "assistant" "$REPLY"
}

# ─── Read multiline input ────────────────────────────────────────────────────
read_multiline() {
    local input=""
    local line
    while true; do
        if [ -z "$input" ]; then
            read -rp "you> " line || return 1
        else
            read -rp "   > " line || return 1
        fi

        # End on blank line
        if [ -z "$line" ]; then
            break
        fi

        if [ -z "$input" ]; then
            input="$line"
        else
            input="$input
$line"
        fi
    done
    echo "$input"
}

# ─── Process commands ────────────────────────────────────────────────────────
# Returns 0 if handled, 1 if should continue to normal flow
process_command() {
    local input="$1"

    # /snip <name>
    if [[ "$input" =~ ^/snip[[:space:]]+(.+)$ ]]; then
        local snip_name="${BASH_REMATCH[1]}"
        local resolved
        resolved=$(resolve_snippet "$snip_name") || return 0
        echo -e "${INFO_COLOR}[/snip $snip_name → $resolved]${RESET}"
        # Store as the prompt (user can still add context via /file or /paste before sending)
        FINAL_PROMPT="$resolved"
        return 0
    fi

    # /file <path>
    if [[ "$input" =~ ^/file[[:space:]]+(.+)$ ]]; then
        local filepath="${BASH_REMATCH[1]}"
        local content
        content=$(read_file_content "$filepath") || return 0
        echo -e "${INFO_COLOR}[/file loaded: $filepath ($(wc -l < <(echo "$content")) lines)]${RESET}"
        FINAL_PROMPT="${FINAL_PROMPT}

=== FILE: ${filepath} ===
${content}
=== END FILE ==="
        return 0
    fi

    # /paste (reads from clipboard)
    if [[ "$input" =~ ^/paste$ ]]; then
        local clip
        clip=$(read_clipboard) || return 0
        echo -e "${INFO_COLOR}[/paste loaded: $(wc -l < <(echo "$clip")) lines from clipboard]${RESET}"
        FINAL_PROMPT="${FINAL_PROMPT}

=== PASTED CONTENT ===
${clip}
=== END PASTE ==="
        return 0
    fi

    # /clear (reset history)
    if [[ "$input" =~ ^/clear$ ]]; then
        HISTORY=()
        echo -e "${INFO_COLOR}History cleared.${RESET}"
        return 0
    fi

    # /snips (list available)
    if [[ "$input" =~ ^/snips$ ]]; then
        echo -e "${INFO_COLOR}Available snippets:${RESET}"
        echo "  /snip issue     → What is wrong with this file and how do I fix it?"
        echo "  /snip test      → Write a comprehensive unit test"
        echo "  /snip explain   → Explain what this code does"
        echo "  /snip refactor  → Refactor for readability and performance"
        echo "  /snip docs      → Write documentation comments"
        echo "  /snip error     → Analyze this error and provide the fix"
        echo "  /snip perf      → Identify performance bottlenecks"
        echo "  /snip security  → Audit for security vulnerabilities"
        return 0
    fi

    # /help
    if [[ "$input" =~ ^/help$ ]]; then
        echo -e "${INFO_COLOR}Commands:${RESET}"
        echo "  /snip <name>   Expand a snippet into a prompt"
        echo "  /file <path>   Attach a file's content to the prompt"
        echo "  /paste         Paste clipboard content into the prompt"
        echo "  /snips         List available snippets"
        echo "  /clear         Clear conversation history"
        echo "  /help          Show this help"
        echo ""
        echo "  You can chain: /snip issue  then  /file lib/foo.dart  then  /paste"
        echo "  Then type your question and press enter (blank line to send)"
        return 0
    fi

    return 1
}

# ─── Main loop ───────────────────────────────────────────────────────────────
echo "─────────────────────────────────────────────"
echo "  Ollama Chat  |  $MODEL"
echo "  History: $MAX_HISTORY messages"
echo "  Multiline: type multiple lines, end with blank line"
echo "  Commands:  /help"
echo "  Quit:      exit, quit, q"
echo "─────────────────────────────────────────────"
echo ""

while true; do
    INPUT=$(read_multiline) || break

    # Check for exit
    if [[ "$INPUT" =~ ^(exit|quit|q)$ ]]; then
        echo "Bye."
        break
    fi

    [ -z "$INPUT" ] && continue

    # Process as command or normal message
    FINAL_PROMPT=""
    if process_command "$INPUT"; then
        # It was a command — now wait for the actual question
        echo -e "${INFO_COLOR}Ready. Type your question (or /file, /paste to add context). Blank line to send.${RESET}"
        EXTRA=$(read_multiline) || break
        if [ -n "$EXTRA" ]; then
            FINAL_PROMPT="${FINAL_PROMPT}

${EXTRA}"
        fi
    else
        FINAL_PROMPT="$INPUT"
    fi

    [ -z "$FINAL_PROMPT" ] && continue

    add_message "user" "$FINAL_PROMPT"
    send_request "$FINAL_PROMPT"
    echo ""
done
