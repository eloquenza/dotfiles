#!/usr/bin/env python3
"""Wire generated colors into local toolkit config; preserve other preferences."""
from pathlib import Path
import configparser,re
home=Path.home()
def ini(path):
 c=configparser.ConfigParser(interpolation=None,strict=False);c.optionxform=str
 if path.exists():c.read(path)
 return c
def save(c,p):
 p.parent.mkdir(parents=True,exist_ok=True)
 with p.open('w') as f:c.write(f,space_around_delimiters=False)
for version in ['3.0','4.0']:
 p=home/'.config'/('gtk-'+version)/'gtk.css'
 if p.is_symlink():
  target=p.resolve();text=target.read_text()
  def absolute(m):
   value=m[1]
   if ':' in value or value.startswith(('/', '#')):return m[0]
   return 'url("'+(target.parent/value).resolve().as_uri()+'")'
  text=re.sub(r'url\([\"\']?([^\"\')]+)[\"\']?\)',absolute,text)
  p.unlink();p.write_text(text)
 p.parent.mkdir(parents=True,exist_ok=True)
 text=p.read_text() if p.exists() else ''
 if '@import url("noctalia.css");' not in text:p.write_text(text+'\n@import url("noctalia.css");\n')
for version in ['5','6']:
 p=home/'.config'/('qt'+version+'ct')/('qt'+version+'ct.conf');c=ini(p)
 if not c.has_section('Appearance'):c.add_section('Appearance')
 c['Appearance']['custom_palette']='true'
 c['Appearance']['color_scheme_path']=str(p.parent/'colors/noctalia.conf')
 save(c,p)
scheme=home/'.local/share/color-schemes/noctalia.colors'
if scheme.exists():
 p=home/'.config/kdeglobals';c=ini(p);s=ini(scheme)
 for section in s.sections():
  if section.startswith(('Colors:','ColorEffects:')) or section=='WM':
   if not c.has_section(section):c.add_section(section)
   for key,value in s[section].items():c[section][key]=value
 if not c.has_section('General'):c.add_section('General')
 c['General']['ColorScheme']='noctalia';save(c,p)
