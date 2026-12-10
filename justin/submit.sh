#!/bin/bash
# Lanza el workflow de justIN (en dunegpvm, tras justin get-token).
#
#   submit.sh <mc|data> <N> <INPUT_TAR_DIR_LOCAL> [nevents]
#
# N es el número de trabajos: ceil(ficheros de la lista / FILES_PER_JOB).
#
# justIN escribe en /pnfs/dune/scratch/users/$USER/fnal/<workflow>/<stage>/<lote>/: el destino
# es .../users/$USER y "fnal/<workflow>/<stage>" lo añade él (workflows 23119 y 23295); al acabar, collect.sh <workflow> la mueve a pdsp/<mode>/<AAAAMMDD>/ (fecha de
# lanzamiento). Este script apunta "<workflow> <mode> <fecha>" en workflows.txt.
# Variables opcionales: IMAGE (--image, hace falta SL7 para dunesw v09), SITES (sitios de justIN
# separados por comas, un --site por cada uno: los ficheros se leen por xrootd desde FNAL y lejos
# de allí la lectura domina el tiempo; workflow 23322), LIST (lista dentro de pdsp_runtime/lists;
# por defecto filelist_<mode>.txt), FILES_PER_JOB (ficheros por trabajo, 1 por defecto; subir
# WALL_SECONDS en proporción: hasta ~40 min por fichero de MC lejos de FNAL), RSS_MIB (8000 por
# defecto: VmHWM máxima 6,96 GB en FermiGrid, workflow 23390),
# WALL_SECONDS, FCL_TAG (variante del fcl, p. ej. 1GeV), BEAM_MOM (momento nominal en GeV para el NominalBeamMom del fcl; si la lista lleva
# <N>GeV en el nombre, se toma de ahí y tienen que coincidir; si no lo lleva, obligatorio), DRYRUN=1 (solo imprime el comando).
set -eu
[[ $# -lt 3 ]] && { sed -n '2,17p' "$0"; exit 1; }
MODE=$1; N=$2; TARDIR=$3; NEV=${4:--1}
[[ "$MODE" == mc || "$MODE" == data ]] || { echo "ERROR: mode tiene que ser mc o data"; exit 1; }

HERE="$(cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
DATE=$(date +%Y%m%d)
WFFILE=$(mktemp)
DEST="https://fndcadoor.fnal.gov:2880/dune/scratch/users/$USER"

# momento nominal: del nombre de la lista (filelist_mc_7GeV_v1.txt -> 7) si no se da; si se dan los dos, iguales
LISTMOM=$(sed -n 's/.*_\([0-9][0-9]*\)GeV_.*/\1/p' <<< "${LIST:-}")
if [[ -n "$LISTMOM" && -n "${BEAM_MOM:-}" ]] && ! awk -v a="$LISTMOM" -v b="$BEAM_MOM" 'BEGIN{exit !(a == b)}'; then
    echo "ERROR: BEAM_MOM=$BEAM_MOM y la lista $LIST ($LISTMOM GeV) no coinciden"; exit 1
fi
BEAM_MOM=${BEAM_MOM:-$LISTMOM}
# sin <N>GeV en el nombre (p. ej. retry_<wf>.txt) hay que darlo: si no, saldría el 6.0 del fcl sin avisar
[[ -n "$BEAM_MOM" ]] || { echo "ERROR: la lista no lleva <N>GeV en el nombre: dar BEAM_MOM=<GeV>"; exit 1; }
echo "Momento nominal del haz: $BEAM_MOM GeV"

CMD=(justin simple-workflow
     --description "pdsp minitree $MODE ${BEAM_MOM:+${BEAM_MOM}GeV }$DATE"
     --monte-carlo "$N"
     --jobscript "$HERE/pdsp_minitree.jobscript"
     --rss-mib "${RSS_MIB:-8000}"
     --wall-seconds "${WALL_SECONDS:-14400}"
     --env MODE="$MODE"
     --env NEVENTS="$NEV"
     --env INPUT_TAR_DIR_LOCAL="$TARDIR"
     --scope usertests
     --output-pattern "minitree_*.root:$DEST"
     --output-pattern "stats_*.txt:$DEST"
     --workflow-id-file "$WFFILE")
[[ -n "${LIST:-}" ]] && CMD+=(--env LIST="$LIST")
[[ -n "$BEAM_MOM" ]] && CMD+=(--env BEAM_MOM="$BEAM_MOM")
[[ -n "${FCL_TAG:-}" ]] && CMD+=(--env FCL_TAG="$FCL_TAG")
[[ -n "${FILES_PER_JOB:-}" ]] && CMD+=(--env FILES_PER_JOB="$FILES_PER_JOB")
[[ -n "${IMAGE:-}" ]] && CMD+=(--image "$IMAGE")
if [[ -n "${SITES:-}" ]]; then
    IFS=',' read -r -a site_list <<< "$SITES"
    for s in "${site_list[@]}"; do CMD+=(--site "$s"); done
fi

printf '%q ' "${CMD[@]}"; echo
[[ -n "${DRYRUN:-}" ]] && { rm -f "$WFFILE"; exit 0; }
"${CMD[@]}"

WF=$(tr -dc '0-9' < "$WFFILE"); rm -f "$WFFILE"
if [[ -n "$WF" ]]; then
    echo "$WF $MODE $DATE" >> "$HERE/workflows.txt"
    echo "Workflow $WF -> al acabar: $HERE/collect.sh $WF"
else
    echo "AVISO: no he podido leer el número de workflow; apúntalo a mano en $HERE/workflows.txt como '<workflow> $MODE $DATE'"
fi
