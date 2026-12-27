#!/bin/bash
set -e
cd /home/steam/pz-dedicated

SERVERNAME="${SERVERNAME:-servertest}"
MEMORY="${MEMORY:-4096m}"
INI="/home/steam/Zomboid/Server/${SERVERNAME}.ini"

sed -i "s/-Xmx[0-9]*[mMgG]/-Xmx${MEMORY}/" ProjectZomboid64.json

set_ini() {
  [ -f "$INI" ] && [ -n "$2" ] && sed -i "s|^$1=.*|$1=$2|" "$INI" || true
}

set_ini Password "$PASSWORD"
set_ini PublicName "$DISPLAYNAME"
set_ini Public "$PUBLIC"

args=(-servername "$SERVERNAME")
[ -n "$ADMINUSERNAME" ] && args+=(-adminusername "$ADMINUSERNAME")
[ -n "$ADMINPASSWORD" ] && args+=(-adminpassword "$ADMINPASSWORD")

echo "Starting Project Zomboid server '$SERVERNAME' with $MEMORY RAM"
exec ./start-server.sh "${args[@]}"