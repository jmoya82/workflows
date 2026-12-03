#!/usr/bin/env bash

# constants
INVENTORY_PATH="$("$ODEV_PATH/src/read_yml.py" --db "$ODEV_PATH/vars.yml" paths inventory)"

# helpers
lower() {
  printf '%s' "${1,,}"
}

CREATE_PYTHON_DESCRIPTION="Create a Python project using a hello-world matrix example"
CREATE_PYTHON_FLAGS=(
  "name,n,Project name,-,-"
  "push,p,Push to GitHub,0|1,1"
)
CREATE_PYTHON_FLAGS_MANDATORY="name,push"

BUILD_PYTHON_DESCRIPTION="Create a Python .venv from the project's requirements"
BUILD_PYTHON_FLAGS=(
  "name,n,Project name,-,-"
)
BUILD_PYTHON_FLAGS_MANDATORY="name"

DELETE_PYTHON_DESCRIPTION="Deletes a $(lower PYTHON) project"
DELETE_PYTHON_FLAGS=(
  "name,n,Project name,-,-"
)
DELETE_PYTHON_FLAGS_MANDATORY="name"

PROGRAM_PYTHON_DESCRIPTION="Program device description"
PROGRAM_PYTHON_FLAGS=(
  "devices,d,Comma-separated list of device indices,-,-"
  "name,n,Project name,-,-"
  "hosts,,Target host or group from ${bold:-}$INVENTORY_PATH/hosts_$USER${normal:-} (default: local),-,local"
)
PROGRAM_PYTHON_FLAGS_MANDATORY="devices,name"

RUN_PYTHON_DESCRIPTION="Run a Python project using its .venv and selected configuration"
RUN_PYTHON_FLAGS=(
  "name,n,Project name,-,-"
  "config,c,Experiment configuration file,-,-"
)
RUN_PYTHON_FLAGS_MANDATORY="name,config"

VALIDATE_PYTHON_DESCRIPTION="Validate description"
VALIDATE_PYTHON_FLAGS=(
  "devices,d,Comma-separated list of device indices,-,-"
  "flag1,a,Flag 1 description,1-8,1"
  "flag2,b,Flag 2 description,8|16,8"
)
VALIDATE_PYTHON_FLAGS_MANDATORY="devices,flag1,flag2"
