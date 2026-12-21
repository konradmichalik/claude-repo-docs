---
name: Tier M split of an overflowing CLI README
tags: [tier, cli, catalog]
runs: 3
allowed_tools: [Read, Glob, Grep, Write, Edit]
---

The README of my CLI tool `revkit` has grown to 191 lines and contains four
reference tables (output shapes, comment filters, check logs, re-request
behaviour). Restructure it. It should stay readable but nothing should get lost.
