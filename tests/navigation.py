"""Run only on a fresh test emulator. Never dial a number."""
import re, subprocess, time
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

def aligned(nodes):
    width=int(adb('shell','wm','size').decode().strip().split()[-1].split('x')[0])
    lists=[n for n in nodes if n['class']=='android.widget.ListView']
    assert lists, 'ListView is missing'
    l,_,r,_=map(int,re.findall(r'\d+',lists[0]['bounds']))
    print('Content edges',l,r,width)
    assert l==0 and r==width, (l,r,width)

# Synthetic fixtures on a disposable emulator. Keep these outside the APK.
def examples():
    if not adb('get-serialno').startswith(b'emulator-'):
        raise RuntimeError('Demo contacts require the emulator')
    root='content://com.android.contacts/'
    def insert(uri,*values):
        args=['shell','content','insert','--uri',uri]
        for v in values:args.extend(['--bind',v])
        adb(*args)
    for i,name in enumerate(['Maya','Leo','Noor','Alex','Lina','Sam']):
        insert(root+'raw_contacts','starred:i:1','account_type:n:','account_name:n:')
        raw=adb('shell','content','query','--uri',root+'raw_contacts','--projection','_id').decode()
        ids=re.findall(r'_id=(\d+)',raw)
        if not ids:break
        rid='raw_contact_id:i:'+str(max(map(int,ids)))
        insert(root+'data',rid,'mimetype:s:vnd.android.cursor.item/name','data2:s:'+name)
        number='202555010'+str(i)
        insert(root+'data',rid,'mimetype:s:vnd.android.cursor.item/phone_v2','data1:s:'+number,'data2:i:2')
        insert('content://call_log/calls','number:s:'+number,'type:i:'+str(i%3+1),
               'duration:i:'+str((i+1)*64 if i%3!=2 else 0),'date:l:'+str(int(time.time()*1000)-(i+1)*600000))

try:
    examples()
    adb('shell','am','start','-W','-n','app.flux.phone/.Main')
    time.sleep(3)
    nodes=screen()
    aligned(nodes)
    # Check the active favorite's touch target without initiating a call.
    favorite = next(n for n in nodes if n['content-desc'].startswith('Call ')
                    and n['class']=='android.view.View')
    l,t,r,b=map(int,re.findall(r'\d+',favorite['bounds']))
    density=int(adb('shell','wm','density').decode().split()[-1])
    assert r-l == b-t and r-l >= 48*density/160, favorite['bounds']
    nodes=tap(nodes,'Menu')
    assert find(nodes,'Appearance Studio') and find(nodes,'Recents')
    assert not find(nodes,'Keypad')
    def bounds(name):
        return list(map(int,re.findall(r'\d+',find(nodes,name)['bounds'])))
    assert bounds('flux menu')[3] <= bounds('You and your phone')[1]
    nodes=tap(nodes,'Contacts')
    aligned(nodes)
    nodes=tap(nodes,'Recents')
    aligned(nodes)
    nodes=tap(nodes,'Contacts')
    aligned(nodes)
    assert not find(nodes,'Appearance Studio')
    nodes=tap(nodes,'Menu')
    assert find(nodes,'Home and navigation')
    adb('shell','input','keyevent','BACK')
    nodes=screen()
    assert find(nodes,'Keypad') and not find(nodes,'Appearance Studio')
    aligned(nodes)
    nodes=tap(nodes,'Menu')
    nodes=tap(nodes,'Home and navigation')
    nodes=tap(nodes,'Recordings tab')
    if not find(nodes,'Recents'):
        adb('shell','input','keyevent','BACK')
        nodes=screen()
    nodes=tap(nodes,'Recordings')
    aligned(nodes)
    nodes=tap(nodes,'Contacts')
    aligned(nodes)
    nodes=tap(nodes,'Recordings')
    aligned(nodes)
    nodes=tap(nodes,'Recents')
    aligned(nodes)
    print('Phone navigation PASSED')

    # Exercise real touch input on the custom-drawn 3 x 4 keypad, never Call.
    nodes=tap(nodes,'Keypad')
    def assert_number(nodes, expected):
        fields=[n['text'] for n in nodes if n['class']=='android.widget.EditText']
        assert fields == [expected], (fields, expected)
    assert_number(nodes,'')
    assert find(nodes,'Delete')
    for digit, expected in [('8','8'),('5','85'),('0','850')]:
        pad=find(nodes,'Dialpad')
        assert pad, 'Dialpad missing'
        l,t,r,b=map(int,re.findall(r'\d+',pad['bounds']))
        row,col=divmod('123456789*0#'.index(digit),3)
        x=l+(2*col+1)*(r-l)//6
        y=t+(2*row+1)*(b-t)//8
        adb('shell','input','tap',str(x),str(y))
        nodes=screen()
        assert_number(nodes,expected)
    nodes=tap(nodes,'Delete')
    assert_number(nodes,'85')
    print('Keypad input and delete PASSED')
except Exception:
    print(adb('logcat','-d','-b','crash','-t','40').decode()[-2400:])
    print([(n['text'],n['content-desc']) for n in screen()][:50])
    raise
