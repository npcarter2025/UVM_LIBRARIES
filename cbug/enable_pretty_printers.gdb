python
import sys
import os

pretty_printer_path = os.environ['VCS_HOME'] + "/etc/cbug/python_stl_pretty_printers"

sys.path.insert(0, pretty_printer_path)
from libstdcxx.v6.printers import register_libstdcxx_printers
register_libstdcxx_printers (None)

print("CBug Python pretty-printers enabled")

end

