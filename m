Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4794.1798097485821654311
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mH/AWn4l;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1724884c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097485; x=1798702285; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3eO5eW2HieLa9tNfJADew5hCCSE1X4Hor9e/6qRA4Q=;
        b=mH/AWn4lop5clL1qh2t29yMWKXfqrQZQ+V0f85fgdM0Mq0S7rqgRLMQ+S6SSecJx3/
         usILj/SbLJjEn4F3PChZMPPQMMwTb31JreNugMsKjFvi+ISgr89X42D2XBige57pQYTC
         UMAUe7NL0u/l/koBeuKDLzeroEMyxI+dt1hVur3a9y9ga93iI3qNbO1YGE7fIBguyM4B
         wY+PnJUhksnaEFZpe25wd36vNy9KjnbCS51XB3vpNeR8kJneHxIVI4LRmU3MI+bEb2t1
         uH+Ehqv+gwBWAhzwPG3TixxNEB3hfOmZpvlTdIX5MKa9uClTAuBb9wt4p91XT6zIdrXl
         lCUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097485; x=1798702285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p3eO5eW2HieLa9tNfJADew5hCCSE1X4Hor9e/6qRA4Q=;
        b=GK0oMbxoGrYi7tNp4fKhf06fmrIPPwmlJsKjY/tdM3Q0Rdx7poY9VHLsD53a47jxpf
         OCQWuuzfqV/V7fo4+rq1PNzFBGsyA4D75zn8BPmMmuflAMwCgB/X8a5gC8S4rJRU226C
         Xka8xltq/iuMzGDn2nr0wAyxD01RPHFmkf0ais0sMk7TLlvGLJolr+8/aFtCZvRcINri
         9ePZa+N1Y486udwoHzh1UkklzXIFHNc4A1scgo1zZnPrurnjVSpvBf4Abtw7MSDl5PES
         d1Cb0Lo+H/LTQMMjYh7U/JZEqbtnIF+k8gJyCg1XaOZ0/egnkZt8ZJlFUX8ctka0Bvw2
         D1cg==
X-Gm-Message-State: AB4q+uGsy9T1W5uoZ9ckpvUN61k0X6VPaP008LwgmdGtoEVxl4tyab/0
	W9YpeWFqTIp5lxHj+pfWBtyEufG0jqsxDoj5s8fbkuUY1ltVQz5+6bVd7HIRbQL0ato6ua9L
X-Gm-Gg: AZFdTZdDihy6atzpGU+H9TvkQQt5BG73bgIEhaz+Bv4NdaWHOLLmlrNQc1ZSxe9xKmn
	OLkkw+Ph/UCmBQTQLQFX904jy681CldM2V9uK0aynF/rmODx3kaOSp+1feAxwWcOQmt6aKWnyyG
	KEiO1O3D3dHOC9AivJh2fMj7f8XpgY226CNxaQgKZ67G6UCrXlqKLfTV7W/gm8Sof0Vc0kGO/8Y
	gGptK+tky4+RGhpMCrYR9UyY9eHGZoGb8mvBGUhjuHI10hr2YraWuQbtv9At6KjUxITFka3fzQL
	KJ+EtCj3gfv2/LiEHlqnAXXmt28U40R3qW4TTl1h5w4t10cHQfxmTvxgN3/DCLnUEdJuTuQdH9H
	9nsDsUwxnXTBjNGafZBp/JB99vR7Or9EYkbLkQNN91BEClLl27LPnictVIZ35DtsppCKNsHNNe7
	vWmJDpdDsnyS6KwXnedpzN8palunD9aUEr/nADSsTuMpikLAvdUAGQ58yJxiYLoOfGkAYq9tXJI
	A5bcSFDURd5E6xvXE63coIFG/w/eJKgatqcxT+3PqHt0W7Il1obyXYoWyopaXBm1U3rkBDSx9Rg
	VM5pIKJB+oSR7Db1iu33Cpbk4e0Xq6iazrLcS/RUPWl8Qjb5G2zCrvDhzseB8kMAeHJwWxDsgkI
	ew+tkaQtk9znS4eBixkbL/PcnO0mO32e3XZ2l4wQYEgCinF3Uxy1JloECMw4zi1BBwhYbQG8wiF
	dxK3zRIaTREvLmW+gesHcSa0OUNRUTw9JMSBKO/Q9t1guSmDjg26Mh97t5LzfMLHSO/q30wY4Gt
	XN1qM1k1n0a8bgp3QUGfAEvanCTu0FYuVbJDe3yn/+dGQvV/IYYM5yzG+7rZgGh2iUyKQTCARjM
	gm/sAsJM/GY/UTNxFnVstWQ5rA==
X-Received: by 2002:a05:7023:e5a:10b0:1b7:7b9a:d6a1 with SMTP id a92af1059eb24-1c9ba16a5dfmr7151831c88.26.1798097485014;
        Wed, 23 Dec 2026 23:31:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm47076871c88.14.2026.12.23.23.31.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 0/4] meta-networking: Recipe upgrades
Date: Wed, 23 Dec 2026 23:31:18 -0800
Message-ID: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134985
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

- wireshark 4.6.11 is a security release for 17 advisories
  (wnpa-sec-2026-150 to wnpa-sec-2026-166, CVE-2026-152830 to
  CVE-2026-152845 and CVE-2026-153957). It stays on the 4.6 series; the
  5.0.1 upgrade on the list is a new major version.
- nbdkit 1.49.7 fixes the ip filter: deny=loopback did not block
  connections from 127.0.0.1.
- tayga 0.9.7 changes behaviour: SIGHUP reloads the map file instead of
  ending the process, and the systemd service has a new state directory.
- tailscale 1.106.8 backports support for new machine key types.

Built in Yoe CI (glibc and musl world builds).
The series applies on master 05bc2d66d5.

Khem Raj (4):
  nbdkit: Upgrade 1.49.6 -> 1.49.7
  wireshark: upgrade 4.6.10 -> 4.6.11
  tailscale: Upgrade 1.106.7 -> 1.106.8
  tayga: Upgrade 0.9.6 -> 0.9.7

 .../tailscale/{tailscale_1.106.7.bb => tailscale_1.106.8.bb}  | 2 +-
 .../tayga/{tayga_0.9.6.bb => tayga_0.9.7.bb}                  | 4 ++--
 .../nbdkit/{nbdkit_1.49.6.bb => nbdkit_1.49.7.bb}             | 2 +-
 .../wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb}    | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.7.bb => tailscale_1.106.8.bb} (98%)
 rename meta-networking/recipes-connectivity/tayga/{tayga_0.9.6.bb => tayga_0.9.7.bb} (89%)
 rename meta-networking/recipes-support/nbdkit/{nbdkit_1.49.6.bb => nbdkit_1.49.7.bb} (96%)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb} (98%)

