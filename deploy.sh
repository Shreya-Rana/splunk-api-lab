#!/bin/bash
APP="$1"
DEST="${2:-apps}"   # apps = runs on the HF, deployment-apps = DS sends to UF/IUF
REPO_DIR=/opt/splunk-configs/splunk-api-lab
SPLUNK_HOME=/opt/splunk

cd "$REPO_DIR" || exit 1
git pull -q || exit 1
[ -n "$APP" ] && [ -d "splunk_apps/$APP" ] || { echo "usage: $0 <app> [deployment-apps]"; exit 1; }

CHANGED=$(rsync -rlpc --delete --exclude='local/' -i "splunk_apps/$APP/" "$SPLUNK_HOME/etc/$DEST/$APP/")
if [ -n "$CHANGED" ]; then
    "$SPLUNK_HOME/bin/splunk" restart
    echo "$(date) deployed $APP to $DEST at $(git rev-parse --short HEAD)" >> /opt/splunk-configs/deploy.log
fi
