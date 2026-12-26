"""Run only on a fresh test emulator. Never dial a number."""
import base64, re, subprocess, time
from xml.etree import ElementTree as ET

def adb(*args):
    return subprocess.check_output(['adb',*args])

def screen():
    time.sleep(1)
    for _ in range(4):
        try:
            adb('shell','uiautomator','dump','/sdcard/phone.xml')
            nodes=ET.fromstring(adb('exec-out','cat','/sdcard/phone.xml'))
            return [n.attrib for n in nodes.iter('node')]
        except (ET.ParseError,subprocess.CalledProcessError):
            time.sleep(1)
    raise RuntimeError('UI dump failed')

def find(nodes,name):
    return next((n for n in nodes if name in (n['text'],n['content-desc'])),None)

def tap(nodes,name):
    node=find(nodes,name)
    assert node,name
    l,t,r,b=map(int,re.findall(r'\d+',node['bounds']))
    adb('shell','input','tap',str((l+r)//2),str((t+b)//2))
    return screen()

def frame(name):
    png=adb('exec-out','screencap','-p')
    jpg=subprocess.check_output(['convert','png:-','-resize','432x','-quality','90','jpg:-'],input=png)
    data=base64.b64encode(jpg).decode()
    for i in range(0,len(data),2800):print('screen-'+name,data[i:i+2800])

try:
    adb('shell','am','start','-W','-n','app.flux.phone/.Main')
    time.sleep(3)
    nodes=screen()
    frame('recents')
    nodes=tap(nodes,'Menu')
    assert find(nodes,'Appearance Studio') and find(nodes,'Recents')
    assert not find(nodes,'Keypad')
    frame('menu')
    nodes=tap(nodes,'Contacts')
    assert not find(nodes,'Appearance Studio')
    frame('contacts')
    nodes=tap(nodes,'Menu')
    assert find(nodes,'Home and navigation')
    adb('shell','input','keyevent','BACK')
    nodes=screen()
    assert find(nodes,'Keypad') and not find(nodes,'Appearance Studio')
    print('Phone navigation PASSED')
except Exception:
    print(adb('logcat','-d','-b','crash','-t','40').decode()[-2400:])
    print([(n['text'],n['content-desc']) for n in screen()][:50])
    raise
