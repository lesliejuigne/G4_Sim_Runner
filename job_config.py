# List of specific simulations to run
# Format: (macro_path, output_prefix)
simulations = [
    ("PEExt_Bor_macs/LSM_Neutron_10M_0mm.mac"   , "Neutrons_Bor_0mm"),
    ("PEExt_Bor_macs/LSM_Neutron_10M_10mm.mac"  , "Neutrons_Bor_10mm"),
    ("PEExt_Bor_macs/LSM_Neutron_10M_25mm.mac"  , "Neutrons_Bor_25mm"),
    ("PEExt_Bor_macs/LSM_Neutron_10M_50mm.mac"  , "Neutrons_Bor_50mm"),
    ("PEExt_Bor_macs/LSM_Neutron_10M_100mm.mac" , "Neutrons_Bor_100mm"),
    ("PEExt_Bor_macs/LSM_Neutron_10M_150mm.mac" , "Neutrons_Bor_150mm"),
]

# Bias options
bias_options = ["off"]