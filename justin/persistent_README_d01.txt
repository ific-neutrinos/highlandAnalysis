Proyecto dunesw_v09_56_00d01_claude
===================================

Minitrees de ProtoDUNE-SP (módulo CreateHighlandMiniTree de protoduneana/highlandAnalysis) producidos en
justIN (US_FNAL-FermiGrid) para los análisis de producción de K+ de highlandPD (secondaryKaonProductionXS).
Muestras privadas: no están en SAM/Rucio. Copia maestra: aquí; el scratch se purga.

Código (tag dunesw_v09_56_00d01 en los tres repos)
  highland          50e0989
  highlandPD        5d7f3f9
  highlandAnalysis  5cf5a24   (módulo y fcl; el 1-dic, 99c79c6: submit.sh toma BEAM_MOM del nombre de la lista;
                               el fcl fijaba NominalBeamMom = 6.0)
  dunesw v09_56_00d00, e20:prof

Organización
  minitrees/<mc|data>/<momento>/<dataset>/minitrees/   minitree_*.root  (uno por fichero de entrada)
  minitrees/<mc|data>/<momento>/<dataset>/stats/       stats_*.txt      (eventos, tiempo, memoria por trabajo)
  microtrees/<análisis>/<mc|data>/<momento>/<dataset>/ salidas de highland (xs_*.root, ...), si se guardan

MC (Prod4a)
  dataset  definición de SAM                                            workflow  tarball  minitrees
  6GeV/v1_00  PDSPProd4a_MC_6GeV_gen_datadriven_reco1_sce_datadriven_v1_00  23527  0808ff92   7.307
  6GeV/v1_01  ..._v1_01                                                     23534  0808ff92   4.889
  6GeV/v1_02  ..._v1_02                                                     23535  0808ff92   1.789
  6GeV/v1_03  ..._v1_03                                                     23536  0808ff92  11.626
  6GeV/v1_04  ..._v1_04                                                     23537  0808ff92   6.165
  6GeV/v1_05  ..._v1_05                                                     23538  0808ff92   4.870
  6GeV/v1_06  ..._v1_06                                                     23551  0808ff92  11.612
  6GeV/v1_07  ..._v1_07                                                     23552  0808ff92   6.984
  6GeV/v1_08  ..._v1_08                                                     23562  0808ff92   5.835
  6GeV/v1_09  ..._v1_09                                                     23563  0808ff92   9.469
  7GeV/v1     PDSPProd4a_MC_7GeV_reco1_sce_datadriven_v1                    23620  (1-dic)   27.284
  3GeV/v1_00  PDSPProd4a_MC_3GeV_reco1_sce_datadriven_v1_00                 23698  (1-dic)   10.350
  3GeV/v1_01  ..._v1_01                                                     23719  (1-dic)   10.186
  3GeV/v1_02  ..._v1_02                                                     23728  e47fe8b1  10.259
  Uso en el análisis: 6 GeV v1_00-v1_05 = MC (366.460 eventos); v1_06-v1_09 = pseudo-datos (339.000 eventos).

Datos (reco2 v09_30_00)
  dataset          origen                                                   workflow  tarball  minitrees  eventos
  6GeV/runset_v0   miagarc_protodune-sp_runset_6GeV_reco2_v09_30_00_v0     23725  e47fe8b1   9.529  1.275.376
  7GeV/runset_v0   miagarc_protodune-sp_runset_7GeV_reco2_v09_30_00_v0     23733  e47fe8b1   4.841    534.714
  3GeV/<por decidir>  runs 5777 5778 5779 5780 5783 5784 5785 5786 5788 5791 5792 5794 5796 5797
                   (sin definición: protodune-sp_runset_<run>_reco2_v09_30_00_v0 run a run)
                                                                            23759  e47fe8b1   6.961
  Listas de entrada: lists/filelist_data_{3,6,7}GeV_runs.txt del tarball. Ficheros que faltan respecto a las
  definiciones (~2 % en 6 GeV): virtuales en SAM, perdidos; no se persiguen.

Tarballs (/cvmfs/<repo>/sw/dune/<hash>)
  0808ff92446d609cfc019ac8bc40859cd2845da7  fifeuser1   código del tag; listas de MC de 6 GeV
  e47fe8b1905031ffa86abc4df7684bbe503744f2  fifeuser1   mismo código; listas de datos de 3, 6 y 7 GeV y de MC de 3 GeV

Detalle (fallos por bloque, s/evento, memoria, MB/evento): notes/grid_produccion.md y notes/analisis_produccion.md
de highlandPD (rama phase2/minitrees).
