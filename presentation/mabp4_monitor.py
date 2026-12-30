import csv
import tkinter as tk
from tkinter import messagebox
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_FILE = ROOT / "sim" / "mabp4_trace.csv"

BG = "#080b12"
PANEL = "#111824"
RED = "#ff334f"
CYAN = "#20d9f5"
GREEN = "#39e58c"
WHITE = "#e8edf5"
MUTED = "#8492a6"
YELLOW = "#ffd166"

STATE_NAMES = {
    0: "FETCH",
    1: "DECODE",
    2: "EXECUTE",
    3: "WAIT_SERIAL",
    4: "MEMORY",
    5: "WRITEBACK",
    6: "HALTED"
}

OP_NAMES = {
    0: "R-FORMAT ALU",
    1: "ADDI",
    2: "ANDI",
    3: "ORI",
    4: "LDI",
    5: "LOAD",
    6: "STORE",
    7: "BRANCH",
    8: "XORI",
    9: "SETMODE",
    10: "HALT",
    11: "NOP"
}


class MABP4Monitor:
    def __init__(self, root):
        self.root = root
        self.root.title("MABP-4 | VISUAL PROCESSOR MONITOR")
        self.root.geometry("1120x720")
        self.root.minsize(900, 620)
        self.root.configure(bg=BG)

        self.rows = []
        self.index = 0
        self.playing = False
        self.after_id = None

        self.load_trace()
        self.build_ui()
        self.show_frame(0)

    def load_trace(self):
        if not CSV_FILE.exists():
            messagebox.showerror(
                "Trace missing",
                f"CSV file not found:\n{CSV_FILE}"
            )
            self.root.destroy()
            return

        with CSV_FILE.open(newline="") as f:
            self.rows = list(csv.DictReader(f))

        if not self.rows:
            messagebox.showerror("Empty trace", "No simulation records found.")
            self.root.destroy()

    def panel(self, parent, title):
        frame = tk.Frame(parent, bg=PANEL, highlightbackground="#263244",
                         highlightthickness=1)
        tk.Label(
            frame, text=title, bg=PANEL, fg=CYAN,
            font=("Consolas", 10, "bold")
        ).pack(anchor="w", padx=14, pady=(12, 8))
        return frame

    def build_ui(self):
        header = tk.Frame(self.root, bg=BG)
        header.pack(fill="x", padx=22, pady=(18, 12))

        tk.Label(
            header, text="MABP-4", bg=BG, fg=RED,
            font=("Consolas", 25, "bold")
        ).pack(side="left")

        tk.Label(
            header, text="  VISUAL PROCESSOR MONITOR",
            bg=BG, fg=WHITE, font=("Consolas", 13, "bold")
        ).pack(side="left", pady=(8, 0))

        self.status = tk.Label(
            header, text="● TRACE LOADED", bg=BG, fg=GREEN,
            font=("Consolas", 10, "bold")
        )
        self.status.pack(side="right", pady=10)

        separator = tk.Frame(self.root, bg=RED, height=2)
        separator.pack(fill="x", padx=22, pady=(0, 14))

        main = tk.Frame(self.root, bg=BG)
        main.pack(fill="both", expand=True, padx=22)

        left = tk.Frame(main, bg=BG)
        left.pack(side="left", fill="both", expand=True, padx=(0, 10))

        right = tk.Frame(main, bg=BG, width=310)
        right.pack(side="right", fill="y")
        right.pack_propagate(False)

        # Current instruction
        instruction = self.panel(left, "CURRENT INSTRUCTION")
        instruction.pack(fill="x", pady=(0, 10))

        self.instruction_text = tk.Label(
            instruction, text="----", bg=PANEL, fg=WHITE,
            font=("Consolas", 25, "bold")
        )
        self.instruction_text.pack(anchor="w", padx=16, pady=(4, 0))

        self.operation_text = tk.Label(
            instruction, text="Waiting for simulation...",
            bg=PANEL, fg=YELLOW, font=("Consolas", 12)
        )
        self.operation_text.pack(anchor="w", padx=16, pady=(4, 14))

        # Processor information
        info = tk.Frame(left, bg=BG)
        info.pack(fill="x", pady=(0, 10))

        self.info_labels = {}
        for key, title in [
            ("pc", "PROGRAM COUNTER"),
            ("state", "FSM STATE"),
            ("time", "SIMULATION TIME"),
            ("mode", "SERIAL MODE")
        ]:
            box = self.panel(info, title)
            box.pack(side="left", fill="both", expand=True, padx=(0, 6))
            value = tk.Label(
                box, text="--", bg=PANEL, fg=GREEN,
                font=("Consolas", 15, "bold")
            )
            value.pack(anchor="w", padx=14, pady=(2, 14))
            self.info_labels[key] = value

        # FSM
        fsm = self.panel(left, "PROCESSOR CONTROL FSM")
        fsm.pack(fill="x", pady=(0, 10))

        self.fsm_labels = {}
        state_row = tk.Frame(fsm, bg=PANEL)
        state_row.pack(fill="x", padx=10, pady=(2, 12))

        for number, name in STATE_NAMES.items():
            label = tk.Label(
                state_row, text=name, bg="#1b2635", fg=MUTED,
                font=("Consolas", 8, "bold"), padx=7, pady=9
            )
            label.pack(side="left", expand=True, fill="x", padx=2)
            self.fsm_labels[number] = label

        # Register bank
        registers = self.panel(right, "REGISTER BANK  |  4-BIT")
        registers.pack(fill="x", pady=(0, 10))

        self.register_labels = {}
        for i in range(8):
            row = tk.Frame(registers, bg=PANEL)
            row.pack(fill="x", padx=14, pady=5)

            tk.Label(
                row, text=f"R{i}", bg=PANEL, fg=CYAN,
                font=("Consolas", 12, "bold"), width=5, anchor="w"
            ).pack(side="left")

            value = tk.Label(
                row, text="0000", bg="#1b2635", fg=WHITE,
                font=("Consolas", 13, "bold"), width=10, pady=5
            )
            value.pack(side="right")
            self.register_labels[i] = value

        # Execution result
        result = self.panel(right, "PROCESSOR STATUS")
        result.pack(fill="x", pady=(0, 10))

        self.result_text = tk.Label(
            result, text="RUNNING", bg=PANEL, fg=YELLOW,
            font=("Consolas", 17, "bold")
        )
        self.result_text.pack(anchor="w", padx=14, pady=(4, 2))

        self.result_detail = tk.Label(
            result, text="Simulation replay",
            bg=PANEL, fg=MUTED, font=("Consolas", 9)
        )
        self.result_detail.pack(anchor="w", padx=14, pady=(0, 14))

        # Playback controls
        controls = tk.Frame(left, bg=BG)
        controls.pack(fill="x", pady=8)

        self.play_button = tk.Button(
            controls, text="▶ PLAY", command=self.play,
            bg=RED, fg="white", activebackground="#cc2039",
            relief="flat", font=("Consolas", 11, "bold"),
            padx=18, pady=9
        )
        self.play_button.pack(side="left", padx=(0, 8))

        tk.Button(
            controls, text="Ⅱ PAUSE", command=self.pause,
            bg="#263244", fg=WHITE, activebackground="#35445b",
            relief="flat", font=("Consolas", 11, "bold"),
            padx=18, pady=9
        ).pack(side="left", padx=8)

        tk.Button(
            controls, text="↺ RESET", command=self.reset,
            bg="#263244", fg=WHITE, activebackground="#35445b",
            relief="flat", font=("Consolas", 11, "bold"),
            padx=18, pady=9
        ).pack(side="left", padx=8)

        self.progress = tk.Label(
            controls, text="", bg=BG, fg=CYAN,
            font=("Consolas", 10)
        )
        self.progress.pack(side="right", padx=8)

        self.scale = tk.Scale(
            left, from_=0, to=max(0, len(self.rows) - 1),
            orient="horizontal", command=self.seek,
            bg=BG, fg=WHITE, troughcolor="#263244",
            highlightthickness=0, showvalue=False,
            activebackground=RED, length=600
        )
        self.scale.pack(fill="x", pady=(0, 8))

        footer = tk.Label(
            self.root,
            text="ELYRAXIS  |  MABP-4  |  RTL SIMULATION REPLAY",
            bg=BG, fg=MUTED, font=("Consolas", 9)
        )
        footer.pack(side="bottom", pady=12)

    def show_frame(self, index):
        self.index = max(0, min(index, len(self.rows) - 1))
        data = self.rows[self.index]

        word = int(data["instruction"], 16)
        opcode = int(data["opcode"], 16)
        state = int(data["state"])

        self.instruction_text.config(text=f"0x{word:04X}")
        self.operation_text.config(
            text=OP_NAMES.get(opcode, "UNKNOWN OPCODE")
        )

        self.info_labels["pc"].config(text=data["pc"])
        self.info_labels["state"].config(
            text=STATE_NAMES.get(state, "UNKNOWN")
        )
        self.info_labels["time"].config(
            text=f'{data["time_ps"]} ps'
        )
        self.info_labels["mode"].config(
            text="SERIAL" if data["serial_mode"] == "1" else "PARALLEL"
        )

        for number, label in self.fsm_labels.items():
            if number == state:
                label.config(bg=RED, fg=WHITE)
            else:
                label.config(bg="#1b2635", fg=MUTED)

        for i in range(8):
            value = int(data[f"R{i}"])
            self.register_labels[i].config(
                text=f"{value:04b}  ({value})",
                fg=GREEN if value else WHITE
            )

        if data["halted"] == "1":
            self.result_text.config(text="HALTED", fg=GREEN)
            self.result_detail.config(
                text="Final processor state reached"
            )
            self.status.config(text="● TRACE COMPLETE", fg=GREEN)
        else:
            self.result_text.config(text="RUNNING", fg=YELLOW)
            self.result_detail.config(text="Simulation replay")
            self.status.config(text="● REPLAYING TRACE", fg=CYAN)

        self.progress.config(
            text=f"FRAME {self.index + 1} / {len(self.rows)}"
        )

        if int(self.scale.get()) != self.index:
            self.scale.set(self.index)

    def play(self):
        if self.playing:
            return
        self.playing = True
        self.play_button.config(text="▶ PLAYING")
        self.advance()

    def advance(self):
        if not self.playing:
            return

        if self.index >= len(self.rows) - 1:
            self.pause()
            return

        self.show_frame(self.index + 1)
        self.after_id = self.root.after(650, self.advance)

    def pause(self):
        self.playing = False
        self.play_button.config(text="▶ PLAY")
        if self.after_id is not None:
            self.root.after_cancel(self.after_id)
            self.after_id = None

    def reset(self):
        self.pause()
        self.show_frame(0)

    def seek(self, value):
        self.pause()
        self.show_frame(int(float(value)))


if __name__ == "__main__":
    window = tk.Tk()
    app = MABP4Monitor(window)
    window.mainloop()
