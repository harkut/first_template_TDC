#!/usr/bin/python3
#coding: utf-8

import os
import sys
import json

##############################################################################
# Здесь параметры
##############################################################################

time_sim = 15 #[us]
ref_freq = 2 #[MHz]
ref_period = 1e6 / ref_freq #[ps]
div_freq = 2 #[MHz]
div_period = 1e6 / div_freq #[ps]
div_delay = 5000 + (3*ref_period)/4 #[ps]
div_count = 20 #[count]
div_jitter_sko = 100 #[ps]

test = {
  "time_sim":time_sim,
  "ref_period":ref_period,
  "ref_duty":ref_period/2,
  "div_period":div_period,
  "div_delay":div_delay,
  "div_count":div_count,
  "div_jitter_sko":div_jitter_sko
}


cfgdb = {"test":test}

##############################################################################
# Здесь печать
##############################################################################
if __name__ == "__main__":
  print (json.dumps(cfgdb,indent=2))
