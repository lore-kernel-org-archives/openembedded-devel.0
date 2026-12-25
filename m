Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33081.1798233555083543051
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T/BhPVB8;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5800889eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233554; x=1798838354; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Xj1QNodkx5YsPcAuKMJs7RV4vFoZDSRZf2gMyLK1R8=;
        b=T/BhPVB8DNeNN2BVh1AD0v/WMicerqIHWaw1oAgGXN5hTiyJlh6lDrSJZxi2mS5HCa
         oBdzI05ZQzxOdQdgGQPTtL43KQanrvTwzMLVv7AKUAkr1iaNioamaPO9rVg7jqtKy6XL
         6IV4n+zaylZGLPRzDYdFSLUeIxRD4d+qPe5WJ/ahnoDYD4Au7j119D5g1X4MP4kTE/PB
         V6k3kE4jIFkFiKOVKqI4e2v17YAxyNLGjw2mTif9f6SWNkEw617Hml/hIhT5j7+Aq9Nw
         vJ1e/rjYmhQYuNqGY1dW3d5wshcrUFlyy3zj1NWgK5kDvfB/qEqWDmHU/UHYSk6HfDUK
         6m4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233554; x=1798838354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2Xj1QNodkx5YsPcAuKMJs7RV4vFoZDSRZf2gMyLK1R8=;
        b=AfPTimeM6tWo4/LV3rV0osqWOLM7p0FC15VwjKaWtA3no1LWc51lGX9syecVg4Cuqd
         fjCtE53GHi4WyrkyOtrjm+YS3Z+2uMEds6Q3fCf+RVZtWGaV8FJ0W5iPPz8vwXBZ2qJK
         1xv/oetHhPPJoFwGwnazygtXfHG+kU0iklpvtbcxPZNDamMa4TRj32TNt4TsZzv48Mik
         kMUiWbO8FE7SLSsIz2b8kH/Qx3TQG1pZNR2I6MsL5ybxzHqjG8SQCE1nKp0GuoL5lhy4
         2fJhisyXDLRG95Eo1I/zzM4SsWMCVk+Q7L8+D9bWxXl9zYM1EPaLTarRLy4FnlegLqwn
         Ap1Q==
X-Gm-Message-State: AB4q+uGVASEfAzLwJ3kEghUPQwggLU5H4lDSdquIlZHaH84CacBWW4ky
	BgsHNr6Z1txISfIRMcSoCQBKGQi5ZPf0aP2YoNQSl1DQgrPLfEpbnIv9EpDAxPBgwNQ=
X-Gm-Gg: AZFdTZc93hCivJD6fHJeuuvi/aPkLX9pIZjRYzS3+4Evk/8b/nvvtZBOp8FnPMqWF7Q
	41ZWvbpK0JDjJaL8EzIfDS5yC21GnAJSO8VqylGWDNBmRE0dumAGraiApfPFRrN+9lNFmgsmswU
	rP8JFBuMrZzFNmcOj9qTcGD1BXrRAKg/qEvMfVjjx4tD+Yxfz/t8l4ZXNgNcuByg/U4ADn2uhic
	7cQ4m8NEqshQoU5X6Ifx1uIt3wLBavyILnQ553cxUYugylGejVIxg/k0wgsvjdewsYIWda4Mu9g
	3E2jNecS5UtsfFQhH/CizRoHh+pfHKVMF7UNrojyovxYmeBolsXhw+IR6+bAo7C4l3Cp7Y/nCQh
	Q5XXAqIBf0aH7azWt1fDYvJDTqXoMZccFkdv5tS0NV9G3lAumsc7BuCrpoMhJeAX9CnPksVMJw4
	IHsdrypkjHFe9aXuZIVVJzdUEoX+D2vXW6GHKGbizw/aAiw/VaxHdEQLs35MOphCkcxdTEpZaAI
	nka86b9DZZwSbBYhhulWV2tS9BGVxoz2BUrxd2nj1X3XE0VxOYyX5vObsS+oYRLH5uWRGSbFMLg
	v+xbkCSYLlorf4sbiBnoQaZrYEBo0a2yH53QtRx75LsMi8NtjRx534mgcOQzpdhMNaOPrVICQYk
	Y8My4BurjBC/UVwPAriLdfiRLG98vvDYzwGXFwlZ7imNoakHKHg4ExEBxVEsVg+gfYcRf9qnuso
	iSRzbTd+jBw90R4Zq1bcscKJaX/DigDZ4NzpHx58dVnpJNiHXkIpIM0n4Um/kyhmeGvgARLYX7j
	evgZ+w8FUJQJwY2OojshTIEv3VfAKgrMNSEJ+sxVoJXVdLwuxZXFOjB5WCX/OnEi24b+EkoK5tY
	e9aorTW2RhxfnqJ5wYMw3NU1xQ==
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr19219844eec.14.1798233554365;
        Fri, 25 Dec 2026 13:19:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 9/9] sdbus-c++: Fix timeout ptests failing under load
Date: Fri, 25 Dec 2026 13:19:03 -0800
Message-ID: <20261225211904.3868210-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135045
Content-Type: text/plain; charset="utf-8"

ThrowsTimeoutErrorWhenMethodTimesOut calls an operation meant to take
1 s with a 1 us timeout, but passes 1 where milliseconds are expected.
On a busy builder the reply can arrive before the client checks its
timeout, so the call succeeds and the test fails. Pass 1000 ms, in the
async variant of the test too.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...s-to-the-operations-that-must-time-o.patch | 54 +++++++++++++++++++
 .../recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 meta-oe/recipes-core/sdbus-c++/sdbus-c++/0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch

diff --git a/meta-oe/recipes-core/sdbus-c++/sdbus-c++/0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch b/meta-oe/recipes-core/sdbus-c++/sdbus-c++/0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch
new file mode 100644
index 0000000000..21dc618d44
--- /dev/null
+++ b/meta-oe/recipes-core/sdbus-c++/sdbus-c++/0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch
@@ -0,0 +1,54 @@
+From 05eb8228247cdbcda514a550304161af17df6c72 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Thu, 24 Dec 2026 08:03:05 -0800
+Subject: [PATCH] test: pass 1000 ms to the operations that must time out
+
+The timeout tests call an operation meant to take 1 s with a timeout of
+1 us.  (1s).count() is 1, and doOperation() takes milliseconds, so the
+operation only takes 1 ms.  If the client thread loses the CPU after
+sending the call, the reply is already there when it looks, the call
+succeeds and the test fails:
+
+  DBusMethodsTests.cpp:193: Failure
+  Expected sdbus::Error exception
+  [  FAILED  ] SdbusTestObject/0.ThrowsTimeoutErrorWhenMethodTimesOut
+
+Pass the value in milliseconds.  With a 50 ms delay added after the
+client sends, ThrowsTimeoutErrorWhenMethodTimesOut fails 10 times out of
+10 without this change and passes 10 times out of 10 with it.
+
+Upstream-Status: Pending
+
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/integrationtests/DBusAsyncMethodsTests.cpp | 2 +-
+ tests/integrationtests/DBusMethodsTests.cpp      | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tests/integrationtests/DBusAsyncMethodsTests.cpp b/tests/integrationtests/DBusAsyncMethodsTests.cpp
+index ea05c3e..8058720 100644
+--- a/tests/integrationtests/DBusAsyncMethodsTests.cpp
++++ b/tests/integrationtests/DBusAsyncMethodsTests.cpp
+@@ -72,7 +72,7 @@ TYPED_TEST(AsyncSdbusTestObject, ThrowsTimeoutErrorWhenClientSideAsyncMethodTime
+         });
+ 
+         start = std::chrono::steady_clock::now();
+-        this->m_proxy->doOperationClientSideAsyncWithTimeout(1us, (1s).count()); // The operation will take 1s, but the timeout is 1us, so we should time out
++        this->m_proxy->doOperationClientSideAsyncWithTimeout(1us, (1000ms).count()); // The operation will take 1s, but the timeout is 1us, so we should time out
+         future.get();
+ 
+         FAIL() << "Expected sdbus::Error exception";
+diff --git a/tests/integrationtests/DBusMethodsTests.cpp b/tests/integrationtests/DBusMethodsTests.cpp
+index 695d797..238355e 100644
+--- a/tests/integrationtests/DBusMethodsTests.cpp
++++ b/tests/integrationtests/DBusMethodsTests.cpp
+@@ -189,7 +189,7 @@ TYPED_TEST(SdbusTestObject, ThrowsTimeoutErrorWhenMethodTimesOut)
+     auto start = std::chrono::steady_clock::now();
+     try
+     {
+-        this->m_proxy->doOperationWithTimeout(1us, (1s).count()); // The operation will take 1s, but the timeout is 1us, so we should time out
++        this->m_proxy->doOperationWithTimeout(1us, (1000ms).count()); // The operation will take 1s, but the timeout is 1us, so we should time out
+         FAIL() << "Expected sdbus::Error exception";
+     }
+     catch (const sdbus::Error& e)
diff --git a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
index 8ffea1ddce..6f397f7324 100644
--- a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
+++ b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
@@ -20,6 +20,7 @@ SRCREV = "83c6786e843795bef1667c178fd387cdafbc5d84"
 SRC_URI = "git://github.com/Kistler-Group/sdbus-cpp.git;protocol=https;branch=master;tag=v${PV} \
            file://0001-test-Fix-error-factory-test-for-musl-libc-compatibil.patch \
            file://0004-test-complete-awaitable-test-tasks-only-after-final-.patch \
+           file://0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch \
            file://run-ptest"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
