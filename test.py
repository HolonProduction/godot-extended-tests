import glob
import os.path
import subprocess
import difflib
import sys
import tomllib

def run_suite() -> int:
    godot_exec = None

    throw = "--throw" in sys.argv
    failed = False

    if "--flatpak" in sys.argv:
        godot_exec = "flatpak run org.godotengine.Godot"
    elif len(sys.argv) > 1 and not sys.argv[1].startswith("--"):
        godot_exec = sys.argv[1]
    elif os.path.exists("./.env"):
        with open("./.env", "rb") as env_file:
            godot_exec = tomllib.load(env_file).get("godot_exec", None)

    if not godot_exec:
        raise ValueError("No Godot executable specified. Pass one via the first cmd arg, or create a .env file with godot_exec=<...>")

    for test_file in glob.glob("./projects/*/test.out"):
        test_dir = os.path.dirname(test_file)
        with open(test_file, "r") as file:
            lines = file.readlines()
        cmd = lines[0]
        del lines[0] # cmd
        del lines[0] # ---
        expected_res = "".join(lines).strip() + "\n"

        cmd = cmd.replace("$godot$", godot_exec).replace("$dir$", test_dir)
        res = subprocess.run(cmd.split(), capture_output=True).stdout.decode("utf8").strip() + "\n"

        if res == expected_res:
            print(f"Test case {test_file}: COMPLETED")
        else:
            print(f"Test case {test_file}: FAILED")
            diff = difflib.unified_diff(
                expected_res.splitlines(keepends=True), res.splitlines(keepends=True), fromfile="Expected", tofile="Result"
            )
            print("".join(diff), end="")
            failed = True
            if throw:
                raise Exception("Test failed")
    
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(run_suite())
