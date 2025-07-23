# Timestomping: comparing $STANDARD_INFORMATION and $FILE_NAME (2025-07-23)

MFTECmd.exe -f '$MFT' --csv C:\out --csvf mft.csv
# then compare the Created0x10 (SI) and Created0x30 (FN) columns per record
