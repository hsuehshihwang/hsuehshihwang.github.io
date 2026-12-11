---
layout: default
title: Yocto Project Introduction
description: A simple introduction to the Yocto Project, OpenEmbedded, BitBake, and Ralph Wang's embedded Linux experience.
---

# Yocto Project

## What is Yocto?

- The Yocto Project is an open-source project for building custom Linux-based systems.
- It is used for embedded devices such as gateways, industrial computers, and development boards.
- It creates a complete software image for a specific product and hardware platform.
- It is not a ready-to-use Linux distribution like Ubuntu.

## Basic Organization

- **BitBake:** Executes the build tasks.
- **Recipes:** Describe how to fetch, configure, compile, and install software.
- **Layers:** Organize hardware support, software packages, and product changes.
- **Machine configuration:** Describes the target hardware platform.
- **Image:** The final Linux firmware generated for the device.

## Relationship to OpenEmbedded

- OpenEmbedded provides the core metadata and build foundation used by Yocto.
- Yocto provides a structured project and workflow for using that foundation.
- BitBake reads the metadata and runs the build process.
- Together, they help developers create reproducible embedded Linux images.

## How did I use it?

My experience included embedded Linux BSP development on Ubuntu and Yocto platforms. I worked with ARM-based hardware such as NXP i.MX6 and NVIDIA Jetson Nano, TX2, and Xavier.

My work included platform integration, software adaptation, hardware support, and issue troubleshooting.

## Related Topics

- [RDK-B Experience](/pages/rdk-b/)
- [OpenWrt Experience](/pages/openwrt/)
