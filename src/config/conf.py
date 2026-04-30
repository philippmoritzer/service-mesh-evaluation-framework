from box import Box
import yaml
import shutil
import os
from ..util.script_path import config_dir

_config = {}
_mesh = {}
remote_context = {}
local_context= {}

def load_config(file=os.path.join(config_dir, "config.yaml")):
    
    if not os.path.isfile(os.path.join(config_dir, "config.yaml")):
        copy_default()
    with open(file) as f:
        global _config        
        data = yaml.safe_load(f)
        _config = Box(data)

def load_general(file=os.path.join(config_dir, "general.yaml")):
    with open(file) as f:
        global _mesh 
        data = yaml.safe_load(f)
        _mesh = data[0]['serviceMesh']

def copy_edit_conf(src):
    shutil.copy2(src, os.path.join(config_dir, "config.yaml"))

def copy_default():
    shutil.copy2(os.path.join(config_dir, "config-default.yaml"), os.path.join(config_dir, "config.yaml"))

def set_default():
    if(os.path.exists(os.path.join(config_dir, "config.yaml"))):
        os.remove(os.path.join(config_dir, "config.yaml"))

def set_mesh(mesh):
    if(os.path.exists(os.path.join(config_dir, "general.yaml"))):
        with open(os.path.join(config_dir, "general.yaml"), 'r') as general:
            data = yaml.safe_load(general)
        data[0] = {'serviceMesh': mesh}
        with open(os.path.join(config_dir, "general.yaml"), 'w') as general:
            yaml.safe_dump(data, general, indent=2, default_flow_style=False)
            general.flush()
            general.close()

def get_context():
    global local_context
    global remote_context
    if(os.path.exists(os.path.join(config_dir, "general.yaml"))):
        with open(os.path.join(config_dir, "general.yaml"), 'r') as general:
            data = yaml.safe_load(general) 
            for item in data:
                if 'remoteContext' in item:
                    remote_context = item.get("remoteContext")     
                if 'localContext' in item:
                    local_context = item.get('localContext')

load_config()
load_general()
get_context()