#!/bin/bash
aws s3 ls --no-sign-request s3://noaa-wod-pds/ --recursive --human-readable --summarize
aws s3api put-bucket-lifecycle-configuration --bucket iode-wod-backup --lifecycle-configuration file://lifecycle.json
aws s3 sync --no-sign-request s3://noaa-wod-pds/ ./wod_mirror
aws s3 sync ./wod_mirror s3://iode-wod-backup/
