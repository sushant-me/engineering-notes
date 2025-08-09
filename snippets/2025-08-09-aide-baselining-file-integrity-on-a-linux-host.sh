# AIDE: baselining file integrity on a Linux host (2025-08-09)

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
aide --check
