Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43043.1796073561265645418
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TU/PlqxZ;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5292967b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073560; x=1796678360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qmkv+SrKrr5Tq40LTaLmyzDp4mx+lfCCDj7JAQmOfT8=;
        b=TU/PlqxZmFbTI+P+13AOVicgoOeqWZrNTSCFbPkRIBtb0c15qQWXtlS7HGYNB4jsrw
         sGrO+7KXxeqCKSJcL3pW0Y6UGhO//E5C9wc/Sx3LrKZDma9bxDDHm/lxPl7Yco5Jsnvh
         c/2w40CWJ6F8ANjhx0CKS9iP4HiCBLSO5sY5DugiA3PH2LLftIAfSliqkJAl4RGdmJYk
         kUiRgIqipvZsRXs0QUv6mmEDGSfr5fNKuU9L+iuTpIRLSkfZBJdDAE8jxxsle7AZVOT+
         jubpQFBycPD5UpAVOWVeHYlox8uTsE5twpR7KfQErgycZqr7tpwAFtpAseepZvdJhnR8
         r5Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073560; x=1796678360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qmkv+SrKrr5Tq40LTaLmyzDp4mx+lfCCDj7JAQmOfT8=;
        b=nQ/EDITiUiiEySwtl5g7v5IQ8XYg5B6HXF7C63QQkbe9y4cWlMbtHBqIIECEorzPoG
         nsmC0SQUrxLUoDVx3XZUj/TKZhPnBq8p0fX6w27PigXq4wGc11cpnARUowyRvwf/WD4+
         vNtUl0m8NL/EoNVO4Ks8jcHHeS+NIxUMlwjIAVggPFoKEfPD4QjKBG7lV2VbXJtgAIpu
         Bpk3qt+U1PoEPgB1mTm9+YLn9uKO8GoFRniUHzEXSvlt369ZQkOfz/A3ugaOEQPQ9q1Q
         l5gpCMklQJ78+nMNApkpzDvf5utDbVgE1CJyWKHMD6cDntMTtrxE752c1rFGKjqKBgHq
         pXDg==
X-Gm-Message-State: APuU4Z/JEn1bcEruhGrrp9go0fGR9pdiXP7ed+0x/+JeBfkS1Vq7scNR
	Wpe8bIyWGyprO7oUUKIQaB4bcPP5vZ/IQiC8VwDny9Vu3lmmEAvQQ6F5wr1tIZXD
X-Gm-Gg: AZFdTZfN7W7GznTbWLR9trdzWGaIFKVnRFnihSsA/auIU3R9pn36erATVkAq2oDIUnR
	wkudc+FBIIkaJK1oXn6o8ZFwfcaGgrH4Y3953tmwayZyi3q3tWDfIYKvLnCaJ0PZ+qnE54a2DWK
	DQC1+3BhDZgM7jAd328MWi7bRDDhxh+r7abOTTyIi4WmXVmHfPt8LJO55I9ztnlivipmueIUr36
	f1VFDx79nJhrFfAbaXEwJdxZOJfHqG9qhUrbh85OYECrHUcxZdEh067fVNul5/Tgf20J/ni8zZ3
	zDwJrj+FE6vfeaaEUFvTQS9nJ7EqymnvAXWGZMe9ur/Yn33+DZVlw7ODzlzwepSKs505f5Ntk/6
	OE50A4Venc4uHQMfFIgiD5HVhlm8tE3Og7baXfrnFaaqTJZ6Cxa4ME4fMhmK0+oSF1zxK4evjWv
	kKi0gYb6q16rGp6L9NTKfEX7an98CMJ5ijo9lg06DhrM2+R/ltzA6rn2cW/gcOdW16nGrG25Z3B
	vvTdK/u3887JkfrWtBP+5zBnX80aQb+jA/LsWQ9e1Ckw2PNvj1ZWd+eUsxw7L93X/2S148EfwFl
	Glyn/hzchWGXgECvaJixc1As8WGmh61jBZZdsbDppRoxJVlQljhm2gz5gqW1JnvyfRzO0TQn/eR
	Cq6chtcx53wderF0saSRy9bN4yP3iCxFcGHkSUjPDyu10+hgP+LiVT+K3K4qHd2JyDwq+uaawOi
	hfV1yg/HV6irAFget+fvUpBWEnPRCjPNbU+LtyN2qI41MVy82p8Yj1mGpL2r8aE8x0BSKXUYJ8T
	GSc41AdLVbGiATO/kdudXsnH57RJfZP0cYqkJYQX8+CJ6S3D8jgIfdekSVYOtOp1+mhxTvf+Jhx
	T/l/
X-Received: by 2002:a05:6a21:a48:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4014c949c71mr32893981637.25.1796073560439;
        Mon, 30 Nov 2026 13:19:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/9] Upgrades, tip updates and _git recipe removal
Date: Mon, 30 Nov 2026 13:19:07 -0800
Message-ID: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133597
Content-Type: text/plain; charset="utf-8"

Point releases and git tip updates, applying on top of the meta-oe
series sent earlier today ("Upgrades, tip updates, removals and build
fixes").

Security fix: psqlodbc 18.00.0008 fixes CVE-2026-138404 and
CVE-2026-138405 (and the Windows-only CVE-2026-138406).

- librelp 1.15.0 is relicensed to Apache-2.0 (License-Update trailer)
  and carries a patch for building with OpenSSL 4.1 under -Werror
- pcp 7.2.3 is built without the BPF PMDA: configure enables it when it
  finds clang and the vendored libbpf, and that build fails with the
  existing AR patch and then fails packaging QA
- libplist_git and libusbmuxd_git are removed; they built snapshots
  older than the release recipes and were never selected

Khem Raj (9):
  libplist, libusbmuxd: Drop the _git recipes
  psqlodbc: upgrade 18.00.0007 -> 18.00.0008
  ctags: upgrade 6.2.20261122.0 -> 6.2.20261129.0
  librelp: upgrade 1.14.0 -> 1.15.0
  simpleiot: upgrade 0.36.2 -> 0.36.3
  drm-info: upgrade 2.10.0 -> 2.11.0
  ttf-mplus: Update to latest tip on master
  spdm-emu: Update to latest tip on main
  pcp: upgrade 7.2.2 -> 7.2.3

 ...c_18.00.0007.bb => psqlodbc_18.00.0008.bb} |  2 +-
 ....20261122.0.bb => ctags_6.2.20261129.0.bb} |  2 +-
 .../libimobiledevice/libplist_git.bb          | 42 -------------
 .../libimobiledevice/libusbmuxd_git.bb        | 15 -----
 .../0002-tcp-build-with-OpenSSL-4.1.patch     | 59 +++++++++++++++++++
 .../{librelp_1.14.0.bb => librelp_1.15.0.bb}  |  8 ++-
 ...impleiot_0.36.2.bb => simpleiot_0.36.3.bb} |  2 +-
 ...{drm-info_2.10.0.bb => drm-info_2.11.0.bb} |  2 +-
 .../ttf-fonts/ttf-mplus_git.bb                |  2 +-
 .../recipes-security/spdm-emu/spdm-emu_git.bb |  2 +-
 ...cp-native_7.2.2.bb => pcp-native_7.2.3.bb} |  0
 meta-oe/recipes-support/pcp/pcp.inc           |  3 +-
 .../pcp/{pcp_7.2.2.bb => pcp_7.2.3.bb}        |  0
 13 files changed, 72 insertions(+), 67 deletions(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0007.bb => psqlodbc_18.00.0008.bb} (97%)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261122.0.bb => ctags_6.2.20261129.0.bb} (96%)
 delete mode 100644 meta-oe/recipes-extended/libimobiledevice/libplist_git.bb
 delete mode 100644 meta-oe/recipes-extended/libimobiledevice/libusbmuxd_git.bb
 create mode 100644 meta-oe/recipes-extended/rsyslog/librelp/0002-tcp-build-with-OpenSSL-4.1.patch
 rename meta-oe/recipes-extended/rsyslog/{librelp_1.14.0.bb => librelp_1.15.0.bb} (91%)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.2.bb => simpleiot_0.36.3.bb} (98%)
 rename meta-oe/recipes-graphics/drm/{drm-info_2.10.0.bb => drm-info_2.11.0.bb} (89%)
 rename meta-oe/recipes-support/pcp/{pcp-native_7.2.2.bb => pcp-native_7.2.3.bb} (100%)
 rename meta-oe/recipes-support/pcp/{pcp_7.2.2.bb => pcp_7.2.3.bb} (100%)

