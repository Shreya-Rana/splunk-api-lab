#!/bin/bash
APP="$1"
REPO_DIR=/opt/splunk-configs/splunk-api-lab
SPLUNK_HOME=/opt/splunk

cd "$REPO_DIR" || exit 1
OLD=$(git rev-parse HEAD)
git pull -q
NEW=$(git rev-parse HEAD)

if [ "$OLD" != "$NEW" ] || [ ! -d "$SPLUNK_HOME/etc/apps/$APP" ]; then
    rsync -a --delete "$REPO_DIR/splunk_apps/$APP/" "$SPLUNK_HOME/etc/apps/$APP/"
    "$SPLUNK_HOME/bin/splunk" restart
    echo "$(date) deployed $APP at $NEW" >> /opt/splunk-configs/deploy.log
fi
