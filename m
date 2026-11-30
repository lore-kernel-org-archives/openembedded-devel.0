Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28606.1796028523446153224
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H00waOLx;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2053708c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028523; x=1796633323; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvm+2vqrSoZHcloXqY2+42mptujVb5VcN9bWTA7EUSg=;
        b=H00waOLx/mIk1jVz0zFLtEYzlVKvGpy6rlGgD+xSrkCQPxrwPMcYxsTznVydKqp5v1
         Cm/NDxoDEoxOXlkKxhBU69PatKJDvUze06/0V4lAygxrZ/IWL3Y7x1Va66NOQtiQs6Ro
         gt5Tz/8MP6kxvaqqjnfBomKEctr9KKyzw1rJ2qeiW4ji4fdV0I190c/LfyOtJun6nMh0
         uxP8LMPApoua8P8PB3eR77RolA+RBY0e6ZUwCTB8MWhdtoanrSpho7F/Cn0Ii/XyFY03
         zIyo/AhNfXW0VgCLgB4oDXJwLgwgUbSebP+9QEZn9mX7C1NNuad3D010dmejVZvOiMAz
         RkUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028523; x=1796633323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvm+2vqrSoZHcloXqY2+42mptujVb5VcN9bWTA7EUSg=;
        b=D3nRSsNlVtILvUi7jo13KqeI38FDaropqhEt1tGCWrS0zT7LJL6+grjb14a4iWqQPU
         CYY1pYhf3TOuiQMg0hjGfOFWOZWfSN5RN+N8hrTIguSaI4gEaVxlbvIc+6avihWqka6k
         ahSZPMBtrP/y8BA2dbk9W2ZjOceN1OjMNWfekhWsmjs85s/Vae8ai6MSu9dciEpY2QMq
         RcE3xjn4LJz7E3f34xjZK+BUiMjobLegbJG+E4MJaTrRBscutGyciBBoeWYI4+gzKJC8
         cTdi+yQl0Kzcyb4DzrromGkAFejGzebYGXsfNRhn1Tjq1TEgHLnkioc1+DZrAwyBzZDU
         9aEA==
X-Gm-Message-State: APuU4Z/3xI93RRI0nMrd3qiP8b95IuCDWrhikbZ8qLxQuVD2hOjY9xNP
	Jtu/AIO//ZfkL5OkCUAr2tNDYnQDl92kcJdidYEcMBD7wgzYXorW/vw+YtxN9sf8
X-Gm-Gg: AZFdTZdRSljsNQhz5NE8YDO4kAh+AWSQrCfr85DVu3Xm/2UC01Om3O8kLsSS6nX8bjB
	QpEj1L3ueFHT7/zrH1RmF9aMd2HV2vzX3mmljCKuKCQtBaoTQ2gjXVzvu5skX5xxiUZGBp1n8OV
	nl3TBoo9mhzY/kfLzfCKSIWre84CyVibHm4FuvstAluzCalHzeaFLWBStnfjZAPYDVSpwK76462
	242EJXXpdiMGnxnnztKV3sS9DATYK+dSX/6NQc3oDDD+ou59Gzz3Y5dV6227LZahlbmAJungZTB
	QndRipgv7Pe6PAmEyI2RxL61sgZ2FgtcknTpzXW/WG0KTNXjRbyx0H1jDGNmmIZQjSBK517y4XM
	VhD112xDY8M6Xyjw5CeO/pB9q1/89s5J08aouiwUTYuSUc0AgMvxZMMIiJA9R9Dx6kgJjfACQja
	uOWxHbgDz1Ww+r8BAZyn7txtZTWNt1jyoFdXgOukOayJNAZDSFM688W2TSZROomBp4GHxsyTyB0
	STj8MWfqQuOJG7TSPOxvrWNM6Fn/av6JcKHYAvNjw74sarcA+43lKgT+uHezs06V6WcD6P3dlr3
	yIKJNwvSQrCsVC8bP6BSd0ZRf6l5lHWZAYdT75j8CAMno1GtjKsBcO7P4/WmbIMyf6eWiDbgnrE
	1HsVLVtfke04tFPyCIp57bbkBYCHJGwbF79KP0Taeo8eTqSsE2xi6BlxWEKVP+huwbUM1hQIxlr
	lcbZ9yEHpyNSwawneL9XIT576vz60mke0HwaVu+sigqZg0m8c1wNwXYUa3XmMpTnA1eu0XAM6TB
	T9/aHMirNiJYFtZQOSSRt48yLcM7t6ne0XL0RKVmFArrHi8SfHTA4+WG7aXOAwLyk+fVD286r9f
	PHXg
X-Received: by 2002:a05:7301:6408:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38570f27a56mr30582845eec.32.1796028522778;
        Mon, 30 Nov 2026 00:48:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 16/22] python3-intervals: Remove in favor of python3-portion
Date: Mon, 30 Nov 2026 00:48:15 -0800
Message-ID: <20261130084821.1501209-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133526
Content-Type: text/plain; charset="utf-8"

The intervals project was renamed to portion, which meta-python already
provides as python3-portion. Remove python3-intervals and list
python3-portion and its ptest in packagegroup-meta-python instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ptest-packagelists-meta-python.inc        |  1 -
 .../packagegroups/packagegroup-meta-python.bb |  4 ++--
 .../python/python3-intervals_1.10.0.bb        | 20 -------------------
 3 files changed, 2 insertions(+), 23 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-intervals_1=
.10.0.bb

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/=
meta-python/conf/include/ptest-packagelists-meta-python.inc
index 5e999e6f1a..4ff27c74ac 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -48,7 +48,6 @@ PTESTS_FAST_META_PYTHON =3D "\
     python3-hyperframe \
     python3-inflection \
     python3-inotify \
-    python3-intervals \
     python3-ipy \
     python3-iso3166 \
     python3-jdcal \
diff --git a/meta-python/recipes-core/packagegroups/packagegroup-meta-pytho=
n.bb b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
index 7b8b4fe709..5c211766bf 100644
--- a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
+++ b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
@@ -192,7 +192,6 @@ RDEPENDS:packagegroup-meta-python3 =3D "\
     python3-inflection \
     python3-inotify \
     python3-intelhex \
-    python3-intervals \
     python3-ipaddress \
     python3-ipy \
     python3-ipython \
@@ -289,6 +288,7 @@ RDEPENDS:packagegroup-meta-python3 =3D "\
     python3-pocketsphinx \
     python3-polyline \
     python3-portalocker \
+    python3-portion \
     python3-posix-ipc \
     python3-prctl \
     python3-precise-runner \
@@ -495,7 +495,6 @@ RDEPENDS:packagegroup-meta-python3-ptest =3D "\
     python3-hexbytes \
     python3-html2text-ptest \
     python3-inflection-ptest \
-    python3-intervals-ptest \
     python3-ipy-ptest \
     python3-iso3166-ptest \
     python3-jdcal-ptest \
@@ -511,6 +510,7 @@ RDEPENDS:packagegroup-meta-python3-ptest =3D "\
     python3-parse-type-ptest \
     python3-pint-ptest \
     python3-polyline-ptest \
+    python3-portion-ptest \
     python3-precise-runner-ptest \
     python3-prettytable-ptest \
     python3-ptyprocess-ptest \
diff --git a/meta-python/recipes-devtools/python/python3-intervals_1.10.0.b=
b b/meta-python/recipes-devtools/python/python3-intervals_1.10.0.bb
deleted file mode 100644
index 9ac3a0d39f..0000000000
--- a/meta-python/recipes-devtools/python/python3-intervals_1.10.0.bb
+++ /dev/null
@@ -1,20 +0,0 @@
-DESCRIPTION =3D "Interval arithmetic for Python"
-HOMEPAGE =3D "https://github.com/AlexandreDecan/python-intervals"
-SECTION =3D "devel/python"
-
-LICENSE =3D "LGPL-3.0-only"
-LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3D05f1e16a8e59ce3e9a979e88181=
6c2ab"
-
-PYPI_PACKAGE :=3D "python-intervals"
-PYPI_PACKAGE_SDIST :=3D "python-intervals"
-
-inherit pypi setuptools3 ptest-python-pytest
-
-do_install_ptest:append () {
-	cp -f ${S}/test_intervals.py ${D}${PTEST_PATH}
-	cp -f ${S}/README.md ${D}${PTEST_PATH}
-}
-
-SRC_URI[sha256sum] =3D "0d26746eaed0be78a61dd289bb7a10721b08770bb3e8076148=
35f490d514f2a5"
-
-BBCLASSEXTEND =3D "native"
