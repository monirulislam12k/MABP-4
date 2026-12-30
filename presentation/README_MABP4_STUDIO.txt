MABP-4 INTEGRATED STUDIO
========================

New application: presentation/mabp4_studio.py

Run from the project root (WSL Ubuntu):
    python3 presentation/mabp4_studio.py

Requirements:
    - Python 3
    - Tkinter (Ubuntu package: python3-tk, if missing)
    - Existing sim/mabp4_trace.csv

Tabs:
    1. Simulation Monitor: replays the supplied CSV trace and shows PC, FSM,
       instruction, ALU/memory/control signals, flags and R0-R7.
    2. RTL Architecture: visual overview of the modules and data paths in
       rtl/mabp4_top.v.
    3. ALU Analyzer: standalone 4-bit arithmetic/logic sandbox. It does not
       drive the RTL simulation.
    4. Hardware Interface: lists the supplied IC inventory. ESP32 and physical
       board are marked NOT CONNECTED until actual telemetry is integrated.

The original presentation/mabp4_monitor.py is preserved.
The monitor slider callback guard fixes the old playback issue where updating
slider position during playback could trigger seek() and pause replay.

Trace limitations:
    This app only visualizes signals present in the CSV. It does not invent
    memory transactions, hardware activity, or live serial telemetry.
