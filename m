Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17160.1797695890276119927
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IGL9PnX6;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso283492eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695890; x=1798300690; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAZBpfSjknE6b6EiN96+ZUYGRlh3J/yBRFR9Xc/44mI=;
        b=IGL9PnX6VqQaUwel35iiAbuda+lpK+gzgtR4gHnsQ+gZ0fJ30nHsY5ulIvcvaxLGGq
         d3gTJQ2FickeZDPc9tfJe97v0HfLEBdld3Y6rq0OiNBKy/PwHsRvnWUjFBVkdiLxAiGZ
         5IKeSSOGE9vFY152HoqCl9MKbwNJSNfyLI1Zw+SYCplS7PeBJZ0W9Yy4534m9sn5zoMl
         TdmCzu7Hllx6pWa6kSROXcXHpTPjyH7HOXb9MZ2DMMn1UqHoaYSOJa5G0wVcWYtuzqd1
         ZmWNodXsVg+CTbdGRSXQH3s1jzFrHf6wFUo0/9//PsIOXVQjNghsu89T81hrXI9V3Gmz
         YvcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695890; x=1798300690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AAZBpfSjknE6b6EiN96+ZUYGRlh3J/yBRFR9Xc/44mI=;
        b=SfeORe0syjcAhRWZ2rMtznX790apP51HB3Ss5VKa4l5p24KfhtpN5hu+wZgb6wV4EJ
         JO9JvHdM5pqIH++6ORXl156nTw/018hMhPoRzAOUWVWjN9Acnt2XqHZ8zLFhJdMcQnFx
         pNf68QoDGMw85MAX3r4f420CenyjG0B3xey0sDgM/rqW8RitR01FDoIRx9D/SkzJo4DN
         TTq2/UfDrCfLPyLQ8zQOJJmVuBXF/DpKkqi/QVWG5CFqTm64f45Ps0ku1oswIKR+/YwE
         MnSpAoGCAgwZcEBlqfcmxDItmPcrzeHitcJiKU+du+bOyqpfzsIvMzUzxMerClYSJBRi
         qSjQ==
X-Gm-Message-State: AB4q+uEeFa1/My1m0nbozz46DE8VEYLEy9JxMkqAs/awcmxJ27AurzF1
	b34rkbmqwT1W/Ex5EVqvrVoaGKcCqJOP/Z10qoqs39GMVxXMLe7HDQJ6FZA7zbr65CI=
X-Gm-Gg: AZFdTZcrzKnZvqMzAuMA5f4HgJpO8pWviL07ADXU5rwfGMChvtYGhi7qiJpjfVWXH9z
	jfIOHblTz/L7vi6EVGdv1lzfZ/OPPSUMXeX3GcpsKVibKF/ymi6BgYMQwnpAlvSL3DFMxnjBuu0
	vFca0JHM7i+1/a2Doe09Bsi9BpPU/VgaL3qWxP9fy3s18FZY1kk6fIiHCBCLRUDJ3nSZRhbZukW
	9iBCh5RUghzJD76Y6F3uruPknEywpeDfGfQtATlWYTheJ2D90WO6WAvmg/HKCOxA4LQhD5dG5pX
	G9JaiCBz+uhhm9sAr04JNdQlY9CGXJV3TIfryAg7X5bqJWg1WHnQgFLgSNGOX530jXCvOwlvVSA
	Y8O3qo+PsXT8gZ/xI+0pldCzF4m/fdb9cm3+u4kvgpqUzivMYM2i8CT0YV1idyt+SQwV1vIa22E
	cq0hO7sZ4Qh8BNUE4DpOvlZM8zVj5wki1RpS+Gw88gPwP4t6HabCgyZpYi+ccXMIpqDD+1thVhd
	KXLFVW+oLCiFDuOwMhdlmFwZRfpRBSkwWc5+U5E55zEC5Ounkz5j/ce2iEyggh7O7tNkaKTXGGH
	X0ZxEt2ZjRVrwuhGoI3PseZZaYQtMggMvVSlN8WTIBq2kQEIBHBRVR44BNNDjoS8/jz7pn3vcLe
	PFqkBgwvtlDr1qXT6I40mJiCxiLqWKQCcvAZSf4ndNL6+mcaIgogc+xQ+wNqKOnUmVuQQ17id89
	30d6eSej1vJsnCCnTdmxN3q4cubJyTclLxlNhNoubvDY/zgpp9X+z6Vr8eoSgox1SJBukyu+or/
	0Y0W3g5VZboXns8baeVDuMrJaoBgN8AzYG8FRUmaTdHkY25dEOQvB4v1vq7xKjJeOGM/tPuTIXr
	/3rQ3UEGdUUsTbEdYEaetsZmYw==
X-Received: by 2002:a05:7300:72c4:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a9a10f0c2mr2798413eec.14.1797695889565;
        Sat, 19 Dec 2026 07:58:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/13] python3-starlette: Upgrade 1.10.0 -> 1.11.2
Date: Sat, 19 Dec 2026 07:57:54 -0800
Message-ID: <20261219155757.423015-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134723
Content-Type: text/plain; charset="utf-8"

- 1.11.2: avoid regex backtracking between repeated parameters in one
  route segment; StaticFiles rejects colon paths on Windows.
- 1.11.1: compiled route patterns are anchored with \Z, so paths ending
  in %0A no longer match; FileResponse stats the opened descriptor.
- 1.11.0: multipart form text is always decoded as UTF-8 (latin-1
  fallback), ignoring the outer charset; new URL.append_query_params();
  StreamingResponse normalizes typed memoryview chunks; sorted 405 Allow
  headers.

The build now uses uv-dynamic-versioning: add its native DEPENDS and set
UV_DYNAMIC_VERSIONING_BYPASS = PV (the sdist has no VCS metadata).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...arlette_1.10.0.bb => python3-starlette_1.11.2.bb} | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-starlette_1.10.0.bb => python3-starlette_1.11.2.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-starlette_1.10.0.bb b/meta-python/recipes-devtools/python/python3-starlette_1.11.2.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-starlette_1.10.0.bb
rename to meta-python/recipes-devtools/python/python3-starlette_1.11.2.bb
index d8d19053c6..b6dc9177d6 100644
--- a/meta-python/recipes-devtools/python/python3-starlette_1.10.0.bb
+++ b/meta-python/recipes-devtools/python/python3-starlette_1.11.2.bb
@@ -2,10 +2,20 @@ SUMMARY = "Starlette is a lightweight ASGI framework/toolkit, which is ideal for
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=11e8c8dbfd5fa373c703de492140ff7a"
 
-SRC_URI[sha256sum] = "b8399098d4c1e3522734f7235dc79b1fc967f96cf139c81e0fa30479e0685f9b"
+SRC_URI[sha256sum] = "1b1fea89bb142be4c71d5f5570ad4f113a418c5909c5bb351a69a041a4cd89dc"
 
 inherit pypi python_hatchling ptest
 
+DEPENDS += " \
+    python3-dunamai-native \
+    python3-jinja2-native \
+    python3-tomlkit-native \
+    python3-uv-dynamic-versioning-native \
+"
+
+# The sdist has no VCS metadata; pin the version instead of the 0.0.0 fallback
+export UV_DYNAMIC_VERSIONING_BYPASS = "${PV}"
+
 CVE_PRODUCT = "starlette"
 
 SRC_URI += " \
