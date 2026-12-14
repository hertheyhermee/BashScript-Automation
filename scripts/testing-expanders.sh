#!/usr/bin/env bash

NAME="Azeez"

echo "${NAME}"
echo "${NAME:-Guest}"
echo "${NAME:=Azeez}"
echo "${NAME:?Name is required}"
echo "${#NAME}"