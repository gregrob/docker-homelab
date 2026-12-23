#!/bin/bash
# docker-env.sh (container level)

# =============================================================================
# ENVIRONMENT VARIABLES & SECRETS
# =============================================================================
load_container_env() {
    echo "----------------------------------------------"
    echo "Setting up SPECIFIC environment for docker ..."
    echo "----------------------------------------------"

    export_secret ENV_AUTHENTIK_POSTGRES_USER "apps/authentik/authentik-postgres-user.secret.age"
    export_secret ENV_AUTHENTIK_POSTGRES_PASSWORD "apps/authentik/authentik-postgres-password.secret.age"

    export_secret ENV_AUTHENTIK_SECRET_KEY "apps/authentik/authentik-secret-key.secret.age"

    export_secret ENV_AUTHENTIK_EMAIL_USERNAME "apps/authentik/authentik-email-username.secret.age"
    export_secret ENV_AUTHENTIK_EMAIL_PASSWORD "apps/authentik/authentik-email-password.secret.age"
    export_secret ENV_AUTHENTIK_EMAIL_FROM "apps/authentik/authentik-email-from.secret.age"

    echo "--------------------------------------------------"
    echo "Setting up environment with container versions ..."
    echo "--------------------------------------------------" 

    export_var ENV_POSTGRES_VERSION "18.7-alpine3.25"
    
    export_var ENV_ALPINE_VERSION "3.25.1"

    export_var ENV_AUTHENTIK_VERSION "2026.11.1"

    echo ""
}

# =============================================================================
# Bootstrap & Execution (shared docker_env_bootstrap)
# =============================================================================
CONTAINER_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
source "$CONTAINER_DIR/../docker-config.sh"
source "$DOCKER_HOMELAB_SCRIPTS_DIR/docker-env-bootstrap.sh"
docker_env_bootstrap "${BASH_SOURCE[0]}" "${0}" "$CONTAINER_DIR/.." false load_container_env
