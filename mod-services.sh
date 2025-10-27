#!/bin/bash
vim -es -c '$a | # ======= START TEST BLOCK =======' -c '$a | # TEST ENTRY: temporal - 2025-05-28' -c '$a | # ======= END TEST BLOCK =======' -c 'wq' /etc/apache2/apache2.conf
systemctl restart apache2
