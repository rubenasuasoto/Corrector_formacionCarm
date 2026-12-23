"""Entrada compatible; implementacion en tests/verificar_app.py."""
import importlib
import runpy
import sys

if __name__ == "__main__":
    runpy.run_module("tests.verificar_app", run_name="__main__")
else:
    sys.modules[__name__] = importlib.import_module("tests.verificar_app")
