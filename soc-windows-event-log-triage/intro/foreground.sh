#!/bin/bash
echo "Setting up your lab environment (installing tools)..."
while [ ! -f /tmp/.lab-ready ]; do sleep 1; done
echo "Ready! Start with Step 1."
