from .command import Command
from ..util.class_register import register_class
from ..util.script_path import script_dir, current_dir
from ..config.conf import set_mesh, _mesh
import subprocess
import os

@register_class
class Deploy(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--mesh', choices=['cilium', 'istio'])
    
    def execute(self, args):
        if args.mesh:
            self.mesh(args.mesh)
        else:
            self.deploy()

    def deploy(self):
        script = os.path.join(script_dir, 'deploy/deploy-mesh.sh')
        subprocess.run(['bash', script, current_dir, _mesh], check=True)
        
    def mesh(self, mesh_option):        
        print("Deploying " + mesh_option)
        set_mesh(mesh_option)        
        self.deploy()
        