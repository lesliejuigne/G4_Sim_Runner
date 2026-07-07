#!/bin/bash

TASK_ID=$1
JOB_ID=$2
TASK_MAX=$3
JOB_NAME=$4
PARTITION=$5
MACRO_PATH=$6
OUT_PREFIX=$7
BIAS=$8

# --- Paths ---
BASE_DIR="/disk/data1/lze/ljuign/run7_g4sim_v11"
BUILD_DIR="/disk/data1/lze/ljuign/run7_g4sim_v11/code/G4TesseractSim/build"
CONTAINER="/disk/data1/lze/ljuign/appbuilder/tes-base.sif"

TESSERACT_EXE="$BUILD_DIR/TesseractSim"
G4DATA_HOST="/opt/conda/envs/TESinstall/share/Geant4/data"

# --- Flexible Macro + Output selection ---
# This assumes your macro path in the config is relative to $BUILD_DIR/macros/
MACRO_FILE="$BUILD_DIR/macros/$MACRO_PATH"

# All flexible outputs go to a shared flexible directory (or customize as you like)
OUT_DIR="$BASE_DIR/sims/base"
OUTPUT_FILE="$OUT_DIR/${OUT_PREFIX}_${TASK_ID}_b${BIAS}.root"

mkdir -p "$OUT_DIR"

# --- Run inside container ---
/cvmfs/oasis.opensciencegrid.org/mis/singularity/current/bin/apptainer exec \
    --bind /disk \
    $CONTAINER bash -c "
        export G4ENSDFSTATEDATA=$G4DATA_HOST/ENSDFSTATE3.0
        export G4LEDATA=$G4DATA_HOST/EMLOW8.6.1
        export G4NEUTRONHPDATA=$G4DATA_HOST/NDL4.7.1
        export G4RADIOACTIVEDATA=$G4DATA_HOST/RadioactiveDecay6.1.2
        export G4PIIDATA=$G4DATA_HOST/PII1.3
        export G4SAIDDATA=$G4DATA_HOST/SAIDDATA2.0
        export G4PARTICLEXSDATA=$G4DATA_HOST/PARTICLEXS4.1
        export G4INCLDATA=$G4DATA_HOST/INCL1.2
        export G4ABLADATA=$G4DATA_HOST/ABLA3.3
        export G4LEVELGAMMADATA=$G4DATA_HOST/PhotonEvaporation6.1
        export G4REALSURFACEDATA=$G4DATA_HOST/RealSurface2.2

        source $BUILD_DIR/../install/bin/TesseractSimEnv.sh

        echo '=== Running task $TASK_ID ==='
        echo 'Macro:  $MACRO_FILE'
        echo 'Output: $OUTPUT_FILE'
        $TESSERACT_EXE -m '$MACRO_FILE' -b $BIAS -o '$OUTPUT_FILE'
    "