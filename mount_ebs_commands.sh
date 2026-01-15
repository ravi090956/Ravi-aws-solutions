
# Mount EBS volume commands

# 1. Check volume state
sudo file -s /dev/xvdb

# 2. Format the volume (only for unformatted volumes)
sudo mkfs -t ext4 /dev/xvdb

# 3. Create mount directory
sudo mkdir /data

# 4. Mount the volume
sudo mount /dev/xvdb /data

# 5. Verify
df -h

# 6. Get UUID for fstab
sudo blkid /dev/xvdb

# 7. Edit fstab (manual step, add the UUID line)
sudo nano /etc/fstab

# Example fstab entry:
# UUID=xxxx-xxxx   /data   ext4   defaults,nofail   0   2

# 8. Test fstab
sudo mount -a
