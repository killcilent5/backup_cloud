# backup_cloud

The **backup_cloud** project handles **Proxmox backup + offsite sync**.

It covers two main parts:

1. **pbs-local-backup** – Proxmox Backup Server (PBS) backing up to local NAS and ZFS.
2. **pbs-cloud-sync-oci** – syncing those backups to **Oracle Cloud (OCI) object storage**, with optional encryption. ( Processing)

The idea is:

- Proxmox VMs/CTs → backed up to **PBS datastore** on your local NAS
- NAS datastore → synced/archived to **OCI** using `rclone` and/or `restic`
-keep **fast local restore** + **offsite copy** in case of disaster.

---

## 1. High-Level Flow

```text
Proxmox node(s)
   ↓ (backup jobs)
Proxmox Backup Server (PBS)
   ↓ (datastore on NAS: /backup/pbs)
Local storage (ZFS mirror / NFS share)
   ↓ (rclone / restic)
Oracle Cloud (OCI) Object Storage (encrypted)
