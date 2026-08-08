# SR Flip-Flop Verilog Project

## Overview

This project implements an SR (Set-Reset) Flip-Flop using Verilog HDL.

An SR Flip-Flop is a basic sequential circuit used to store one bit of information.
It has two inputs:

- S (Set)
- R (Reset)

and two outputs:

- Q
- Qbar

## Features

- Verilog HDL implementation
- Clock-controlled operation
- Testbench simulation
- Waveform verification

## Truth Table

| S | R | Q(next) | Operation |
|---|---|---------|-----------|
|0|0|Previous State|Hold|
|0|1|0|Reset|
|1|0|1|Set|
|1|1|Invalid|Forbidden State|

## Project Structure
