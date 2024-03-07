
#!/bin/bash
export RESTIC_PASSWORD="CHANGEME"
export RESTIC_REPOSITORY="s3:https://<ns>.compat.objectstorage.<region>.oraclecloud.com/my-bucket/pbs"
restic init || true
restic backup /backup/pbs
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 3 --prune
