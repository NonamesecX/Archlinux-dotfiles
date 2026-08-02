#!/bin/bash

# Displays the current NVIDIA GPU utilization.
# Requires the proprietary NVIDIA drivers and the `nvidia-smi` utility.


GPU=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits)

echo "$GPU%"
