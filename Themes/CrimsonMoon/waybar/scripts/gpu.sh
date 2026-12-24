#!/bin/bash

GPU=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits)

echo "$GPU%"
