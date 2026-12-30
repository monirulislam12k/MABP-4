import csv
import tkinter as tk
from tkinter import ttk, messagebox
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TRACE = ROOT / 'sim' / 'mabp4_trace.csv'
BG, PANEL, PANEL2 = '#080b12', '#111824', '#182333'
RED, CYAN, GREEN, GOLD = '#ff334f', '#20d9f5', '#39e58c', '#ffd166'
WHITE, MUTED, LINE = '#e8edf5', '#8492a6', '#29384b'
STATES = ['FETCH', 'DECODE', 'EXECUTE', 'WAIT_SERIAL', 'MEMORY', 'WRITEBACK', 'HALTED']
OPS = {0:'R-FORMAT ALU',1:'ADDI',2:'ANDI',3:'ORI',4:'LDI',5:'LOAD',6:'STORE',7:'BRANCH',8:'XORI',9:'SETMODE',10:'HALT',11:'NOP'}
ALU_OPS = ['ADD', 'SUB', 'AND', 'OR', 'XOR', 'NOT A', 'SHIFT LEFT', 'SHIFT RIGHT']
IC_LIST = ['74HC08  | Quad AND gate','74HC32  | Quad OR gate','74HC04  | Hex inverter','74HC00  | Quad NAND gate','74HC86  | Quad XOR gate','74HC74  | Dual D flip-flop','74HC595 | 8-bit shift register','74HC161 | 4-bit binary counter','74HC283 | 4-bit binary adder','74HC138 | 3-to-8 decoder','74HC238 | 3-to-8 decoder','74HC4511 | BCD-to-7-segment driver','74HC153 | Dual 4-to-1 multiplexer (×2)','NE555   | Timer IC']

class Studio:
    def __init__(self, root):
        self.root=root; root.title('ELYRAXIS | MABP-4 INTEGRATED STUDIO'); root.geometry('1420x900'); root.minsize(1100,720); root.configure(bg=BG)
        self.rows=[]; self.index=0; self.playing=False; self.after_id=None; self.sync_scale=False
        self.load_trace(); self.style(); self.header(); self.tabs()
        if self.rows: self.show_frame(0)

    def style(self):
        s=ttk.Style(); s.theme_use('clam'); s.configure('TNotebook',background=BG,borderwidth=0); s.configure('TNotebook.Tab',background=PANEL2,foreground=MUTED,padding=(18,10),font=('Consolas',10,'bold')); s.map('TNotebook.Tab',background=[('selected',RED)],foreground=[('selected',WHITE)])

    def header(self):
        h=tk.Frame(self.root,bg=BG); h.pack(fill='x',padx=24,pady=(16,10))
        tk.Label(h,text='MABP-4',bg=BG,fg=RED,font=('Consolas',27,'bold')).pack(side='left')
        tk.Label(h,text='  INTEGRATED PROCESSOR STUDIO',bg=BG,fg=WHITE,font=('Consolas',14,'bold')).pack(side='left',pady=(9,0))
        tk.Label(h,text='● RTL TRACE LOADED' if self.rows else '● TRACE MISSING',bg=BG,fg=GREEN if self.rows else RED,font=('Consolas',10,'bold')).pack(side='right',pady=12)
        tk.Frame(self.root,bg=RED,height=2).pack(fill='x',padx=24,pady=(0,12))

    def tabs(self):
        self.nb=ttk.Notebook(self.root); self.nb.pack(fill='both',expand=True,padx=24,pady=(0,12))
        self.monitor=tk.Frame(self.nb,bg=BG); self.arch=tk.Frame(self.nb,bg=BG); self.alu=tk.Frame(self.nb,bg=BG); self.hardware=tk.Frame(self.nb,bg=BG)
        self.nb.add(self.monitor,text='  SIMULATION MONITOR  '); self.nb.add(self.arch,text='  RTL ARCHITECTURE  '); self.nb.add(self.alu,text='  ALU ANALYZER  '); self.nb.add(self.hardware,text='  HARDWARE INTERFACE  ')
        self.build_monitor(); self.build_arch(); self.build_alu(); self.build_hardware()
        tk.Label(self.root,text='ELYRAXIS  |  MABP-4  |  RTL SIMULATION • LOGIC ANALYSIS • HARDWARE ROADMAP',bg=BG,fg=MUTED,font=('Consolas',9)).pack(pady=(0,10))

    def panel(self,parent,title):
        f=tk.Frame(parent,bg=PANEL,highlightbackground=LINE,highlightthickness=1); tk.Label(f,text=title,bg=PANEL,fg=CYAN,font=('Consolas',10,'bold')).pack(anchor='w',padx=13,pady=(11,7)); return f

    def load_trace(self):
        try:
            with TRACE.open(newline='') as f: self.rows=list(csv.DictReader(f))
        except Exception as e: messagebox.showerror('Trace load error',f'{TRACE}\n{e}')

    def build_monitor(self):
        top=tk.Frame(self.monitor,bg=BG); top.pack(fill='x',pady=10)
        self.instr=self.metric(top,'INSTRUCTION','----',RED); self.op=self.metric(top,'DECODED OPERATION','--',GOLD); self.pc=self.metric(top,'PROGRAM COUNTER','--',GREEN); self.state=self.metric(top,'FSM STATE','--',CYAN); self.time=self.metric(top,'SIM TIME','--',WHITE); self.mode=self.metric(top,'ALU MODE','--',GOLD)
        mid=tk.Frame(self.monitor,bg=BG); mid.pack(fill='both',expand=True,pady=4)
        left=tk.Frame(mid,bg=BG); left.pack(side='left',fill='both',expand=True,padx=(0,10))
        right=self.panel(mid,'REGISTER FILE  |  8 × 4-BIT'); right.pack(side='right',fill='y')
        self.fsm=self.panel(left,'CONTROL UNIT FSM'); self.fsm.pack(fill='x',pady=(0,10)); self.state_badges=[]
        strip=tk.Frame(self.fsm,bg=PANEL); strip.pack(fill='x',padx=10,pady=(2,12))
        for name in STATES:
            l=tk.Label(strip,text=name,bg=PANEL2,fg=MUTED,font=('Consolas',8,'bold'),padx=8,pady=10); l.pack(side='left',expand=True,fill='x',padx=2); self.state_badges.append(l)
        self.signals=self.panel(left,'LIVE TRACE SIGNALS'); self.signals.pack(fill='both',expand=True)
        self.signal_labels={}; grid=tk.Frame(self.signals,bg=PANEL); grid.pack(fill='x',padx=12,pady=5)
        fields=[('ALU A','alu_a'),('ALU B','alu_b'),('ALU SELECT','alu_sel'),('ALU RESULT','alu_result'),('ALU START','alu_start'),('REG WRITE','reg_write'),('WRITEBACK','writeback_data'),('MEM START','mem_start'),('MEM WRITE','mem_write'),('WB SELECT','wb_select'),('EFFECTIVE ADDR','effective_address'),('MEM DATA','memory_data'),('FLAGS Z/C/N/V',None)]
        for i,(label,key) in enumerate(fields):
            cell=tk.Frame(grid,bg=PANEL2,padx=9,pady=7); cell.grid(row=i//4,column=i%4,sticky='ew',padx=4,pady=4); grid.grid_columnconfigure(i%4,weight=1)
            tk.Label(cell,text=label,bg=PANEL2,fg=MUTED,font=('Consolas',8)).pack(anchor='w')
            val=tk.Label(cell,text='--',bg=PANEL2,fg=WHITE,font=('Consolas',12,'bold')); val.pack(anchor='w'); self.signal_labels[key or 'flags']=val
        self.reg_labels=[]
        for i in range(8):
            r=tk.Frame(right,bg=PANEL); r.pack(fill='x',padx=13,pady=6); tk.Label(r,text=f'R{i}',bg=PANEL,fg=CYAN,font=('Consolas',11,'bold'),width=4,anchor='w').pack(side='left'); v=tk.Label(r,text='0000 (0)',bg=PANEL2,fg=WHITE,font=('Consolas',11,'bold'),width=12,pady=5); v.pack(side='right'); self.reg_labels.append(v)
        controls=tk.Frame(self.monitor,bg=BG); controls.pack(fill='x',pady=10)
        self.play_btn=tk.Button(controls,text='▶ PLAY',command=self.play,bg=RED,fg=WHITE,relief='flat',font=('Consolas',10,'bold'),padx=16,pady=8); self.play_btn.pack(side='left',padx=4)
        for txt,cmd in [('Ⅱ PAUSE',self.pause),('↺ RESET',self.reset),('STEP ▶',self.step)]: tk.Button(controls,text=txt,command=cmd,bg=PANEL2,fg=WHITE,relief='flat',font=('Consolas',10,'bold'),padx=14,pady=8).pack(side='left',padx=4)
        self.progress=tk.Label(controls,text='FRAME 0',bg=BG,fg=CYAN,font=('Consolas',10)); self.progress.pack(side='right',padx=10)
        self.scale=tk.Scale(self.monitor,from_=0,to=max(0,len(self.rows)-1),orient='horizontal',command=self.seek,bg=BG,fg=WHITE,troughcolor=PANEL2,highlightthickness=0,showvalue=False,activebackground=RED); self.scale.pack(fill='x',padx=6)

    def metric(self,parent,title,value,color):
        f=self.panel(parent,title); f.pack(side='left',fill='both',expand=True,padx=4); l=tk.Label(f,text=value,bg=PANEL,fg=color,font=('Consolas',14,'bold')); l.pack(anchor='w',padx=13,pady=(2,12)); return l

    def show_frame(self,n):
        if not self.rows:return
        self.index=max(0,min(n,len(self.rows)-1)); d=self.rows[self.index]; word=int(d['instruction'],16); op=int(d['opcode'],16); st=int(d['state'])
        self.instr.config(text=f'0x{word:04X}'); self.op.config(text=OPS.get(op,'UNKNOWN')); self.pc.config(text=d['pc']); self.state.config(text=STATES[st] if 0<=st<len(STATES) else 'UNKNOWN'); self.time.config(text=f"{d['time_ps']} ps"); self.mode.config(text='SERIAL' if d['serial_mode']=='1' else 'PARALLEL')
        for i,l in enumerate(self.state_badges): l.config(bg=RED if i==st else PANEL2,fg=WHITE if i==st else MUTED)
        for i,l in enumerate(self.reg_labels):
            x=int(d[f'R{i}']); l.config(text=f'{x:04b} ({x})',fg=GREEN if x else WHITE)
        for k,l in self.signal_labels.items():
            if k=='flags': val=' / '.join(d.get('flag_'+x,'?') for x in 'zcnv')
            else: val=d.get(k,'--')
            l.config(text=val)
        self.progress.config(text=f'FRAME {self.index+1} / {len(self.rows)}   |   '+('HALTED' if d['halted']=='1' else 'RUNNING'))
        self.sync_scale=True; self.scale.set(self.index); self.sync_scale=False

    def play(self):
        if self.playing:return
        if self.index>=len(self.rows)-1:self.show_frame(0)
        self.playing=True; self.play_btn.config(text='▶ PLAYING'); self.advance()
    def advance(self):
        if not self.playing:return
        if self.index>=len(self.rows)-1:self.pause();return
        self.show_frame(self.index+1); self.after_id=self.root.after(650,self.advance)
    def pause(self):
        self.playing=False; self.play_btn.config(text='▶ PLAY')
        if self.after_id is not None:
            try:self.root.after_cancel(self.after_id)
            except Exception:pass
            self.after_id=None
    def reset(self):self.pause();self.show_frame(0)
    def step(self):self.pause();self.show_frame(min(self.index+1,len(self.rows)-1))
    def seek(self,v):
        if not self.sync_scale:self.pause();self.show_frame(int(float(v)))

    def build_arch(self):
        tk.Label(self.arch,text='MABP-4 RTL DATAFLOW  |  CONNECTIONS DERIVED FROM mabp4_top.v',bg=BG,fg=GOLD,font=('Consolas',11,'bold')).pack(anchor='w',padx=12,pady=12)
        c=tk.Canvas(self.arch,bg='#090f18',highlightthickness=1,highlightbackground=LINE); c.pack(fill='both',expand=True,padx=10,pady=(0,10)); self.arch_canvas=c
        c.bind('<Configure>',lambda e:self.draw_arch())
        self.draw_arch()
    def draw_arch(self):
        c=self.arch_canvas;c.delete('all'); w=max(c.winfo_width(),900); h=max(c.winfo_height(),560)
        def block(x,y,bw,bh,title,sub='',color=CYAN):
            c.create_rectangle(x,y,x+bw,y+bh,fill=PANEL,outline=color,width=2);c.create_text(x+bw/2,y+20,text=title,fill=color,font=('Consolas',10,'bold')); 
            if sub:c.create_text(x+bw/2,y+bh/2+10,text=sub,fill=WHITE,font=('Consolas',8),width=bw-12,justify='center')
        def arrow(x1,y1,x2,y2,label='',color=GOLD):
            c.create_line(x1,y1,x2,y2,fill=color,width=2,arrow='last');
            if label:c.create_text((x1+x2)/2,(y1+y2)/2-9,text=label,fill=color,font=('Consolas',8,'bold'))
        # positions use a scalable three-lane map
        x0=25; y0=45; bw=150; bh=66
        block(x0,y0,bw,bh,'INSTRUCTION MEMORY','imem • address = PC')
        block(220,y0,bw,bh,'INSTRUCTION REG','ir • ir_load')
        block(415,y0,bw,bh,'DECODER + VALIDATION','opcode / rd / rs / imm')
        arrow(175,78,220,78,'instruction');arrow(370,78,415,78,'16-bit word')
        block(415,180,bw,bh,'CONTROL UNIT','FSM • 7 states',RED);arrow(490,111,490,180,'opcode_valid')
        block(25,180,bw,bh,'PROGRAM COUNTER','pc[7:0]');arrow(100,180,100,111,'PC address')
        block(220,300,bw,bh,'REGISTER FILE','8 × 4-bit • 2R / 1W')
        block(415,300,bw,bh,'ALU INPUT MUX','registers / immediate')
        block(610,245,bw,bh,'PARALLEL ALU','4-bit combinational')
        block(610,350,bw,bh,'SERIAL ALU','4-bit iterative • done')
        block(805,300,bw,bh,'ALU OUTPUT MUX','selected result + flags')
        arrow(490,246,490,300,'control');arrow(370,333,415,333,'A / B');arrow(565,333,610,278,'ALU A/B');arrow(565,333,610,383,'ALU A/B');arrow(760,278,805,320,'parallel');arrow(760,383,805,345,'serial')
        block(1020,300,145,bh,'WRITEBACK MUX','ALU / memory / imm',GOLD);arrow(955,333,1020,333,'ALU result')
        block(220,465,bw,bh,'ADDRESS GENERATOR','base + immediate');block(415,465,bw,bh,'DATA MEMORY','4-bit data path');block(610,465,bw,bh,'FLAGS REGISTER','Z / C / N / V');block(805,465,bw,bh,'BRANCH CONDITION','flags + condition')
        arrow(295,366,295,465,'base');arrow(370,498,415,498,'effective address');arrow(955,498,1090,366,'memory data',GOLD);arrow(955,498,880,465,'flags',CYAN)
        arrow(760,498,805,498,'flags');arrow(955,498,955,365,'branch / flags',CYAN)
        arrow(1165,333,1178,333,'write data',GOLD)
        c.create_text(w/2,h-24,text='Control and datapath signals shown from RTL hierarchy; physical IC hardware is not connected to this software monitor.',fill=MUTED,font=('Consolas',9))

    def build_alu(self):
        wrap=tk.Frame(self.alu,bg=BG);wrap.pack(fill='both',expand=True,padx=22,pady=24)
        left=self.panel(wrap,'4-BIT ALU INPUT');left.pack(side='left',fill='y',padx=(0,14))
        self.a_var=tk.StringVar(value='5');self.b_var=tk.StringVar(value='3');self.op_var=tk.StringVar(value='ADD')
        for label,var in [('OPERAND A (0–15)',self.a_var),('OPERAND B (0–15)',self.b_var)]:
            tk.Label(left,text=label,bg=PANEL,fg=MUTED,font=('Consolas',9)).pack(anchor='w',padx=15,pady=(12,3));tk.Entry(left,textvariable=var,bg=PANEL2,fg=WHITE,insertbackground=WHITE,relief='flat',font=('Consolas',14),width=18).pack(padx=15,pady=3)
        tk.Label(left,text='OPERATION',bg=PANEL,fg=MUTED,font=('Consolas',9)).pack(anchor='w',padx=15,pady=(14,3));ttk.Combobox(left,textvariable=self.op_var,values=ALU_OPS,state='readonly',width=20).pack(padx=15,pady=4)
        tk.Button(left,text='RUN ANALYSIS',command=self.run_alu,bg=RED,fg=WHITE,relief='flat',font=('Consolas',10,'bold'),padx=14,pady=9).pack(padx=15,pady=18,anchor='w')
        out=self.panel(wrap,'ALU RESULT');out.pack(side='left',fill='both',expand=True)
        self.alu_result=tk.Label(out,text='RESULT: --',bg=PANEL,fg=GREEN,font=('Consolas',24,'bold'));self.alu_result.pack(anchor='w',padx=24,pady=(30,12))
        self.alu_detail=tk.Label(out,text='4-bit output • flags Z / C / N / V',bg=PANEL,fg=WHITE,font=('Consolas',13));self.alu_detail.pack(anchor='w',padx=24,pady=6)
        tk.Label(out,text='Standalone arithmetic/logic sandbox. It does not drive the RTL simulation or physical circuit.',bg=PANEL,fg=GOLD,font=('Consolas',9),wraplength=600,justify='left').pack(anchor='w',padx=24,pady=30)
        self.run_alu()
    def run_alu(self):
        try:a=int(self.a_var.get(),0);b=int(self.b_var.get(),0)
        except ValueError:messagebox.showerror('Invalid input','Enter integer values from 0 to 15.');return
        if not(0<=a<=15 and 0<=b<=15):messagebox.showerror('Out of range','Operands must be 0–15.');return
        op=self.op_var.get();carry=0;overflow=0
        if op=='ADD':raw=a+b;carry=int(raw>15);r=raw&15;overflow=int((~(a^b)&(a^r)&8)!=0)
        elif op=='SUB':raw=a-b;carry=int(a>=b);r=raw&15;overflow=int(((a^b)&(a^r)&8)!=0)
        elif op=='AND':r=a&b
        elif op=='OR':r=a|b
        elif op=='XOR':r=a^b
        elif op=='NOT A':r=(~a)&15
        elif op=='SHIFT LEFT':carry=(a>>3)&1;r=(a<<1)&15
        else:carry=a&1;r=a>>1
        z=int(r==0);n=(r>>3)&1
        self.alu_result.config(text=f'RESULT: {r:04b}  ({r})');self.alu_detail.config(text=f'A={a:04b} ({a})    B={b:04b} ({b})\nZ={z}   C={carry}   N={n}   V={overflow}')

    def build_hardware(self):
        head=self.panel(self.hardware,'DISCRETE LOGIC INVENTORY');head.pack(fill='x',padx=12,pady=12)
        tk.Label(head,text='Inventory supplied by user • no live electrical telemetry is currently connected.',bg=PANEL,fg=GOLD,font=('Consolas',10)).pack(anchor='w',padx=14,pady=(0,10))
        grid=tk.Frame(self.hardware,bg=BG);grid.pack(fill='both',expand=True,padx=12)
        for i,name in enumerate(IC_LIST):
            card=tk.Frame(grid,bg=PANEL,highlightbackground=LINE,highlightthickness=1);card.grid(row=i//2,column=i%2,sticky='ew',padx=6,pady=5);grid.grid_columnconfigure(i%2,weight=1)
            tk.Label(card,text=name,bg=PANEL,fg=WHITE,font=('Consolas',10,'bold')).pack(side='left',padx=13,pady=12)
            tk.Label(card,text='INVENTORY',bg=PANEL,fg=CYAN,font=('Consolas',8,'bold')).pack(side='right',padx=13)
        footer=self.panel(self.hardware,'INTERFACE STATUS');footer.pack(fill='x',padx=12,pady=12)
        tk.Label(footer,text='ESP32 UART: NOT CONNECTED     •     PHYSICAL BOARD: NOT CONNECTED     •     LIVE HARDWARE DATA: UNAVAILABLE',bg=PANEL,fg=RED,font=('Consolas',9,'bold'),wraplength=1100).pack(anchor='w',padx=14,pady=(0,12))

if __name__=='__main__':
    root=tk.Tk();app=Studio(root);root.mainloop()
