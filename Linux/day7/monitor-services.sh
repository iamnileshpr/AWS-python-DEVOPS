#!/bin/bash

for SERVICE in nginx docker jenkins; do

    if systemctl is-active --quiet "$SERVICE"; then
        echo "$SERVICE: RUNNING"
    else
        echo "$SERVICE: NOT ACTIVE"
    fi

done
