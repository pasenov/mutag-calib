#!/bin/bash
# Runs inside the PocketCoffea singularity image on the condor worker.
set -e

WORKDIR=/afs/cern.ch/work/p/pasenov/mutag-calib/mutag-calib
cd "$WORKDIR"

# Avoids the .rnd write error seen earlier in the container.
export RANDFILE="$TMPDIR/.rnd"
# mutag_calib is not installed in the image; import it from the repo.
export PYTHONPATH="$WORKDIR${PYTHONPATH:+:$PYTHONPATH}"

pocket-coffea run \
    --cfg mutag_calib/configs/pt_reweighting/ptreweighting_run3.py \
    -o pt_reweighting \
    -e dask@lxplus \
    -ro mutag_calib/configs/params/run_options.yaml \
    --process-separately
