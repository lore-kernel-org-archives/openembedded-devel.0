Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4819.1798097485311042068
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ry6xOI/B;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6039401eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097485; x=1798702285; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2ivsohX6CSJQI5jDWeAzxeeWAWeJteGQOoZ92WOvl8=;
        b=ry6xOI/BkPRkMyTExT6NkfWdcEqJAueYujb8bObAUsMpv2lSKBnbIPjmFZdX9GBdTr
         gHsI0nX+YML/5SL4wq0BDajaZu0S/xnLcU3++clIzaXtGcs9Wf3+MhtR9Uqym/RkexwY
         Qj9N31Jd15ejKZxRLlo8Q28HX3DidCargz3snxp0aXJDZ5HkIfiZ5cu2B15K/rMGb/h9
         oMrvBOCSGN6Rit68/V1ztUVVAzii0SDwsEGm//AdKrxwdr6d32TIxaCx/hDMxnuETKAL
         wGIDVaaTB3mvKWykBOwV+rz0jk/k863lJodsWfnb08d+VgStujecDSzgrKJarpMMao0D
         SLVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097485; x=1798702285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c2ivsohX6CSJQI5jDWeAzxeeWAWeJteGQOoZ92WOvl8=;
        b=0OsJL17rgTOAuhrtBSFpSry4KqoCrZiSvtCmJB8pMQBUCWobvJtr5V8aQVkT7ggD2O
         iZZyQlayGX85kvmk/kIUgoK7XHhNhHfdQ5TDJtcl3+wkKF+Nk7wOQKLeMgCT/K+PPudk
         4muCesBLq9KSCUBAkUralUkDgF+exBaLOBnxVtiaOXmWw+EXirgMXy+HfDY9XV670YdG
         QUT0tfMF90MnhWwexEDMDE9S3VVe3vAkVy2FbvcdkT2otYyDBQt7GwDtRRDS/pZfNpeC
         lF5tEV9sQ/ZFMHbLh7JCMpGAYeNX/eLImw0O+Hh1t3FzoRG5pFmaUsBXR5Y8jPMmD3Dw
         2Cag==
X-Gm-Message-State: AB4q+uF+YT3ZaI+VOxJFTZYIvOLNQnVEisuPzDbPvR1lCbbMEO4U2lAt
	s0FhzgWcJ2LlAyAT/yLdEmp+ZzbquN6N/n3/4PjEJYdoEgGcl5zRSU5GDYc8a37ZTy9FsIPJ
X-Gm-Gg: AZFdTZc1SpnRvnSLpgVE2LBuVos416XSdJU/pTrYzoDb1oURU34P3jop+Mi1UHaa/IM
	5J/Cw9PVoLJX3uQs7O2n6nMbc1dHqVeqDQQKVkhkI3fzy8DTD+KCIFdtMQnylgYPF7hUjIDo0Sz
	O1PNOgr80ty/3SL6YpnuoAi3uIkb/VIezPgjfhfpR8H3pBvomRWsV/TpdDdUF28SkL1WWFBJsl2
	4looG14MzJcnvjuWCXANrVh5pY4ahsoWoND5IsIZfHeQyGN+Ku3OB5n2d6UP2kyEFI7L/gfoCSg
	o8o8G+mCueQVf9pqqqIWXN/aVxzjeUC04T6QvDrdCYUuxYXuQA/HuBO0ryMi/2nrlD9d3T2IMR/
	NeMr1sHGRzx4xqAR4/L4JnMI4YPdlRMI/LLUhWUQ9PHwx33F1dUBwVII5LLZPCeAuKCPclg+hUL
	PL6ikgP584lDYe+YH3YSwk7jU08uqPTqRzGkl1d/fkhZy71CC483CtTTHTa1AvuJ7snkOzkzYpz
	tPRKknEV59RYY5Z3IUS+6P8J6oQpnDlfsK2BB+mDXrqMdCxfxDPzGX32vdTSd18cxCyjEFHMDzv
	o7Cgm9olUUkDvRlMAZoSCb+0Kiq4LYgXH0GR/60fj4471rcJz6wwm8WxYjVr1DArMx0Ia59G3MH
	3HL5kvtVN2vWltJh3+vk5nppEd0KaWk6zcEMDaVR9gXxT2JoJDtVw1+Ed3+yFtceBM1QlNRYU7M
	kV1L7bbIvqk6b6gSYkSBNcvKxszRS/qY3U0ACQF3vEABy0wIoUgZVyVyv6tkXr/zjZzKcKQh0Ec
	YSm/vM7OqZH/7m4YtQlz6VPo8AmXDE8MQ1EOr1Loqf2u7SnOvYbCDhblUpveeHa7oVvsAG6HtUD
	attpNdkxwfIgFwh3ZJgBMNXhMA==
X-Received: by 2002:a05:7300:df02:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38b278d1e50mr10724652eec.17.1798097484608;
        Wed, 23 Dec 2026 23:31:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 00/10] meta-python: Recipe upgrades
Date: Wed, 23 Dec 2026 23:31:12 -0800
Message-ID: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134984
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

- python3-pikepdf 10.18.6 has security fixes in pikepdf.sanitize, which
  left some scripts and hidden content in the document.
- python3-reportlab 5.2.0 mitigates a resource exhaustion issue.
- python3-simple-websocket 1.2.2 fixes the Origin check when the allowed
  origin is a string.
- python3-cmd2 4.5.0 has a new built-in pager, used by default when the
  bottom toolbar is enabled.
- python3-python-sbom-backend 0.1.2 builds with flit_core instead of
  uv_build.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master 05bc2d66d5.

Khem Raj (10):
  python3-fastapi-cli: Upgrade 0.0.34 -> 0.0.35
  python3-python-sbom-backend: Upgrade 0.1.1 -> 0.1.2
  python3-texttable: Upgrade 1.7.5 -> 1.7.6
  python3-reportlab: Upgrade 5.1.3 -> 5.2.0
  python3-cmd2: Upgrade 4.4.5 -> 4.5.0
  python3-pikepdf: Upgrade 10.18.5 -> 10.18.6
  python3-simple-websocket: Upgrade 1.2.1 -> 1.2.2
  python3-txaio: Upgrade 26.11.1 -> 26.12.1
  python3-types-psutil: Upgrade 7.2.2.20261217 -> 7.2.2.20261223
  python3-types-python-dateutil: Upgrade 2.9.0.20261218 ->
    2.9.0.20261223

 .../python/{python3-cmd2_4.4.5.bb => python3-cmd2_4.5.0.bb}   | 2 +-
 ...n3-fastapi-cli_0.0.34.bb => python3-fastapi-cli_0.0.35.bb} | 2 +-
 ...{python3-pikepdf_10.18.5.bb => python3-pikepdf_10.18.6.bb} | 2 +-
 ...-backend_0.1.1.bb => python3-python-sbom-backend_0.1.2.bb} | 4 ++--
 ...{python3-reportlab_5.1.3.bb => python3-reportlab_5.2.0.bb} | 4 ++--
 ...e-websocket_1.2.1.bb => python3-simple-websocket_1.2.2.bb} | 2 +-
 ...{python3-texttable_1.7.5.bb => python3-texttable_1.7.6.bb} | 2 +-
 .../{python3-txaio_26.11.1.bb => python3-txaio_26.12.1.bb}    | 2 +-
 ...2.2.20261217.bb => python3-types-psutil_7.2.2.20261223.bb} | 2 +-
 ...218.bb => python3-types-python-dateutil_2.9.0.20261223.bb} | 2 +-
 10 files changed, 12 insertions(+), 12 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-cmd2_4.4.5.bb => python3-cmd2_4.5.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-fastapi-cli_0.0.34.bb => python3-fastapi-cli_0.0.35.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.5.bb => python3-pikepdf_10.18.6.bb} (96%)
 rename meta-python/recipes-devtools/python/{python3-python-sbom-backend_0.1.1.bb => python3-python-sbom-backend_0.1.2.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-reportlab_5.1.3.bb => python3-reportlab_5.2.0.bb} (68%)
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.2.1.bb => python3-simple-websocket_1.2.2.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.5.bb => python3-texttable_1.7.6.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-txaio_26.11.1.bb => python3-txaio_26.12.1.bb} (75%)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261217.bb => python3-types-psutil_7.2.2.20261223.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261218.bb => python3-types-python-dateutil_2.9.0.20261223.bb} (74%)

