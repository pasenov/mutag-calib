#!/bin/bash
# Runs inside the PocketCoffea singularity image on the condor worker.
set -e

WORKDIR=/afs/cern.ch/work/p/pasenov/mutag-calib/mutag-calib/pt_reweighting
cd "$WORKDIR"

rm -f output_all.coffea
merge-outputs -m 40 -o output_all.coffea -f output_*.coffea
ls -lh output_all.coffea
