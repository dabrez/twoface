#!/usr/bin/env bash

CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/twoface/config"

PERSONAL_NAME="Alex Brezny"
PERSONAL_EMAIL="alexbrezny@gmail.com"
SCHOOL_NAME="Alexander Joseph Brezny"
SCHOOL_EMAIL="abrezny@ucsc.edu"

if [[ -f "$CONFIG_FILE" ]]; then
  # shellcheck source=/dev/null
  source "$CONFIG_FILE"
fi

current_email() {
  git config --global user.email
}

cmd_status() {
  local email
  email=$(current_email)
  case "$email" in
    "$PERSONAL_EMAIL") echo "personal (GitHub) — $PERSONAL_NAME <$PERSONAL_EMAIL>" ;;
    "$SCHOOL_EMAIL")   echo "school (UCSC GitLab) — $SCHOOL_NAME <$SCHOOL_EMAIL>" ;;
    *)                 echo "unknown — $email" ;;
  esac
}

cmd_setup() {
  echo "Configure twoface profiles (press Enter to keep current value)"
  echo ""

  read -rp "Personal name  [$PERSONAL_NAME]: " input
  PERSONAL_NAME="${input:-$PERSONAL_NAME}"

  read -rp "Personal email [$PERSONAL_EMAIL]: " input
  PERSONAL_EMAIL="${input:-$PERSONAL_EMAIL}"

  echo ""

  read -rp "School name    [$SCHOOL_NAME]: " input
  SCHOOL_NAME="${input:-$SCHOOL_NAME}"

  read -rp "School email   [$SCHOOL_EMAIL]: " input
  SCHOOL_EMAIL="${input:-$SCHOOL_EMAIL}"

  mkdir -p "$(dirname "$CONFIG_FILE")"
  cat > "$CONFIG_FILE" <<EOF
PERSONAL_NAME="$PERSONAL_NAME"
PERSONAL_EMAIL="$PERSONAL_EMAIL"
SCHOOL_NAME="$SCHOOL_NAME"
SCHOOL_EMAIL="$SCHOOL_EMAIL"
EOF

  echo ""
  echo "Saved to $CONFIG_FILE"
}

cmd_use() {
  case "$1" in
    personal|github)
      git config --global user.name  "$PERSONAL_NAME"
      git config --global user.email "$PERSONAL_EMAIL"
      echo "Switched to personal (GitHub) — $PERSONAL_NAME <$PERSONAL_EMAIL>"
      ;;
    school|ucsc|gitlab)
      git config --global user.name  "$SCHOOL_NAME"
      git config --global user.email "$SCHOOL_EMAIL"
      echo "Switched to school (UCSC GitLab) — $SCHOOL_NAME <$SCHOOL_EMAIL>"
      ;;
    *)
      echo "Unknown profile: $1"
      echo "Available: personal, school"
      exit 1
      ;;
  esac
}

case "${1:-status}" in
  status)       cmd_status ;;
  setup)        cmd_setup ;;
  personal|github|school|ucsc|gitlab) cmd_use "$1" ;;
  *)
    echo "Usage: tf [personal|school|status|setup]"
    echo ""
    echo "  tf personal   Switch to GitHub (Alex Brezny)"
    echo "  tf school     Switch to UCSC GitLab (Alexander Joseph Brezny)"
    echo "  tf status     Show current profile (default)"
    echo "  tf setup      Configure profile names and emails"
    exit 1
    ;;
esac
