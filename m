Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17960.1797503781922068664
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e4m8QCVN;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so1193204eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503781; x=1798108581; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vG7uOqGh/nbeC6Ia4BDD35pHqPW0g0EPQ6Llrq8eGA=;
        b=e4m8QCVNlT1IqZycjftQttJtJ2QmlMIvUTNo+TilsqjjoOaohQA2geD/xlPiyiWzIY
         hPHaocSigvsogb66jhC6slaWc53FVEUcIKE4+k4M6hYfPx2zjFHufnCGsJrGJK/lKdsf
         IBLstBHUG1QSmTnCU/H6fXF0bBuIc4m5axlVD0Dz9oJEw57vI8F6CDQFuSXMJea8O51Z
         aYXPi9mXCJOiKjRjaGS3Km7g6htv3YHhNsq7jD3F7RyQRR0Xz9hA0JbLqdNEb2ARbkdf
         a/SVcdhhmWnyNR1T+t6VZagFjCBq4Qg9aVBJK1q4R03aMW1bVCLO3+NwVDYfjwSqOyuj
         rJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503781; x=1798108581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2vG7uOqGh/nbeC6Ia4BDD35pHqPW0g0EPQ6Llrq8eGA=;
        b=qNcuca/nSaompPn6S3xLjRQYwZ4mqe64gsOALtJ8Eq1cCjFIXT+xwyXVwesrdiZQ0X
         ngtEYM28cbDUUofCjgm7iHiIxdXRHDBCTopreKUfFsg4VdfS7k8jUxCIZl5aDLhYWD5Q
         LC2vZd8SvHH/ZuHPiYmZoaXEL+ZSRsHGhn1wjLNXlu7tt6MKnAAqkU49vndYPoGqHCeF
         MnQ1L6Sq9BBgzg7F9DVHBPIBIcx21CIIHWvF5gCR8/pYOEPcnjwu66Dp570fYXgBWTQr
         B55hnTkd0TOjp+kUJfGJZABRxDIbwgn2TBZpv/UnbWZgQLrNhJ47Zh7Yuhqz+2Pwa48F
         1FyA==
X-Gm-Message-State: AB4q+uFwf33bPEnXOu7IKpYU39/zZcKMx+I5dSBMAKZqQ/+3dG75FOR7
	SYVEtZ1eWjH73nC0pytZedG7u0rHTSL7IHJNxohkSU7ShJm/2+7YYvQjHItlMm+sN/o=
X-Gm-Gg: AZFdTZeIKxB1JxsZ2me/X4rq14fdjL3KUBxWPJqv8MBlyXnhnUPmkPnRcIhFeGwU4FF
	T2klERffeTyXpV3o4nHvYPouUEDey/RoHyE3+9n/UyajtGsY/IsPq/A101rQlGLUri12NcvoA97
	H1WWUBjIE6aGcr2qG/QysjOvsi4yhTM3f4PD7MQJRgs0QENzVeueC2u8xLjTK2owcCb36rw2WSf
	XxzlWN9B4+jTHCMjbg5p2PujE63pSx9JQoiUNm/96mPmBT85W/rhOehAwhGtCCsuvY+mxWnG5hI
	aEAejkGnEnYnxesHlU9G4UZAWEgem6iOuiv1qJvEvmDaXK97aqgRXD9bSeYz4v1Y7nku+ySU4+v
	YkFPpFgZoVcYNPbe5Z4Y0IzFBXYWC178mBlkv4pvjR9NoayK57fM+Uyq952+eVMYbdE8CqH5OGq
	+HjimjZkFSU4DKGrdbF+uXbug+rSSqjvs98ucDaRp5GDCG8EQVORrArBwl1BaxBs313ZK1W/w4p
	qDQtKUWrwGhWBVsOsnZs/k1QEOJl5ETXDwxWEhx5R3dBAt3vPDI6gFvPCYsWOIwfqbyWpSSK0p9
	0Edi7ysqtgL5tIqS4sQYIA6v6saQ9frFX+v99kI3kMSHR/BLnqJP3i1rtUC0DfxtgOXsmpL8tlz
	vLMuM4VG1RPqhkiDXW2hTa6WP7OQ3cmhVH9ABExHoCIv3Skf1bYOrfYN9wkjxuXI9Qt/enwL7Cw
	+FJXPT7kjaf61MNWzzxt7Mfubs/Sf4mH50OnGTC4d2gKkqeEPbb5m1zdUROiqb1W6yrGo3FymNJ
	obo88BTDb6hBorM8acQ1e/VLBWl9ERYngNXeZw3YxskwHBWuZSp+cZeI2bUvI4NAMd4nosXlBK7
	Mj0n8vgE4y4lYRCXnJ1dDQT5mQ==
X-Received: by 2002:a05:7301:5f89:b0:389:ef53:aa29 with SMTP id 5a478bee46e88-38a72614622mr1879944eec.22.1797503781222;
        Thu, 17 Dec 2026 02:36:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/30] python3-fastapi: Fix telemetry test teardown with opentelemetry-sdk 1.46
Date: Thu, 17 Dec 2026 02:35:48 -0800
Message-ID: <20261217103610.603544-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134574
Content-Type: text/plain; charset="utf-8"

The ptest exits 1 although the automake summary shows no failures.
opentelemetry-sdk 1.46 calls shutdown(timeout_millis=...) on each log
record processor when the LoggerProvider shuts down, and the stub
processor in tests/test_telemetry/test_websockets.py defines
shutdown(self) without arguments. Both test_validation_data cases pass,
then error at fixture teardown with

  TypeError: ...Observe.shutdown() got an unexpected keyword argument 'timeout_millis'

pytest --automake only reports the call phase, so these teardown errors
show up as PASS while pytest still returns 1.

Let the test stubs accept timeout_millis like the SDK processors do.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...illis-in-LogRecordProcessor.shutdown.patch | 74 +++++++++++++++++++
 .../python/python3-fastapi_0.168.1.bb         |  4 +-
 2 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch

diff --git a/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch b/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
new file mode 100644
index 0000000000..bd51696695
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
@@ -0,0 +1,74 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 16 Dec 2026 01:14:36 -0800
+Subject: [PATCH] tests: Accept timeout_millis in LogRecordProcessor.shutdown()
+ stubs
+
+opentelemetry-sdk 1.46 makes LoggerProvider.shutdown() pass the
+remaining deadline to every log record processor as
+shutdown(timeout_millis=...). The test processors define shutdown(self)
+without arguments, so the logger provider teardown in the telemetry
+fixtures raises
+
+  TypeError: ...Observe.shutdown() got an unexpected keyword argument 'timeout_millis'
+
+and the tests error at teardown. Accept the argument with the same
+default the SDK uses; older SDKs call shutdown() without arguments,
+which still works.
+
+Upstream-Status: Submitted [https://github.com/fastapi/fastapi/discussions/16960]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/test_telemetry/test_data.py                | 2 +-
+ tests/test_telemetry/test_native_integrations.py | 4 ++--
+ tests/test_telemetry/test_websockets.py          | 2 +-
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/tests/test_telemetry/test_data.py b/tests/test_telemetry/test_data.py
+index 4529be71..6c4a7740 100644
+--- a/tests/test_telemetry/test_data.py
++++ b/tests/test_telemetry/test_data.py
+@@ -270,7 +270,7 @@ def test_validation_data_without_tracing(invalid_json, logging):
+             assert data.body == ("{" if invalid_json else {"amount": "private-input"})
+             observed.append(record.context)
+ 
+-        def shutdown(self):
++        def shutdown(self, timeout_millis=30000):
+             pass
+ 
+         def force_flush(self, timeout_millis=30000):
+diff --git a/tests/test_telemetry/test_native_integrations.py b/tests/test_telemetry/test_native_integrations.py
+index e54d0d85..87bf78da 100644
+--- a/tests/test_telemetry/test_native_integrations.py
++++ b/tests/test_telemetry/test_native_integrations.py
+@@ -66,7 +66,7 @@ def test_logfire_native_spans_and_exception_logs():
+                 error["type"] for error in data.errors
+             )
+ 
+-        def shutdown(self):
++        def shutdown(self, timeout_millis=30000):
+             pass
+ 
+         def force_flush(self, timeout_millis=30000):
+@@ -233,7 +233,7 @@ def test_sentry_standard_log_processor(sampled):
+                     scope.add_event_processor(enrich)
+                     sentry_sdk.capture_exception(log_record.log_record.exception)
+ 
+-        def shutdown(self):
++        def shutdown(self, timeout_millis=30000):
+             pass
+ 
+         def force_flush(self, timeout_millis=30000):
+diff --git a/tests/test_telemetry/test_websockets.py b/tests/test_telemetry/test_websockets.py
+index 8b92b7e0..d1b4f52e 100644
+--- a/tests/test_telemetry/test_websockets.py
++++ b/tests/test_telemetry/test_websockets.py
+@@ -177,7 +177,7 @@ def test_validation_data(telemetry, logs, tracing):
+             assert data.errors[0]["input"] == "private-invalid-input"
+             observed.append(log_record.log_record.context)
+ 
+-        def shutdown(self):
++        def shutdown(self, timeout_millis=30000):
+             pass
+ 
+         def force_flush(self, timeout_millis=30000):
diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
index 0b5326ef88..4ec9e6c05d 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
@@ -6,7 +6,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
 SRC_URI[sha256sum] = "d1fb01eb0cd91bb28f9363dd7b5f836e51d38df9d03361fe936d968354cb3d28"
 
-SRC_URI += "file://run-ptest"
+SRC_URI += "file://run-ptest \
+            file://0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch \
+"
 
 CVE_PRODUCT = "tiangolo:fastapi"
 
