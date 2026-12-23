"""Entrada compatible; implementacion en src/corrector_carm/interfaz_app.py."""
import importlib
import runpy
import sys

if __name__ == "__main__":
    runpy.run_module("src.corrector_carm.interfaz_app", run_name="__main__")
else:
    sys.modules[__name__] = importlib.import_module("src.corrector_carm.interfaz_app")
