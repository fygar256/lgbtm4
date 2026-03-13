#!/usr/bin/env zsh

# Brainfuck runtime for zsh
typeset -a tape
for i in {1..30000}; do tape[$i]=0; done

ptr=1
