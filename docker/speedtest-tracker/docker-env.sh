#!/bin/bash
# docker-env.sh (container level)

# =============================================================================
# ENVIRONMENT VARIABLES & SECRETS
# =============================================================================
load_container_env() {
    echo "----------------------------------------------"
    echo "Setting up SPECIFIC environment for docker ..."
    echo "----------------------------------------------"

    export_secret ENV_SPEEDTEST_TRACKER_APP_KEY "apps/speedtest-tracker/speedtest-tracker-app-key.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_ADMIN_NAME "apps/speedtest-tracker/speedtest-tracker-admin-name.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_ADMIN_EMAIL "apps/speedtest-tracker/speedtest-tracker-admin-email.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_ADMIN_PASSWORD "apps/speedtest-tracker/speedtest-tracker-admin-password.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_MAIL_USERNAME "apps/speedtest-tracker/speedtest-tracker-mail-username.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_MAIL_PASSWORD "apps/speedtest-tracker/speedtest-tracker-mail-password.secret.age"
    export_secret ENV_SPEEDTEST_TRACKER_MAIL_FROM_ADDRESS "apps/speedtest-tracker/speedtest-tracker-mail-from-address.secret.age"

    #export_var ENV_SPEEDTEST_TRACKER_VERSION "1.15.0"
    #export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.0-ls171"
    #export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.0-ls173"
    #export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.0-ls174"
    #export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.1-ls177"
    #export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.1-ls183"
    export_var ENV_SPEEDTEST_TRACKER_VERSION "v1.15.3-ls187"

    echo ""
}

# =============================================================================
# Bootstrap & Execution (shared docker_env_bootstrap)
# =============================================================================
CONTAINER_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
source "$CONTAINER_DIR/../docker-config.sh"
source "$DOCKER_HOMELAB_SCRIPTS_DIR/docker-env-bootstrap.sh"
docker_env_bootstrap "${BASH_SOURCE[0]}" "${0}" "$CONTAINER_DIR/.." false load_container_env
