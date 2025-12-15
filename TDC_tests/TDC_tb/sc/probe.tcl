
# This is the NC-SIM(R) probe command file
# used in the AMS-ADE integration.


#
# Database settings
#
database -open ams_database -into psf -default

#
# Probe settings
#
#probe -create -emptyok -database ams_database -all -depth all -noaicms {sram_dyn_test}
probe -create -emptyok -database ams_database -all -depth all
#probe -create -emptyok -database ams_database -all cds_globals

