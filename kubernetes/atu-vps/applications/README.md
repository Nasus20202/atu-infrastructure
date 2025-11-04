# Kubernetes Applications

## Backups

Application data is backed up using Velero to an AWS S3 bucket. Backups are scheduled to run daily and are retained for 7 days.

Velero UI is available [here](https://velero.mgmt.atu.nieruchomosci.pl/).

To access the backups, use the Velero CLI or kopia commands to restore data from the S3 bucket.

```sh
AWS_S3_BUCKET_NAME="atu-vps-velero-backup"
AWS_ACCESS_KEY_ID="your-access-key"
AWS_SECRET_ACCESS_KEY="your-secret-key"
AWS_REGION="eu-central-1"
REPO_PASSWORD=$(kubectl get secret -n velero velero-repo-credentials -o jsonpath="{.data.repository-password}" | base64 -d)

# Adjust prefix as needed for different applications
kopia repository connect s3 \
  --bucket=$AWS_S3_BUCKET_NAME \
  --prefix=kopia/ekartoteka/ \
  --access-key=$AWS_ACCESS_KEY_ID \
  --secret-access-key=$AWS_SECRET_ACCESS_KEY \
  --region=$AWS_REGION \
  --password=$REPO_PASSWORD

# List snapshots & download data locally
kopia snapshot list --all
kopia restore <snapshot-id> /path/to/restore/
```

## Restoring from Backup

To restore an application from backup using Velero, use the following command:

```sh
# List available backups & restore from a specific backup
velero backup get
velero restore create --from-backup <backup-name>
```
