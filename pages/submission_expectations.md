---
title: Device submission expectations
permalink: submission_expectations.html
---
These are the standing expectations for every device submitted to [devrel-ext](https://github.com/LineageOS/devrel-ext). They add
to the [Device Support Requirements](https://github.com/LineageOS/charter/blob/main/device-support-requirements.md),
which every submission must also meet. Read both in full before you submit.

If Developer Relations sent you here, you failed to meet some of the specific requirements below

Fix all of them before you update the ticket or re-apply.

{% include alerts/important.html content="We do not perform an in-depth review for any submission that fails to meet these requirements." %}

## Maintainer expectations

These apply to you, the person submitting and maintaining the device.

All submissions must comply with the LineageOS [device support requirements](https://github.com/LineageOS/charter) in our project Charter.

Prospective maintainers must attest to having completed a full pass on their device(s) of all Charter-required features.

### 1. Communication

1. Write your own replies. Do not answer us with an LLM. We receive many fully LLM-generated
   submissions every day, and we ignore submissions or responses to feedback that are clearly LLM-written.
2. Do not paste our feedback into an LLM and send back whatever it produces. Understand what we
   asked for, then fix it.

### 2. Ownership and understanding

1. Trees submitted must either be your own work, or you must have made meaningful contributions
   and demonstrate a thorough understanding of their implementation. Building upon existing trees and kernels or collaborating
   with other developers is acceptable, but submitting someone else's work with only minor modifications is not acceptable.
   You must be capable of independently maintaining all submitted trees.
3. If someone else created the majority of a tree you are submitting, they MUST be involved in the submission.
   For example, if one person wrote the kernel and another wrote the device and vendor trees, both people
   should submit together and be listed as maintainers in the submission.
5. Do not submit trees that are entirely LLM-generated. If you do not understand your tree, do not
   submit it. You must be able to explain and justify any line in it during review.
6. Any LLM use must follow our [AI policy](https://github.com/LineageOS/charter/blob/main/ai-coding-assistants.md),
   including the `Assisted-by: LLM` commit trailer on every commit an LLM helped with.

## Repository expectations

These apply to every repository you submit: device, common, vendor, and kernel trees.

### 3. Existing support

1. Do not duplicate or replace existing support. If the organization already has a common tree for
   your OEM and platform, your device tree must inherit from it. Do not submit a standalone tree,
   and do not submit a rewrite of the common tree. Add what your device needs to the existing
   common tree, in linear commits on top of its history.

   For example, a new Motorola SM8550 device must inherit from
   [android_device_motorola_sm8550-common](https://github.com/LineageOS/android_device_motorola_sm8550-common).
2. For any repository that already exists in the organization (common device trees, common
   kernels, hardware repositories, `tools/extract-utils`, etc.), push your changes for review on
   [Gerrit](https://review.lineageos.org) with a topic named after your device, so they can be
   tracked together. For example:
   `git push gerrit HEAD:refs/for/<branch>%topic=<codename>`.
   List the Gerrit topic in your submission.
3. The fastest route to acceptance: start from an existing quality tree in the LineageOS
   organization for a similar platform. Rebrand it, then add and tailor your device's needs in
   small, modular commits.
4. Your device must use a codename that has never received official builds. `lineage.dependencies`
   may only reference repositories in the LineageOS organization.

### 4. Git history and authorship

1. Your history must show that you can do the work. We reject single-commit trees, and even 20
   commits is probably too few.
2. Your history must be clean. That means:
   * No revert, re-revert or revert-revert chains: squash each fixup into the commit it fixes
   * No merges from other branches or repositories
   * No history from other ROMs
   * Nothing the charter forbids, anywhere in history: SELinux permissive, proprietary blobs
     committed to the device tree, prebuilt kernels on non-GKI devices, etc.
3. Every commit you did not write must keep its original author. Before committing, search
   [Gerrit](https://review.lineageos.org) for the same or a similar change. If one exists, reuse its
   author, date, Change-Id and commit message exactly, e.g.
   `git commit --author="Name <email>" --date="<original date>"`. We reject submissions that strip
   or rewrite someone else's authorship. The sole exception to this is when you've made tangible
   modifications to the original intention of function of the commit, in which case a brief snippet
   as shown below can be appended above the trailing Change-Id:
   ```
   [$yourUsername: Make $change, and do $thing.]
   ```
5. Commit messages must be short and meaningful, and in the style of `<component>: <summary>` which is used across
   the organization. This issue is especially prevalent on LLM-based submissions. LLMs tend to be long-winded, and
   include useless test-cases or notes.
6. Do not submit changes with copious extraneous comments. Only comment code if the logic is non-obvious
   upon reading.
8. Do not add your own `Signed-off-by:` line to a direct cherry-pick without a reason. If you
   took a commit as-is, keep its original message and trailers unchanged.

### 5. Licensing and copyright

1. New files and net-new commits must use SPDX headers with no year. Credit The LineageOS Project
   and any other relevant parties (e.g. The Android Open Source Project, your OEM), per the charter's
   [Copyrights](https://github.com/LineageOS/charter/blob/main/device-support-requirements.md#copyrights)
   section. See this
   [example](https://github.com/LineageOS/android_device_ayn_odin2thor/blob/cc40a46f269f753fe926cce660b8ec8697e8746d/device.mk#L1-L4):

   ```
   #
   # SPDX-FileCopyrightText: The Android Open Source Project
   # SPDX-FileCopyrightText: The LineageOS Project
   # SPDX-License-Identifier: Apache-2.0
   #
   ```

2. Never remove existing copyright holders from a file. You may only add copyright holders.
3. Kernel contributions must be GPLv2. Android contributions should be Apache 2.0.

### 6. Device tree

1. Keep the tree sorted. Alphabetize where possible (makefile variables, `PRODUCT_PACKAGES`,
   manifest and SELinux entries). Put files in sensible folders.
2. Do not commit proprietary blobs to the device tree. Blobs belong in the vendor tree.
3. SELinux must be `Enforcing`, and builds must be `-userdebug` build type.

### 7. Vendor

1. The vendor tree MUST be generated entirely by your extraction script. Hand-made or hand-edited
   vendor trees are not accepted.
   * For LineageOS 23.2 and newer, that script MUST be a Python-based `extract-files.py`, built on
     `extract_utils` from `tools/extract-utils`. Shell-based extraction scripts are not accepted.
   * Devices MAY ship their own extraction implementation instead of the common `extract_utils`,
     but this is highly discouraged. It must still generate the whole vendor tree, and your wiki
     page must document how to run it.
2. Running that script against an existing install MUST reproduce an exact copy of your vendor
   tree. Any blob fixups or patching belong in `extract-files.py`, not in manual commits to vendor.
3. Use the common fixups wherever possible: `lib_fixups` and the `lib_fixup_*` helpers from
   `extract_utils.fixups_lib`, and the `blob_fixup` helpers from `extract_utils.fixups_blob`.
   If the common utils cannot do the fixup you need, add support for it to `tools/extract-utils`
   on Gerrit rather than reimplementing it in your device's `extract-files.py`.
4. Group `proprietary-files.txt` under section headers, sorted within each section
   (`tools/extract-utils/sort-blobs-list.py` does this for you).
5. In `proprietary-files.txt`, note the source of the default blobs at the top of the file.
6. Any blob taken from a source other than the default ("kanged" blobs) MUST:
   * Sit under a section header that names its source build fingerprint, in the form
     `## <Section> - from <fingerprint>`
   * Be pinned to the SHA1 of the original file
   * Be double pinned if it is also fixed up: the SHA1 of the original file, then the SHA1 of the
     file after fixups

   For example:

   ```
   ## Bluetooth HAL - from onn/jarvis/SNA:14/URO4.260304.092/16202347:user/release-keys
   vendor/lib/libbt-vendor_qca.so:vendor/lib/libbt-vendor.so;FIX_SONAME|207ecd1471e31f53d529ee1ee98f94546c708366|2696d38036566131469c35137ffd982f785deea6
   ```
7. Do not ship legally problematic files. You cannot ship any file matching these patterns:

   ```
   *.lic
   libmegface*
   libmegjpeg*
   libmegskeleton*
   libmegvii*
   libmgbeauty*
   libmgface*
   ```

   Gerrit has shims for some of them, so search there and use a shim where one exists. Never ship
   Megvii or SenseTime blobs.
8. Non-PIE (position-independent executable) blobs are not allowed.

### 8. Kernel

1. No "rice". That means no speculative backports, performance tweaks, unproven or untested
   patches, custom governors or I/O schedulers, non-stock clocks or voltages, sound control,
   wakelock blockers, etc. Your kernel must comply with the charter's
   [kernel section](https://github.com/LineageOS/charter/blob/main/device-support-requirements.md#kernel).
2. If a common SoC kernel exists, base your kernel on it, for example `android_kernel_qcom_sm8550`,
   `android_kernel_qcom_sm8550-devicetrees` and `android_kernel_qcom_sm8550-modules`, then add only
   your device's needs on top. If a patch of yours would help the whole platform, submit it to the
   common kernel on Gerrit. Once merged, every device on that platform benefits.
3. A standalone kernel needs a good reason, or no common kernel for your platform. In that case:
   * Base it on the closest ACK (Android Common Kernel) tag
   * Import your OEM's source drop on top in clean commits, split by subsystem or driver, never as
     one giant tarball commit
   * If your OEM publishes full git history (e.g. Motorola), you may instead merge their upstream
     tags on top of the common kernel
4. Non-GKI devices must build their kernel from source, and prebuilt kernels are not accepted. GKI
   devices must build every feasible module from source, using one of two approaches:
   * Build the whole kernel inline from a full Bazel (Kleaf) kernel tree, as the
     [Amlogic devices](https://github.com/LineageOS/android_device_amlogic_ohm/blob/lineage-24.0/BoardConfig.mk#L19-L21)
     do.
   * Use Google's prebuilt GKI image and build only the vendor modules from source, as the
     [Pixels](https://github.com/LineageOS/android_device_google_shusky-kernels) do.
5. Do not spoof the kernel version reported by `uname`. If the BPF loader needs a newer kernel
   version than yours reports, set the `ro.bpf.kver_override` property in your device tree's
   `product.prop` instead, for example:

   ```
   # eBPF
   ro.bpf.kver_override=5.10.239
   ```

## Resubmitting

Once you have fixed everything, reply-all to the original submission ticket in your own words, so
everyone on the thread stays copied. Include links
to the updated repositories and a short summary of what you changed. Do not start a new thread.
