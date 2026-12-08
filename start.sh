#! /bin/sh

# Errors and unset variables fail
set -eu

# Check to make sure all required environment variables are set
: "${ENTRY_PORT:?Required env variable ENTRY_PORT is missing}"
: "${ENTRY_STREAM_IDLE_TIMEOUT_S:?Required env variable ENTRY_STREAM_IDLE_TIMEOUT_S is missing}"
: "${AUTH_PING_PATH:?Required env variable AUTH_PING_PATH is missing}"
: "${AUTH_SESSION_IS_VALID_PATH:?Required env variable AUTH_SESSION_IS_VALID_PATH is missing}"
: "${AUTH_SERVICE_LOGIN_PATH:?Required env variable AUTH_SERVICE_LOGIN_PATH is missing}"
: "${AUTH_SERVICE_LOGOUT_PATH:?Required env variable AUTH_SERVICE_LOGOUT_PATH is missing}"

: "${AUTH_SERVICE_CONTEXT_PATH:?Required env variable AUTH_SERVICE_CONTEXT_PATH is missing}"
: "${AUTH_SERVICE_HOSTNAME:?Required env variable AUTH_SERVICE_HOSTNAME is missing}"
: "${AUTH_SERVICE_PORT:?Required env variable AUTH_SERVICE_PORT is missing}"
: "${AUTH_SERVICE_HEALTH_INTERVAL:?Required env variable AUTH_SERVICE_HEALTH_INTERVAL is missing}"
: "${AUTH_SERVICE_SESSION_TOKEN_HEADER_KEY:?Required env variable AUTH_SERVICE_SESSION_TOKEN_HEADER_KEY is missing}"
: "${AUTH_SERVICE_HEALTH_METHOD:?Required env variable AUTH_SERVICE_HEALTH_METHOD is missing}"
: "${AUTH_SERVICE_TIMEOUT_S:?Required env variable AUTH_SERVICE_TIMEOUT_S is missing}"
: "${EXTAUTHZ_SERVICE_HOSTNAME:?Required env variable EXTAUTHZ_SERVICE_HOSTNAME is missing}"
: "${EXTAUTHZ_SERVICE_PORT:?Required env variable EXTAUTHZ_SERVICE_PORT is missing}"
: "${EXTAUTHZ_SERVICE_HEALTH_INTERVAL:?Required env variable EXTAUTHZ_SERVICE_HEALTH_INTERVAL is missing}"
: "${EXTAUTHZ_SERVICE_HEALTH_METHOD:?Required env variable EXTAUTHZ_SERVICE_HEALTH_METHOD is missing}"
: "${USER_SERVICE_REGISTER_CONTEXT:?Required env variable USER_SERVICE_REGISTER_CONTEXT is missing}"

: "${USER_SERVICE_CONTEXT_PATH:?Required env variable USER_SERVICE_CONTEXT_PATH is missing}"
: "${USER_SERVICE_HOSTNAME:?Required env variable USER_SERVICE_HOSTNAME is missing}"
: "${USER_SERVICE_PORT:?Required env variable USER_SERVICE_PORT is missing}"
: "${USER_SERVICE_REGISTER_PATH:?Required env variable USER_SERVICE_REGISTER_PATH is missing}"
: "${USER_SERVICE_HEALTH_INTERVAL:?Required env variable USER_SERVICE_HEALTH_INTERVAL is missing}"
: "${USER_SERVICE_HEALTH_METHOD:?Required env variable USER_SERVICE_HEALTH_METHOD is missing}"
: "${USER_SERVICE_TIMEOUT_S:?Required env variable USER_SERVICE_TIMEOUT_S is missing}"

: "${GAME_SERVICE_CONTEXT_PATH:?Required env variable GAME_SERVICE_CONTEXT_PATH is missing}"
: "${GAME_SERVICE_HOSTNAME:?Required env variable GAME_SERVICE_HOSTNAME is missing}"
: "${GAME_SERVICE_PORT:?Required env variable GAME_SERVICE_PORT is missing}"
: "${GAME_SERVICE_HEALTH_INTERVAL:?Required env variable GAME_SERVICE_HEALTH_INTERVAL is missing}"
: "${GAME_SERVICE_HEALTH_METHOD:?Required env variable GAME_SERVICE_HEALTH_METHOD is missing}"
: "${GAME_SERVICE_TIMEOUT_S:?Required env variable GAME_SERVICE_TIMEOUT_S is missing}"

: "${COMPETITION_SERVICE_CONTEXT_PATH:?Required env variable COMPETITION_SERVICE_CONTEXT_PATH is missing}"
: "${COMPETITION_SERVICE_HOSTNAME:?Required env variable COMPETITION_SERVICE_HOSTNAME is missing}"
: "${COMPETITION_SERVICE_PORT:?Required env variable COMPETITION_SERVICE_PORT is missing}"
: "${COMPETITION_SERVICE_HEALTH_INTERVAL:?Required env variable COMPETITION_SERVICE_HEALTH_INTERVAL is missing}"
: "${COMPETITION_SERVICE_HEALTH_METHOD:?Required env variable COMPETITION_SERVICE_HEALTH_METHOD is missing}"
: "${COMPETITION_SERVICE_TIMEOUT_S:?Required env variable COMPETITION_SERVICE_TIMEOUT_S is missing}"

# Remove the defualt config
rm -f /etc/envoy/envoy.yaml

# Inject environment variables into our new config
envsubst '\
    ${ENTRY_PORT} \
    ${ENTRY_STREAM_IDLE_TIMEOUT_S} \
    ${AUTH_PING_PATH} \
    ${AUTH_SESSION_IS_VALID_PATH} \
    ${AUTH_SERVICE_CONTEXT_PATH} \
    ${AUTH_SERVICE_HOSTNAME} \
    ${AUTH_SERVICE_PORT} \
    ${AUTH_SERVICE_LOGIN_PATH} \
    ${AUTH_SERVICE_LOGOUT_PATH} \
    ${AUTH_SERVICE_HEALTH_INTERVAL} \
    ${AUTH_SERVICE_SESSION_TOKEN_HEADER_KEY} \
    ${AUTH_SERVICE_HEALTH_METHOD} \
    ${AUTH_SERVICE_TIMEOUT_S} \
    ${EXTAUTHZ_SERVICE_HOSTNAME} \
    ${EXTAUTHZ_SERVICE_PORT} \
    ${EXTAUTHZ_SERVICE_HEALTH_INTERVAL} \
    ${EXTAUTHZ_SERVICE_HEALTH_METHOD} \
    ${USER_SERVICE_REGISTER_CONTEXT} \
    ${USER_SERVICE_CONTEXT_PATH} \
    ${USER_SERVICE_HOSTNAME} \
    ${USER_SERVICE_PORT} \
    ${USER_SERVICE_REGISTER_PATH} \
    ${USER_SERVICE_HEALTH_INTERVAL} \
    ${USER_SERVICE_HEALTH_METHOD} \
    ${USER_SERVICE_TIMEOUT_S} \
    ${GAME_SERVICE_CONTEXT_PATH} \
    ${GAME_SERVICE_HOSTNAME} \
    ${GAME_SERVICE_PORT} \
    ${GAME_SERVICE_HEALTH_INTERVAL} \
    ${GAME_SERVICE_HEALTH_METHOD} \
    ${GAME_SERVICE_TIMEOUT_S} \
    ${COMPETITION_SERVICE_CONTEXT_PATH} \
    ${COMPETITION_SERVICE_HOSTNAME} \
    ${COMPETITION_SERVICE_PORT} \
    ${COMPETITION_SERVICE_HEALTH_INTERVAL} \
    ${COMPETITION_SERVICE_HEALTH_METHOD} \
    ${COMPETITION_SERVICE_TIMEOUT_S}' \
    < /envoy.yaml.template > /etc/envoy/envoy.yaml

# Make sure the config readable
chmod +r /etc/envoy/envoy.yaml

# Start envoy
exec /usr/local/bin/envoy -c /etc/envoy/envoy.yaml
