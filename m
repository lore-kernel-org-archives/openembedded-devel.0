Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18132.1795980629084100463
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Y6pigFJo;
 spf=pass (domain: konsulko.com, ip: 209.85.215.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso4259901a12.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980628; x=1796585428; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Zfn4IZlNIqMI85pEQHktaiyYoUXC9odMsBBBRiJo9Q=;
        b=Y6pigFJoFY3gOBNN0h4p58kh8tZect+IV2BB2aVMHBAlvtNfQLwyk9vi8GMDCY+X5C
         uC810SzOYI1RuJkgFVs0w2w2FPbmQUzN7ZtAZa7B6go4wj9tpc5GeGY0OXm+nJ4PZaU9
         271nknMEx+ncw4Vzkl7AavYzkBC4DlkfYw30s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980628; x=1796585428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Zfn4IZlNIqMI85pEQHktaiyYoUXC9odMsBBBRiJo9Q=;
        b=aV++RUaiJiinbywQawWz9JGb8yx/Up7RvYAbWAMRBGYCscSejaFiljPm5+2mRT/cP7
         FVkh6WDGD7sR7iMH0o/bbk1WbUs47pPnQyPVveZmzslVNgm/s2BwyvJz3HQDAWNcAL9f
         OBtw+MwOrtLJSHXRoYtUVD5AaEDIS/UaGEZyyhgF2uRGQ13B8lBMvYdXEW7ekYigGxDW
         R5j+N/MmO4lhg+7qr/6kQu2bt/mhE6lc5tD1tOuweHJOiaKDhl7UhRzXSn082jKDTKax
         GGF9C3OpCvZRm1IuQAI5pJfZoiacAw5Hw/JpX+IaaGUsb1FR1aUI4c3Z5RNdIVpRiH3l
         8T6Q==
X-Gm-Message-State: APuU4Z+SkJ1vw+ZkZZFZcDuEcOZ2/k2i5RqIgEwewJuknH+JbAPan4PJ
	hTDyhMAEQPP1vnDINOi3yGErZ6jGjz1PUIAThTN6pFdvbFXTcInJC/hETEAdgITq65p9MJa8/CF
	MbYgBvWQ=
X-Gm-Gg: AZFdTZfVFLneRU071wMpz9lNb9Pdc1etJLaG1bIabkpVVjiYKQZIKVJjpOtESnnQImT
	2u9hOwH/H7e9aI7CaugoEyDTRj/zofEOmK4FiPADOwuVRnXyez+ILIN2/gqf0cMCI1rUBNyFTfr
	ezdu971oVizlaNuke6o79lLybSZWFkNfoL/CdupYZv7m57ZJWL6n5aLNFB4kBdAXvy27FE3Ggdx
	aPkfoSoOMsj9jLSjXGYCLRPMsGy/ISxybN/adbTVcdaCOP1O9ROq35py3+5Fgx+2NB4qOXsFHTg
	5dNP/y5XNINmcLBE8oK+O5iH0+yM8EGq8kLr+6DmP9lG5cGI82KhhnFtjhrGbBEuAGDjRg1fb7F
	gqR8EOG8Yk+7VukmXZXYghwjoUIfwpzE6vqceIuI/GWChLMHuklGSg8m2kJ+jOGotssPGZbh3n5
	hbVKV+CEND0fDul23m6DV8ZlEthIclbzGZ9qhPpasNRytsjmzTwv8+Le3Xrva/Hla0HptI8afOH
	sLGzAvSRPwS/5aH1jiTxv7KJ1lyIqQ9f3ZlhHxTWVj12DguJU1TOyxM9ofcWqDBCN3lMjUCXIdO
	QWyg+G/cXGbw8qGLqsRPlfQn37j1qwqORYEy4DROfQ8LZ30DTQTmo7DOlJ8vcaE5QcXw5e+0N53
	f7leeqGKxdX1fVgIJUF51rSgTZDQeFgQSwFVl+IA2SUchfqLuWIgGBGGyiC3LANpV2uhb
X-Received: by 2002:a17:90b:3810:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b41c900b03mr32149168a91.12.1795980628252;
        Sun, 29 Nov 2026 11:30:28 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm16396912a12.19.2026.11.29.11.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:27 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 24/26] python3-cairocffi: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:07 -0800
Message-ID: <20261129192919.14731-25-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133424
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python3-cairocffi_1.7.1.bb                |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..254b6e0ee1
--- /dev/null
+++ b/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 48e88bd..72682c1 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ['flit_core >=3.2,<4']
++requires = ['flit_core >=3.2,<5']
+ build-backend = 'flit_core.buildapi'
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi_1.7.1.bb b/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi_1.7.1.bb
index 141c014924..924c56921f 100644
--- a/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi_1.7.1.bb
+++ b/meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi_1.7.1.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/Kozea/cairocffi"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=e7c7639c2f7e3d6103414416614bfaac"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "2e48ee864884ec4a3a34bfa8c9ab9999f688286eb714a15a43ec9d068c36557b"
 
 inherit pypi python_flit_core
-- 
2.47.3

