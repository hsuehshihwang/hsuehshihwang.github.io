---
layout: default
title: RDK-B Experience
description: An introduction to RDK-B and Ralph Wang's broadband gateway software integration experience.
---

# RDK-B

## What is RDK-B?

- A software framework for broadband devices.
- Used in routers, gateways, and other broadband products.
- Provides a common foundation for device management.
- Supports networking services and platform integration.

## Fundamental Idea

- RDK-B is a reference software stack for broadband gateways.
- It runs on top of embedded Linux and works with the device hardware.
- It provides common platform services and broadband functions.
- Product teams add board support, drivers, configuration, and customer-specific features.
- The goal is to reuse a common software foundation across different gateway products.

## Basic Organization

- **Hardware:** The chipset, board, memory, and broadband interfaces.
- **Embedded Linux:** Provides the kernel, drivers, and basic system functions.
- **RDK-B platform:** Provides common broadband services and platform components.
- **Product software:** Adds hardware adaptation, configuration, customer features, and product-specific integration.

## Relationship to Other Projects

- **RDK-B:** Provides the broadband gateway software framework.
- **OpenEmbedded and [Yocto](/pages/yocto/):** Provide the build system and metadata used to create embedded Linux images and packages.
- **Broadband Forum:** Defines broadband standards and specifications.
- RDK-B can use OpenEmbedded/Yocto for its build process and can implement standards defined by the Broadband Forum.
- These projects work together, but they have different roles.

## Why is it useful?

- It supports broadband gateway development on different hardware platforms.
- It can reduce repeated software development work.
- It helps make device behavior more consistent.
- It provides a foundation for integrating broadband services.

## Organization

- RDK-B is part of the larger RDK open-source software ecosystem.
- The RDK community includes broadband operators, hardware vendors, software developers, and technology partners.
- Different members contribute platform components, hardware support, software integration, and product features.
- This community-based model helps companies share a common broadband software foundation.

## How did I use it?

I worked with RDK-B as part of broadband gateway software development and integration. My work included:

- Developing RDK-B software for XGS-PON gateway projects.
- Developing GPON/XGPON gateway software for MediaTek/Airoha solutions.
- Integrating broadband networking functions with the device platform.
- Investigating software issues across hardware and SDK layers.
- Working with OpenWrt-based and RDK-B-based SDK environments.
- Testing and adapting software for customer and product requirements.

## Project Experience

My RDK-B experience includes XGS-PON, GPON, and XGPON gateway projects. I worked with software integration, platform development, issue resolution, and hardware-specific adaptation.

## What I contributed

I helped integrate broadband gateway functions into product software and worked across the platform, networking, and hardware layers to make the product stable and ready for further testing.
