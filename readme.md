[![Test upstream](https://github.com/HolonProduction/godot-extended-tests/actions/workflows/test_upstream.yml/badge.svg)](https://github.com/HolonProduction/godot-extended-tests/actions/workflows/test_upstream.yml)

# :bug: Some additional test cases for Godot

The Godot test suite can't test shutdown/startup. This repo contains some personal lifecycle related test cases.

## :hammer: Run

Tested with python 3.14, no additional deps required.

```shell
python test.py "../godot/bin/godot.linuxbsd.editor.dev.x86_64.llvm"
```

To permanently configure the Godot path create an `.env` file in the repo root:
```toml
godot_exec="../godot/bin/godot.linuxbsd.editor.dev.x86_64.llvm"
```
