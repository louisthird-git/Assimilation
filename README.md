# Assimilation (Private Source Repository)

This repository contains the source files for the Fallout 4 mod **Assimilation**.

## Contents
- `/` – Assimilation.esp plugin file
- `/Scripts` – .pex Papyrus compiled executable files
- `/Scripts/Source` – .psc Papyrus source scripts
- `/Sounds` – .wav sound files
- `/Textures` – .dds texture files

## Build Notes
BA2 packaging and 7z final archives handled externally via Archive2 and 7-Zip.

For user-facing info, see the public docs:
👉 [Assimilation-Docs](https://github.com/louisthird-git/Assimilation-Docs)

Quest Architecture

```mermaid```
flowchart TD
    Main["Main"]
    Physical["Skin<br/>Hair<br/>Face<br/>Body<br/>Apparel<br/>FEV"]
    Assimilation["Assimilation"]
    Gift["Gift"]
    Theft["Theft"]
    ClosestBoss["Closest Boss"]
    Retribution["Retribution"]
    Player["Player"]
    Hotkeys["Hotkeys"]
    AAF["AAF"]
    Talk["Talk"]
    Help["Help*"]
    Companion["Companion"]
    ClosestEnemy["Closest Enemy"]
    Behavior["Behavior"]
    Ending["Ending"]
    Overseer["Overseer"]
    Observation["Observation"]
    HitSquad["Hit Squad"]
    LateOverseer["Late Overseer"]

    Main --> Assimilation
    Main --> Physical
    Main --> ClosestBoss
    ClosestBoss --> Retribution
    Assimilation --> Gift
    Assimilation --> Theft
    Assimilation --> Overseer
    Assimilation --> Observation
    Assimilation --> Retribution
    Player --> Behavior
    Hotkeys --> Talk
    Hotkeys --> ClosestEnemy
    ClosestEnemy --> Behavior
    AAF --> Behavior
    Talk --> Gift
    Talk --> Help
    Talk --> Companion
    Retribution --> HitSquad
    Overseer --> LateOverseer
    Overseer --> Retribution
    Behavior -->|affect| Main
    Talk -->|affect| Main
    Behavior --> Ending
    Behavior --> Retribution
    Ending -->|affect| Main
```mermaid```
