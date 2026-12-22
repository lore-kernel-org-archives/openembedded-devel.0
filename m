Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76259.1797952040490988422
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GRDu0KG1;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so652449c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952040; x=1798556840; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oiDWvpokEnzrLegqoS79tf7R+a1HYGI4cjsrVSagfX0=;
        b=GRDu0KG1RT6DJPXNxMuUtmfEw1w4DokbVRVuObvUm9vwYH5WIbeadEJZsrrjKNpt/R
         i1Ur8z/SwDshtmi+8OynyxNXrkhoxcrUmlQYYvBDd/Y6+bcxtA7+8G70J8/cI3Haq1RL
         RFvz7xJpf58RKuuIFBJCf4rEUPQvKqU1wWntGpwApQ4EXKFFPddza6lYKncbSj2xrQ+N
         0VOM2LC2G3Jke6AeI3Fa5Z7wOYyoskcOI6AIWQ4gtsBodZcQx0kWeOwpRPRsU6Wc6s61
         JFrLtRHYrxm3zbI+2Hgu7y1k/ASzbca5DlppzzE3VurEeHCKFFZtTRfUpYgYybWoHMYM
         nJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952040; x=1798556840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oiDWvpokEnzrLegqoS79tf7R+a1HYGI4cjsrVSagfX0=;
        b=aq3vWoSyAmCpc/UtU007RCJ43eSRJQ+h7tz68qa1EjeU/SloyKZDV7CvmDkvJ1tMMH
         GSoQy80JrBLGxF6QsI75bAR9hPHQJDr2dAObdD+tmxp7eY7Wy8dmKx1vsHLdzFS69qvT
         +MSfKWWN5y0/a1BNNvhQwaVLdjEq8+5SNl3XSOCkSaYAI06ckYVgFUX09bLtbZ496gZw
         LVS3W7ctCxq3Oii54SWgNOyPPNXwEKttGMxzWIDHmhNcC6atMkIm4rLjSlA/il+60Nhu
         SCXsBMPF3/UIsziFc4329QruFs5aHzH1jlmjboqhE2mq8RFKJLY4QqcsM0xoVSZi9BcU
         d3ag==
X-Gm-Message-State: AB4q+uFGRqys3BYRuVfu4uMKEsfM90OFtXCIhxHq1epXeIfYhf7Bz3oK
	SzfvJfn73HivepJNIqdty17/Zw7VoVTYFQ/qSw+uHSW7+ugprUGaSKqOLxYtP0UefnuVIEz+
X-Gm-Gg: AZFdTZc3HTBVxe0o1Rwt+/tahNIjqZwF0t4Vs9KIxrgwpMsGN6i8E5gLd1PB9NBKy2a
	v+z7GIauarNeVE4uozjsbPYV7Y1e6SJ4MW2Qi+wDxkYZvMWD9ETIf/Fxi91bTG00goowD4rBrif
	m0G1VYQGVNhKdTnG8JqeeRcte+5NSXuka8iwRsOzeA1PDkDNUGAsBUbXbq0idcKoy7ddJzxottS
	OGftrAAHnQg7eNuiXQ1FDz3jGArC7XxRvHjJlnvj3ASVwmtp+EcY9uTLqmcvQE5hduhTdsqMRar
	tIeUlNAj4CligW1vYVYCGKmuBnflyFCy/1/JcsDOm8IJwpzZ9dTsWuwFk2fbeDcXmmfj07raFmo
	V2i/ZLpIpLt2Bf9l3LFzgw4Ro2ztN/+ZOpmb3qeQPyl5QWWkisUV6bv24u4Cy4LPsWYHjo2McWc
	TZH8CT+wZMmWlMoDQnbulgDRtF3+oy4bbqvVOydO5s1AinpXDVq3cwA5CChgprkSr5Ks+Iy2mon
	pGeLK8rPIt4zX17KWTVnQfgi4RmDYgCv8TfWJMTITme52qNnLneXaJgioKIMnzpgw0LBGKO4tjZ
	kxzVtCr8hqtX0W+4ZqjJwLPB+54dCuEC8/fTORYLBtU4tymPDNJ+gcM6Shu+631PJGLRsavxezL
	lMcUvnYs0uroKL7O7/PHW33/ogWZwIBsVeiIJZv5RYPGWfDTYkaj/qUCr9UuRfeKo0y5jh3zS8B
	rf/lbJAU/LfGK5Bj1MxS0g+c2aAFG+NqfwVNPWs+t0fce6ZPs4NRTkJwz06+sFpAT/tSOq0+JXS
	rR46KLNYVBAk6iC+A+uGuNxFF0llyGAXfGH5Ow6+ml5wl8y/392w3I4r6+aRIibkLP49cCm+vPU
	Gb/a/z2Mk2KEeIikPjiYubdHYA==
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2031746c88.6.1797952039713;
        Tue, 22 Dec 2026 07:07:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm33884176c88.1.2026.12.22.07.07.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/4] python3-fastapi: Upgrade 0.168.3 -> 0.168.4
Date: Tue, 22 Dec 2026 07:07:14 -0800
Message-ID: <20261222150716.1731272-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
References: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134865
Content-Type: text/plain; charset="utf-8"

- Exclude route caches from repr() and equality for included routers
- Telemetry tests fixed for OpenTelemetry 1.46 upstream (PR 16991), so
  drop our timeout_millis test patch

The telemetry tests' conftest now imports the OpenTelemetry OTLP
exporter, which is not in OE, so ignore tests/test_telemetry as a
whole instead of listing single files.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...illis-in-LogRecordProcessor.shutdown.patch | 74 -------------------
 .../python/python3-fastapi/run-ptest          |  9 +--
 ..._0.168.3.bb => python3-fastapi_0.168.4.bb} |  6 +-
 3 files changed, 4 insertions(+), 85 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.3.bb => python3-fastapi_0.168.4.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch b/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
deleted file mode 100644
index bd51696695..0000000000
--- a/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Wed, 16 Dec 2026 01:14:36 -0800
-Subject: [PATCH] tests: Accept timeout_millis in LogRecordProcessor.shutdown()
- stubs
-
-opentelemetry-sdk 1.46 makes LoggerProvider.shutdown() pass the
-remaining deadline to every log record processor as
-shutdown(timeout_millis=...). The test processors define shutdown(self)
-without arguments, so the logger provider teardown in the telemetry
-fixtures raises
-
-  TypeError: ...Observe.shutdown() got an unexpected keyword argument 'timeout_millis'
-
-and the tests error at teardown. Accept the argument with the same
-default the SDK uses; older SDKs call shutdown() without arguments,
-which still works.
-
-Upstream-Status: Submitted [https://github.com/fastapi/fastapi/discussions/16960]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- tests/test_telemetry/test_data.py                | 2 +-
- tests/test_telemetry/test_native_integrations.py | 4 ++--
- tests/test_telemetry/test_websockets.py          | 2 +-
- 3 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/tests/test_telemetry/test_data.py b/tests/test_telemetry/test_data.py
-index 4529be71..6c4a7740 100644
---- a/tests/test_telemetry/test_data.py
-+++ b/tests/test_telemetry/test_data.py
-@@ -270,7 +270,7 @@ def test_validation_data_without_tracing(invalid_json, logging):
-             assert data.body == ("{" if invalid_json else {"amount": "private-input"})
-             observed.append(record.context)
- 
--        def shutdown(self):
-+        def shutdown(self, timeout_millis=30000):
-             pass
- 
-         def force_flush(self, timeout_millis=30000):
-diff --git a/tests/test_telemetry/test_native_integrations.py b/tests/test_telemetry/test_native_integrations.py
-index e54d0d85..87bf78da 100644
---- a/tests/test_telemetry/test_native_integrations.py
-+++ b/tests/test_telemetry/test_native_integrations.py
-@@ -66,7 +66,7 @@ def test_logfire_native_spans_and_exception_logs():
-                 error["type"] for error in data.errors
-             )
- 
--        def shutdown(self):
-+        def shutdown(self, timeout_millis=30000):
-             pass
- 
-         def force_flush(self, timeout_millis=30000):
-@@ -233,7 +233,7 @@ def test_sentry_standard_log_processor(sampled):
-                     scope.add_event_processor(enrich)
-                     sentry_sdk.capture_exception(log_record.log_record.exception)
- 
--        def shutdown(self):
-+        def shutdown(self, timeout_millis=30000):
-             pass
- 
-         def force_flush(self, timeout_millis=30000):
-diff --git a/tests/test_telemetry/test_websockets.py b/tests/test_telemetry/test_websockets.py
-index 8b92b7e0..d1b4f52e 100644
---- a/tests/test_telemetry/test_websockets.py
-+++ b/tests/test_telemetry/test_websockets.py
-@@ -177,7 +177,7 @@ def test_validation_data(telemetry, logs, tracing):
-             assert data.errors[0]["input"] == "private-invalid-input"
-             observed.append(log_record.log_record.context)
- 
--        def shutdown(self):
-+        def shutdown(self, timeout_millis=30000):
-             pass
- 
-         def force_flush(self, timeout_millis=30000):
diff --git a/meta-python/recipes-devtools/python/python3-fastapi/run-ptest b/meta-python/recipes-devtools/python/python3-fastapi/run-ptest
index 4a8a5b7a87..43fcc1509d 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-fastapi/run-ptest
@@ -2,12 +2,7 @@
 
 # ignore the test from the tutorial
 # those depends on python packages that are not part of OE
-# the ignored telemetry tests need logfire, the opentelemetry otlp exporter
+# the telemetry tests need logfire, the opentelemetry otlp exporter
 # and the opentelemetry fastapi instrumentation, which are not part of OE
 pytest --automake --ignore tests/test_tutorial \
-       --ignore tests/test_telemetry/test_background.py \
-       --ignore tests/test_telemetry/test_data.py \
-       --ignore tests/test_telemetry/test_environment_integrations.py \
-       --ignore tests/test_telemetry/test_integrations.py \
-       --ignore tests/test_telemetry/test_native_integrations.py \
-       --ignore tests/test_telemetry/test_runtime.py
+       --ignore tests/test_telemetry
diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.4.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.168.4.bb
index bc6a8a453a..7db3503f02 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.4.bb
@@ -4,11 +4,9 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "cf94ae7ed632d1aefcd67c57367eef87550e553be913298775648f731fcc6c02"
+SRC_URI[sha256sum] = "20f79c987662b83fffef28c71b4893335f5019638e05ab99d9da7c836bed107a"
 
-SRC_URI += "file://run-ptest \
-            file://0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch \
-"
+SRC_URI += "file://run-ptest"
 
 CVE_PRODUCT = "tiangolo:fastapi"
 
