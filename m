Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4792.1798097484805280499
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xRjDbJeq;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so418713c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097484; x=1798702284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xIVLPfyrgOIBpHgUwqv+enPFF3+LAupMOs/4QIHX0ws=;
        b=xRjDbJeqL0L9PqCByXw2qfEwguh+gnRhf08S98C11Qwmb9aau+2Ary+SlHEv1+lg3v
         l9Jk6iucdpIeWE59AE8TT1F6G4s75/p/o9ItGkxkHSHbfpU3dVU7MKl9o+mit5yP6sNd
         61pBAv49r/7o4GXrlU6bmkaToCRBlVCHwb21ACkjT4R6zaTC+9quhucqRSmc3RcnBIuB
         gPidLMYga2EDwiXGHkgpeFF1sqN4y3UCj3kvtvA3UbjUKtK+jR5d0pvuIHYg56/Day7n
         URWBc21r6oIeBKu/1bbnfzF2Yxn4uhsekLqEgfDEHqJTAu69YgAx1owrxR0+cA0C9JTL
         5xKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097484; x=1798702284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xIVLPfyrgOIBpHgUwqv+enPFF3+LAupMOs/4QIHX0ws=;
        b=M3YxqX4e30tZ9VsiyzctrmTjVF+O2qD3wUjvd62bQ0FYdFivZl05/hWAqn7GEZRmdJ
         5QTEElQpA2hlCm9U/tB8+wYI00k10j9dbWtxliUV12LtueIITP6XR9xAFI4E2f+pBwK/
         ODwVljTwk53cl6Wso5PndRS092h3LbL18WIFRFWH0d588/Altgi5yC8eZXi8mQqsNkJh
         KVaYXuWS/B0B98NY8XMIxlOO9Fso3cAOLcaxs/5DcVyvmSNnpt1ET21fKNH/PKlFmEPS
         LCgfrFn2OX1FLZoy3sW/fu3wT612CHGN06mvSCojuWcNSOuzDqPF8J8IsXN/f+kNWLXo
         FbRQ==
X-Gm-Message-State: AB4q+uFeaHxGw63HfM+DSZOn6z2/Oh2tv4M2R46MzgrDD1bz562TNe6X
	jkfAwzyEiru54P4oSXVDhHfvPf8BWI9y2NMCVl7yCcVY0j/yYcPOpVHlew/X6tz4tYA/RxpE
X-Gm-Gg: AZFdTZermrHOfEykpo9dR1PU7rVmBuYYwQs647iN1ENmSg6a/Nkx+9Nsd8qYpx/yRdm
	bWfuoSWojKEWOK2Ky0f/huOJhNpIbvuXH1LNXIn4pgNpGCbGuT7Fo7FVG7K6wboRAfUS0zyw9pg
	Sf3vQs0tUd5gbIV8HsIws5ELcYN2141g++Z9PFped5t4Tidk4dCr9ZO1VIQ61I2JKFp43Rp5WQP
	HNrhl5NRni+viJPrardlin6QehHClxzK+kvpcqo0EdN8Wa8LgJJMRbaknUeRTCDcsX48LlXtP8c
	psuxoYkW2qyx7Xd62N9w/7Gx+gSgILdcDQG/79Ly8G//JvdFKGDtpNOioiTI/VYNXkcWBdAKvBO
	jSy9oFVrSkyy5T/O5KXiDsM8kQzDnuek0ayBoSC9tr+1SO6r/klrJx0d6hEGgo8dyWAOhotjfeP
	DZqgpsxfHc5ax3v7MtKu253pw9ihH+jBjFCSsOgYBz87g3IFf4l6hJdtIQ4qEn/v25ucT1d6ytQ
	AXyYCdVN6gWA9397iuTfvtOEM3USSopCZjmcx3W3Hiw2wGXmuKNKfJS2/yIddOIEprL6/97gnNB
	bK1kFPi/ik7iHIdGHdUYy+4EOhY51fLSQi44aN0z8I7HPkLg8KQMJ+1fBPvC+E/gWeKaFLd5iwO
	l8wButJrpNKXlCUS90sH2xW/LVChXUhzVqyWpIObSGB5CJv5TMaoFYgzVMMEeQmuZwIBNw2/NLp
	oAwkABWf5dSFtXQm+NOkxVB16GmoLaz57tztv6Gj+NzptUnWREuLTVNXgLshWRCuKNPl4VG+FVH
	dIlZpbpE+d9FCgSOKdV2ChTFTRc4RoE8YUwe1j1Vsb6FrRn+Ky6HBQK/XuK4TV8SIoxcgrTWOOr
	GIhMgaKyVbiRYmvlVp5EUi4Jwg==
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr7792396c88.10.1798097483844;
        Wed, 23 Dec 2026 23:31:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 00/17] meta-oe: Recipe upgrades
Date: Wed, 23 Dec 2026 23:31:05 -0800
Message-ID: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134982
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

Security related:
- libmikmod 3.3.18 fixes out-of-bounds reads and writes with crafted
  module files.
- rabbitmq-c 0.18.2 fixes a use-after-free of the client properties.
- libplist 2.9.0 hardens the parsers and the C++ bindings.
- tomlplusplus 3.5.2 fixes a buffer overflow in the formatter.

Others to note:
- bcu: upstream removed the 1.1.134 tag and rewrote master, so the
  current SRCREV can no longer be fetched from there.
- tbb 2023.3.0 is on a new upstream branch, onetbb_2023.3.
- pcp 7.2.4 includes our libvalkey parallel build patch, so it is
  dropped.
- opencl-headers, opencl-clhpp and opencl-icd-loader are upgraded
  together.

Built in Yoe CI (glibc and musl world builds, ptest runs). CI does not
enable the opencl distro feature, so opencl-icd-loader was built
separately for qemux86-64, with clinfo and clpeak.
The series applies on master 05bc2d66d5.

Khem Raj (17):
  exiftool: Upgrade 13.69 -> 13.70
  gsoap: Upgrade 2.8.148 -> 2.8.149
  libmikmod: Upgrade 3.3.17 -> 3.3.18
  libplist: Upgrade 2.8.1 -> 2.9.0
  libsodium: Upgrade 1.0.22 -> 1.0.23
  zabbix: Upgrade 8.0.0 -> 8.0.1
  bcu: Upgrade 1.1.134 -> 1.1.135
  castxml: Upgrade 0.8.0 -> 0.9.0
  inotify-tools: Upgrade 4.26.298 -> 4.26.302
  opencl-headers: Upgrade 2026.05.29 -> 2026.12.21
  opencl-clhpp: Upgrade 2026.05.29 -> 2026.12.21
  opencl-icd-loader: Upgrade 2026.05.29 -> 2026.12.21
  pcp: Upgrade 7.2.3 -> 7.2.4
  python3-psycopg: Upgrade 3.3.10 -> 3.3.11
  rabbitmq-c: Upgrade 0.18.1 -> 0.18.2
  tbb: Upgrade 2023.2.0 -> 2023.3.0
  tomlplusplus: Upgrade 3.5.1 -> 3.5.2

 ...bitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} |  3 +-
 .../{zabbix_8.0.0.bb => zabbix_8.0.1.bb}      |  2 +-
 ...26.05.29.bb => opencl-clhpp_2026.12.21.bb} |  5 +-
 ....05.29.bb => opencl-headers_2026.12.21.bb} |  3 +-
 ....29.bb => opencl-icd-loader_2026.12.21.bb} |  3 +-
 ...ibsodium_1.0.22.bb => libsodium_1.0.23.bb} |  2 +-
 .../{castxml_0.8.0.bb => castxml_0.9.0.bb}    |  3 +-
 .../{exiftool_13.69.bb => exiftool_13.70.bb}  |  2 +-
 ...pg_3.3.10.bb => python3-psycopg_3.3.11.bb} |  2 +-
 .../tomlplusplus/tomlplusplus_git.bb          |  4 +-
 .../{libplist_2.8.1.bb => libplist_2.9.0.bb}  |  8 +--
 ...ibmikmod_3.3.17.bb => libmikmod_3.3.18.bb} |  2 +-
 .../bcu/{bcu_1.1.134.bb => bcu_1.1.135.bb}    |  2 +-
 .../{gsoap_2.8.148.bb => gsoap_2.8.149.bb}    |  2 +-
 ..._4.26.298.bb => inotify-tools_4.26.302.bb} |  2 +-
 ...cp-native_7.2.3.bb => pcp-native_7.2.4.bb} |  0
 meta-oe/recipes-support/pcp/pcp.inc           |  3 +-
 ...red-objects-depend-on-their-symlinke.patch | 53 -------------------
 .../pcp/{pcp_7.2.3.bb => pcp_7.2.4.bb}        |  0
 ...load-Only-use-glibc-malloc-extension.patch | 31 +++++------
 .../tbb/{tbb_2023.2.0.bb => tbb_2023.3.0.bb}  |  5 +-
 21 files changed, 43 insertions(+), 94 deletions(-)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} (83%)
 rename meta-oe/recipes-connectivity/zabbix/{zabbix_8.0.0.bb => zabbix_8.0.1.bb} (97%)
 rename meta-oe/recipes-core/opencl/{opencl-clhpp_2026.05.29.bb => opencl-clhpp_2026.12.21.bb} (79%)
 rename meta-oe/recipes-core/opencl/{opencl-headers_2026.05.29.bb => opencl-headers_2026.12.21.bb} (80%)
 rename meta-oe/recipes-core/opencl/{opencl-icd-loader_2026.05.29.bb => opencl-icd-loader_2026.12.21.bb} (93%)
 rename meta-oe/recipes-crypto/libsodium/{libsodium_1.0.22.bb => libsodium_1.0.23.bb} (82%)
 rename meta-oe/recipes-devtools/castxml/{castxml_0.8.0.bb => castxml_0.9.0.bb} (75%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.69.bb => exiftool_13.70.bb} (94%)
 rename meta-oe/recipes-devtools/python/{python3-psycopg_3.3.10.bb => python3-psycopg_3.3.11.bb} (86%)
 rename meta-oe/recipes-extended/libimobiledevice/{libplist_2.8.1.bb => libplist_2.9.0.bb} (91%)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb} (90%)
 rename meta-oe/recipes-support/bcu/{bcu_1.1.134.bb => bcu_1.1.135.bb} (94%)
 rename meta-oe/recipes-support/gsoap/{gsoap_2.8.148.bb => gsoap_2.8.149.bb} (94%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.298.bb => inotify-tools_4.26.302.bb} (94%)
 rename meta-oe/recipes-support/pcp/{pcp-native_7.2.3.bb => pcp-native_7.2.4.bb} (100%)
 delete mode 100644 meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
 rename meta-oe/recipes-support/pcp/{pcp_7.2.3.bb => pcp_7.2.4.bb} (100%)
 rename meta-oe/recipes-support/tbb/{tbb_2023.2.0.bb => tbb_2023.3.0.bb} (96%)

