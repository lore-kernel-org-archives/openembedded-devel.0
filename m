Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29954.1798694637498012793
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ckmLXFyE;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so12900661eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694637; x=1799299437; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/FP42Wdk+8FOQq5VAD5cxH8Uvn4Pmt+71Ck0vx/clw=;
        b=ckmLXFyEmhmC/KdTyTjJQVu82pQrp07Pq+xhj+4/SYaTVDvoGIMCTK7oVqQWe0PK9+
         xajKqf/CqsAv39kTuXXDNqjVDOZeJf35+QWxOKA2T7JhRip1kVMk7HbwstRpntXrbOln
         lUOUQwMc4yO2DaWbvNIj26BlZan7chXAY2uouKknYWLRt/Jwo6AgVhGCoazRHD0fDrWP
         KhPHAjT7tZVEUXNgC2suEICmCWnFzmjZ5/DgPOGKMJj9FSgFy/RsF7bIWTOyLCkyhcIw
         tfoOaG+pEfeYxManJL3tKWrzOd0mtyaDC1PBeq646c9pFJsUp5nxcXzq4lPrld8R6XuW
         hc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694637; x=1799299437;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P/FP42Wdk+8FOQq5VAD5cxH8Uvn4Pmt+71Ck0vx/clw=;
        b=p/pY9S9raTSUZcyH8+ipz/w2gzQ13JnODeqUXC1qt/qmfPJRAKE73ScFvgG2gBnCeI
         q0VkHyKvjK6D05a8qS070mBZNII7RgdpOjoeEe99gXx2tU87gOHR7QPQZk594LVQM8Yx
         WkDzLZDAOabUhyc5xyBiYSIHxiV+zUrWpkw4FfxpmxoZQt29A32LZVCL+qtsaZx4OvQ/
         PIi7wLIRW8GJ4RC+YWgOXe0xZvSQwVJusJJDqeTX3pEuW8i4jfKS1UBHxwOqHatjzt4z
         PfLeCCbzKncKVIPDp2YI3PaNHMQSWs+H1HNCdtqgiSq1iRtj6RfI+bwdFmWQEEH9o6gp
         aBkA==
X-Gm-Message-State: AB4q+uHoI+84QmDxatF6zrRWNq1KZatCJJcRHKqWhFFzqpgAEMrzkeae
	JvWXUmkhZMponPKP5z2xercbBgVSGOYCAT2iDGcim+JxSNHFkILqRpjIF7jUw0sNtRE=
X-Gm-Gg: AZFdTZftlRKzA2JLWmFgLgQg5moWnbxsmtm5SmFOKgQOTl/6N86UUU+G+IxyweEAsfO
	c2unvWJfDmIi0hkD+6pTWBm3OBndcu+ct29x4IUfjb6qgkhP4EeK+j2wF+AoJlJY2Y1i6ZpWU6b
	I6eJudivkXuVx0yPtNl5wWGqofrhCk9c4PrFx2dx8fc5CY4+FtT7HuO05iDefhbKa7aEU4HPZR+
	EOnXfr/+loq4GSTafDoBsfnGtG2oz/OrM17qcvaqLmeg1qIX3AHGgdL5Dqw5cEUA1xC/91BhZbb
	wL4f9Y4Lb9mil7FswPVmawytNAUHKPAHG8tL3vHJCBhJ+Hgb4pkBZfnETSFX+5MnIjMJW0yzqXL
	L6MDgjm/n2vhK/4BJS2ROD3fO/EwKRnpVqlenhiUixRJa8kd70NCg3zdWjvquAFRbiJMWttzp/f
	yQrtwZ+pgrRl1CEvM/VzVpZCejSb7gEUcf/ZpcDtMi5UMEqXmUWPFu1ZmlP1GO5S/0Z71443MZJ
	IV1RHmrF0Ah7eeWNU/3PSK71BRxCfHQtyiyeUWmcHHF8aeV0IZoQ6DSbuosEPtrf14XkwT6aLDp
	wXLL9/zsnMysot5lIko4ZBAAUPv+/eMrNwiCrGkLVzwJNsDn1BLa4gcS1mqszbXuFzcwm3x6oAY
	LFMpfcI9jqJizdxxb9Ci/sihtWeq+RS7IfjSBAbchYlHx3vPciF6ApJ43Iop5eOmIFr/tYv1hH5
	IrZs9YYyRnII21yg3zmAVaO7QFZozGDHRQj1/gFc+W6WwsOQ3yC2HCWA0IdSRi9tdLMicthnr0p
	mYGyIe3xL5qQ7KJuMfEMnWYWqXFz9u0KJPjTugeWX/hBWvWTc33wSZqwbL76yx3OuMf9Iep7IRV
	wllyKMWDh21+ANHdl+Q3CJ2JCA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr43372938eec.4.1798694636858;
        Wed, 30 Dec 2026 21:23:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm66508412eec.20.2026.12.30.21.23.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH] python3-pylint: Upgrade 4.1.5 -> 4.2.1
Date: Wed, 30 Dec 2026 21:23:54 -0800
Message-ID: <20261231052354.1581645-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:24:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135193
Content-Type: text/plain; charset="utf-8"

Notable changes:

- Needs astroid 4.4.2 and Python 3.11 or newer to run.
- 43 false positives fixed in 4.2.0, and more in 4.2.1, along with several
  crashes.
- New checks for PEP 810 lazy imports: invalid-lazy-import and
  using-lazy-import-in-unsupported-version.
- Many checks also run on async code, and no-member and invalid-name
  cover more cases, so existing code can get new messages.
- For plugins, checkers.utils.is_typing_member is deprecated in favour of
  is_module_member.

The upstream benchmarks moved from pytest-benchmark to pytest-codspeed.
The ptest does not run them, so drop the pytest-benchmark dependency and
its option. A new functional test needs python3-tkinter. Limit the upstream
version check to release tags, as there are beta tags too.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-pylint/run-ptest       | 2 +-
 .../{python3-pylint_4.1.5.bb => python3-pylint_4.2.1.bb}   | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pylint_4.1.5.bb => python3-pylint_4.2.1.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-pylint/run-ptest b/meta-python/recipes-devtools/python/python3-pylint/run-ptest
index ed424cb879..64f3894b5b 100644
--- a/meta-python/recipes-devtools/python/python3-pylint/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-pylint/run-ptest
@@ -1,3 +1,3 @@
 #!/bin/sh
 
-pytest --benchmark-disable -vv --minimal-messages-config --automake tests/test_functional.py
+pytest -vv --minimal-messages-config --automake tests/test_functional.py
diff --git a/meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb b/meta-python/recipes-devtools/python/python3-pylint_4.2.1.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb
rename to meta-python/recipes-devtools/python/python3-pylint_4.2.1.bb
index bb27c8b8e6..b98da3d1b0 100644
--- a/meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb
+++ b/meta-python/recipes-devtools/python/python3-pylint_4.2.1.bb
@@ -3,14 +3,15 @@ HOMEPAGE = "https://www.pylint.org/"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c107cf754550e65755c42985a5d4e9c9"
 
-SRCREV = "66f15584d893078464e0d8ceab88db0a8117e8ec"
+SRCREV = "792624184eed50eeaac18dd8f06c827a437df50f"
 SRC_URI += "git://github.com/pylint-dev/pylint;branch=main;protocol=https;tag=v${PV} \
            file://0001-Adjust-test-expectations-for-ptest.patch \
            file://run-ptest \
            "
 
-inherit python_setuptools_build_meta ptest
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
+inherit python_setuptools_build_meta ptest
 
 RDEPENDS:${PN} += "\
     python3-astroid \
@@ -33,12 +34,12 @@ RDEPENDS:${PN}-ptest += " \
     python3-misc \
     python3-py \
     python3-pytest \
-    python3-pytest-benchmark \
     python3-pytest-runner \
     python3-pytest-timeout \
     python3-pytest-xdist \
     python3-requests \
     python3-statistics \
+    python3-tkinter \
     python3-tomllib \
     python3-typing-extensions \
     python3-unittest-automake-output \
