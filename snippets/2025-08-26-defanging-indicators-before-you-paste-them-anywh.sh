# Defanging indicators before you paste them anywhere (2025-08-26)

sed -E 's#https?:#hxxp:#g; s#([[:alnum:]-]+)\.([a-z]{2,})#\1[.]\2#g' iocs.txt
