#!/bin/bash

if [ -f ".env" ]; then
    echo "Configuration file found"
else
    echo "ERROR: Configuration missing"
fi
