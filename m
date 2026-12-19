Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10344.1797657117773442022
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zLo8i04D;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3904586eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657117; x=1798261917; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kb5Xn9QMv4KxrLXx0oNpRRcAW8gNIBlceA1QPWjamoQ=;
        b=zLo8i04DJ6R89cS7CsleBUXOivlDjDFh0oB9zskvihA5S/ED/lW6h2qiZQVQA5CZ7H
         Fjc7OMUJv8YvxnnNtuzGEv6S3HmevTxfmYHnmTzhd2VCixsILe681LaXbzD6DbapF992
         ScA6lBdIHy3FCT+8ZYKzsZQpjrLDs5FyhNTADViDpWofTmwjFvXaPepjOa6hyojYxIhD
         RgDT41w8wkqUNarpSO4n3Twley4a7UfrY2YWoCYx+xfJwPt9jL+t0VMPINiOD/jrJuAh
         fbottm2Gi6y3BgzYRFoxFj6NpFWDJ8Nc9lB2eiaWz7kVfqQYR4K7y22iS+PRjz+MeZcw
         n5mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657117; x=1798261917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kb5Xn9QMv4KxrLXx0oNpRRcAW8gNIBlceA1QPWjamoQ=;
        b=laB7ELLmXB0DXEJpKg4HGdXIvHQR3U53QM22Szl7tNK433O+QQTTbxyLmqGs5g3zA8
         9mMhsFVpf/HaQCXzFgh/g7aHK5uXlYy5YHmcs2uugrswUHsx4hHL4vwInRei24wqBOcz
         6fDRRZ0ksa/9Z0ibhyd87DLAQrwJU2kWC1AcHoNfrmfvHSeNzDas4CR6OB+wjTksKpbq
         XCbGgh7mn+gpINpHw5lkUE61lTleT2u/u4+ZcAucEHZXarN3EaAKUlHRIgJjB3BUtue4
         gAZ8f+OHy4sLfM+53BcaCXklD6F2B/6U+jyXzdNghcks4iPZUsyb9WrpAzP717PnrhKP
         UMtQ==
X-Gm-Message-State: AB4q+uGuTzSqArJoVUq/OO9Viv9kHBWYiatItQ4zhkkmLjLMNanRRMje
	OQG41sdzx8L7QKUBxvIBFf3sJWU18DF8Z8CSlvi/I/KVjwmuC/efhL6Ze5XEZMvYULg=
X-Gm-Gg: AZFdTZeZtZeO8QzOTlbfwFRp+Q42a8sDOxZhxgkuiMI2OHpSUI666ccUMqNCK8c9/cY
	twARHMcVET8BM+nPweiwaaS36W+0LaWy4FxaNSKAm4Px5wBTxvUdkOQdWrEliZN6aFhv10YuTXo
	5BNHfXResPjeFCzS+Bjpa2DLHJ/LFHmZjXADT9zrBfLBbU75P6fOvBHUrGNUT0pWIMH1atqE7mY
	oeisuGCly7lhk7UtB5CbZ89J+uW7PMet3KsmUFGQicoAfdPrD7KoE57/yaExJ/C8tku1HSu8V9o
	OEPn0oua6F5YHdhuBIsVrowi1nx7uft44GFaRju00UCuKEo+1KDcxBd5pW42ymDoT9WSQVKyNPs
	AwLsZ5H4oHh9lp7n/nq+IbAMsTJEkRNd3gsMBIkMxcMHK52aU4gt/BuUovdCyatNjLwir7JLyGw
	WLIYcZ764tzbmuM7DwrPMuNTKVk5H39mnp9ZX9o1W0XKvh1Y9iBgByWZdcapxZY/FGILT9fTUxL
	HGRCH5yHga6LbqS3dcOghoxUylWr0pYPW4wOVdRiu8Ai5IXyC4PKkXu19DKuuDhqxVINZR8ZF2T
	xHdw44Kf1N8si65LfmXvgDu14cz3/p5UhCszU2tcBjxW9/KrocO6CEq8RPTjP83r887wIlZ4NMe
	9+b3NSsR/4jYx5UbffLfUY3FL19a1xww+lueEkjK1AUtC/RwGmpIlvCTDsqNa5TeSslIxVzc/+C
	ydscmeknkINxP9Wc07CNL7ZqS4V/jjNviHmjRbL5KlO5Iw4vq5/3hnJRyv/pWTk64FEUoq3ZgF+
	4a1eTIC4isKuNyvd5DMk2PWtsip15AG434lYZzVyvbY4VWIuxuXMyaPyH7AyXnMDp9GIlt0mids
	YS2PzYjjxCLnyROcytUtai10Og==
X-Received: by 2002:a05:7301:9f08:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a9d0c3a81mr695203eec.31.1797657117138;
        Fri, 18 Dec 2026 21:11:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/32] python3-python-multipart: Upgrade 0.0.34 -> 0.0.36
Date: Fri, 18 Dec 2026 21:11:23 -0800
Message-ID: <20261219051144.75146-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134678
Content-Type: text/plain; charset="utf-8"

0.0.35:
- Boundary padding, near-delimiters and repeated separators are scanned
  in C instead of per byte in Python (adversarial input performance).
- Quoted-pair escapes in parse_options_header no longer swallow
  following parameters.
- MAX_FIELDS and MAX_FIELD_SIZE also apply to multipart/form-data in
  FormParser; CR and LF in multipart boundaries are rejected.
0.0.36:
- Repeated Windows drive prefixes are stripped from uploaded file
  names with UPLOAD_KEEP_FILENAME.

The build now uses uv-dynamic-versioning (hatch version source): add it
and its dunamai, jinja2 and tomlkit dependencies to DEPENDS, and set
UV_DYNAMIC_VERSIONING_BYPASS to PV since the sdist has no VCS data and
would otherwise fall back to version 0.0.0.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-python-multipart_0.0.34.bb | 13 -----------
 .../python/python3-python-multipart_0.0.36.bb | 23 +++++++++++++++++++
 2 files changed, 23 insertions(+), 13 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-python-multipart_0.0.34.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb

diff --git a/meta-python/recipes-devtools/python/python3-python-multipart_0.0.34.bb b/meta-python/recipes-devtools/python/python3-python-multipart_0.0.34.bb
deleted file mode 100644
index 785f8105b9..0000000000
--- a/meta-python/recipes-devtools/python/python3-python-multipart_0.0.34.bb
+++ /dev/null
@@ -1,13 +0,0 @@
-SUMMARY = "A streaming multipart parser for Python"
-LICENSE = "Apache-2.0"
-LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
-
-SRC_URI[sha256sum] = "b998ae90ca6e1e363261ce2e0e230281b8af53867b757970abd69ee9edcd843a"
-
-inherit pypi python_hatchling ptest-python-pytest
-
-CVE_PRODUCT = "python-multipart"
-
-RDEPENDS:${PN}-ptest += " \
-	python3-pyyaml \
-"
diff --git a/meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb b/meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb
new file mode 100644
index 0000000000..b63993f288
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb
@@ -0,0 +1,23 @@
+SUMMARY = "A streaming multipart parser for Python"
+LICENSE = "Apache-2.0"
+LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
+
+SRC_URI[sha256sum] = "3468d7e9f2d72ccd7d649b99318df3253de0b4c67f2a6db83fd5f40a01d63dcd"
+
+inherit pypi python_hatchling ptest-python-pytest
+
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
+CVE_PRODUCT = "python-multipart"
+
+RDEPENDS:${PN}-ptest += " \
+	python3-pyyaml \
+"
