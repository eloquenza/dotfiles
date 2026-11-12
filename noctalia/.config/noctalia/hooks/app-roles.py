#!/usr/bin/env python3
"""Render app-specific roles after Noctalia renders its shared core palette."""
from pathlib import Path
import argparse,json,re,tempfile,os,subprocess,fcntl,hashlib
parser=argparse.ArgumentParser()
parser.add_argument('--context',type=Path,default=Path.home()/'.local/state/noctalia/app-context.json')
parser.add_argument('--stage',type=Path,help='Render into this directory without activation hooks')
args=parser.parse_args()
config=Path(__file__).resolve().parent.parent
core=json.loads(args.context.read_text())
mode=core.pop('mode')
if mode not in ['dark','light']:raise ValueError('Unknown palette mode: '+mode)
raw={**core,**json.loads((config/'roles/selenized.json').read_text())[mode]}
colors={}
def color(key,seen=()):
 if key in seen:raise ValueError('Cyclic role: '+key)
 value=raw[key]
 if re.fullmatch(r'#[0-9a-fA-F]{6}',value):return value.lower()
 return color(value,(*seen,key))
for key in raw:colors[key]=color(key)
colors.update({key+'_hex':value[1:] for key,value in list(colors.items())})
colors.update({key+'_rgb':', '.join(str(int(value[i:i+2],16)) for i in (1,3,5)) for key,value in list(colors.items()) if re.fullmatch(r'#[0-9a-f]{6}',value)})
def luminance(value):
 v=[int(value[i:i+2],16)/255 for i in (1,3,5)]
 return sum(w*(x/12.92 if x<=.04045 else ((x+.055)/1.055)**2.4) for x,w in zip(v,[.2126,.7152,.0722]))
a,b=sorted([luminance(colors['selection_bg']),luminance(colors['selection_fg'])])
if (b+.05)/(a+.05)<4.5:raise ValueError('Selected text contrast is too low')
routes={
 'gtk3.css':['.config/gtk-3.0/noctalia.css'],
 'discord.theme.css':['.config/vesktop/themes/noctalia.theme.css'],
 'spotify.ini':['.config/spicetify/Themes/Noctalia/color.ini'],
 'spotify.css':['.config/spicetify/Themes/Noctalia/user.css'],
 'fzf.fish':['.config/fzf/themes/noctalia.fish'],
}
# Validate every substitution before replacing any live stylesheet.
rendered={}
for name in routes:
 text=(config/'templates/apps'/name).read_text()
 rendered[name]=re.sub(r'@@([a-z_]+)@@',lambda m:colors[m[1]],text)
def write_changed(path,text):
 path.parent.mkdir(parents=True,exist_ok=True)
 if path.is_symlink():raise ValueError('Refusing to replace a symlink output: '+str(path))
 if path.exists() and path.read_text()==text:return False
 fd,name=tempfile.mkstemp(prefix=path.name+'.',dir=path.parent)
 try:
  with os.fdopen(fd,'w') as f:f.write(text)
  os.replace(name,path)
 finally:
  if os.path.exists(name):os.unlink(name)
 return True
if args.stage:
 for name,text in rendered.items():write_changed(args.stage/name,text)
 write_changed(args.stage/'resolved-roles.json',json.dumps(colors,indent=2)+'\n')
 print('Staged application roles for '+mode)
else:
 lock=args.context.with_suffix('.lock');lock.parent.mkdir(parents=True,exist_ok=True)
 with lock.open('w') as stream:
  fcntl.flock(stream,fcntl.LOCK_EX)
  changed=set()
  for name,paths in routes.items():
   for path in paths:
    if write_changed(Path.home()/path,rendered[name]):changed.add(name)
  spotify_digest=hashlib.sha256((rendered['spotify.ini']+'\n'+rendered['spotify.css']).encode()).hexdigest()
  spotify_marker=args.context.with_suffix('.spotify.sha256')
  if not spotify_marker.exists() or spotify_marker.read_text()!=spotify_digest:
   subprocess.run(['bash',str(config/'hooks/spotify.sh')],check=True)
   write_changed(spotify_marker,spotify_digest)
 print('Applied app roles; changed: '+(', '.join(sorted(changed)) or 'none'))
