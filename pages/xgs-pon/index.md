---
layout: default
title: XGS-PON Introduction
description: A brief introduction to XGS-PON broadband fiber access and Ralph Wang's gateway software experience.
---

# XGS-PON

## What is XGS-PON?

- XGS-PON means **10-Gigabit-capable Symmetric Passive Optical Network**.
- It is a fiber access technology for broadband networks.
- It provides the same nominal data rate in the downstream and upstream directions.
- It is commonly used for fiber-to-the-home and other fiber access services.

## Basic Organization

- **OLT:** The optical line terminal connects the operator network to the fiber access network.
- **Passive optical splitter:** Shares one fiber connection with multiple customers without active electronics.
- **ONU or ONT:** The customer-side device converts the optical signal into Ethernet and other network services.
- **Gateway software:** Provides routing, firewall, Wi-Fi, management, and other customer functions.

## How does it relate to my work?

My work included software development and integration for XGS-PON gateway projects. The gateway software used embedded Linux platforms, OpenWrt-based SDKs, and RDK-B-based SDKs.

The work involved platform integration, networking functions, product requirements, testing, and issue resolution.

## Related Topics

- [OpenWrt Experience](/pages/openwrt/)
- [RDK-B Experience](/pages/rdk-b/)
