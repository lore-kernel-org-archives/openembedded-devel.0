Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35493.1798725713817532054
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 06:01:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=hntsjEKo;
 spf=pass (domain: mvista.com, ip: 74.125.82.51, mailfrom: rsangam@mvista.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1cd844d8719so2023328c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 06:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798725713; x=1799330513; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ+oDxBQ8MXZCmPSpvaqTk4X+VtP572oLaSmCZHzIn8=;
        b=hntsjEKo+wZFcLGOCjzAsq00bu/3lVkvHPWBULdPPnaO/aUsWcvsQOmTiBJC7GVCfD
         z0WUNZD2b0h6/gwoYOYYcnYPQ6950sUkwrUNwjR/Uo+EDHygqhCf3Tuu42IZur0nFY5n
         qBqSotGoBesvcPQYfxQFrxazSvN7lT+MPFUDI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725713; x=1799330513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZ+oDxBQ8MXZCmPSpvaqTk4X+VtP572oLaSmCZHzIn8=;
        b=N6nJYQJEExKPsHMTmd2dnz0IE0d8oTF9EuCnH0pF7QIi29I+2S9OIlzmPk9UqidTuW
         wrPpBpzSpYVSToQptjKZFLPqe8Ldc2LlySHWCH/gi9QD4D7QQr5iaBbM7ncFlc53IuK3
         au7La2APEmBFEt9sn1SxAp8lNj/Gah1E9hZkGk/hsTop1HG6SbBlGYjqn13LQiWvdfpC
         6lgef4pwpdv98eokV5Fc+Or3VmoGJGY0fDRyLB23gKsZIf6GkLtL4SZiGSXQUiCB+SDy
         P7Wr3QXXlxMTo86JvhBfD008CtcGi6g1NEav6LckLon9hXmRujGWQxo85wDpW/rxjQ3K
         nZcw==
X-Gm-Message-State: AB4q+uFKcXf9WXep4vBhgpmuuTnxm2Da+aNdnNeEWrA+l9SypSy6Olpm
	kAb3nA1bGSLUQanNQrLdm1l+xwCfrd02rWSgkIQ8NDX+ZGEWB1MiVsUDhZQQqbZBZVsiPwPrCQe
	W/qqO
X-Gm-Gg: AZFdTZckyaX54FY+soVSf6IRnAq6I2nIvXGrZJhrxdNVCgC7wJfkYUxrmLr+QIt1MPu
	bOnQXvzsCefMIulzgZrhYRmaDxSQ+gXQc4boWKb0gf7C4xZG0fFbFvwpmqEWCQKs5+87GoCCJMt
	yiIBwYgRrdHOufRSsNyhC2WOzDJNbGoOV2dJwdNLKPKM26LdUZ3TxgVSEpc4QpRXs8KyGbq6zAJ
	jGSle4/gc9cRkJJLAY9QpjBAXzF/RmUQpkrbOt0NPJAham4wbsFbcxV8nseJyExSV1zr4EEUeTv
	HVn2/rRtUlod5aU4Y7rnayrHUH0SGEIMmxNBF6fpuTbpNgIup33cz0YCr6xUAc8OxS8kBbsvc6d
	nvh5OlXe+4m38U5g+Qgf+ZBB4FUHtYZ3IyfjxTFg8vlOs5eZa80yDuT+sjG1KFhOj3r7299ditp
	8Y7sMWRZgrRXlUu7Yq47TtISV8HFDHoR+2+RLxn9kYoiE5kY+7AW696aqrTLzFQSek+tjstaSXs
	EbFf59i3yfrffRurDtoqX/HgpvbYAr3TIsgCgtemO2hlHAV3xG5FByQITYD5xXB/TFPFrKULCVq
	6KnfxtsK9+lI6DyT/vIxfj+me8AnuO0G1CJco29Qtv6kuGqzsytzjciZEKAqehRPl4gUuoE8eXo
	8mczy
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr25339301c88.1.1798725713006;
        Thu, 31 Dec 2026 06:01:53 -0800 (PST)
Return-Path: <rsangam@mvista.com>
Received: from MVIN00040.mvista.com ([49.207.198.232])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm107786926c88.1.2026.12.31.06.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:01:52 -0800 (PST)
From: Rohini Sangam <rsangam@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Rohini Sangam <rsangam@mvista.com>
Subject: [meta-oe][scarthgap][PATCHv2] python3-pillow: Security fix for CVE-2026-59197
Date: Thu, 31 Dec 2026 19:31:39 +0530
Message-Id: <20261231140139.201148-1-rsangam@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 14:01:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135239
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/python-pillow/Pillow/commit/cce3bdb867c77a3420261ed1bfdb6b0787ec8fc1
[2] https://github.com/python-pillow/Pillow/security/advisories/GHSA-xj96-63gp-2gmr

Signed-off-by: Rohini Sangam <rsangam@mvista.com>
---
 .../python3-pillow/CVE-2026-59197.patch       | 76 +++++++++++++++++++
 .../python/python3-pillow_10.3.0.bb           |  1 +
 2 files changed, 77 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-59197.patch

diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-59197.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-59197.patch
new file mode 100644
index 0000000000..ee0ac0abc8
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-59197.patch
@@ -0,0 +1,76 @@
+From cce3bdb867c77a3420261ed1bfdb6b0787ec8fc1 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <radarhere@users.noreply.github.com>
+Date: Sat, 20 Jun 2026 11:53:14 +1000
+Subject: [PATCH] Validate large filter sizes when initializing RankFilter
+
+CVE: CVE-2026-59197
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/cce3bdb867c77a3420261ed1bfdb6b0787ec8fc1]
+
+Backport Changes:
+- Adapted the ImagingExpand check to Pillow 12.2.0's two-margin API.
+  It checks the larger margin and guards against zero before division;
+  the regression test passes both margins.
+
+(cherry picked from commit cce3bdb867c77a3420261ed1bfdb6b0787ec8fc1)
+Signed-off-by: Rohini Sangam <rsangam@mvista.com>
+---
+ Tests/test_image_filter.py | 6 ++++++
+ src/PIL/ImageFilter.py     | 3 +++
+ src/libImaging/Filter.c    | 5 +++++
+ 3 files changed, 14 insertions(+)
+
+diff --git a/Tests/test_image_filter.py b/Tests/test_image_filter.py
+index 47f9ffa3d..cb4c3108f 100644
+--- a/Tests/test_image_filter.py
++++ b/Tests/test_image_filter.py
+@@ -132,6 +132,12 @@ def test_rankfilter_properties() -> None:
+     assert rankfilter.size == 1
+     assert rankfilter.rank == 2
+ 
++    with pytest.raises(ValueError, match="filter size too large"):
++        ImageFilter.RankFilter(23171, 1)
++    im = Image.new("1", (1, 1))
++    with pytest.raises(ValueError, match="filter size too large"):
++        im.im.expand(23171)
++
+ 
+ def test_builtinfilter_p() -> None:
+     builtin_filter = ImageFilter.BuiltinFilter()
+diff --git a/src/PIL/ImageFilter.py b/src/PIL/ImageFilter.py
+index b2c4950d6..9f0f04525 100644
+--- a/src/PIL/ImageFilter.py
++++ b/src/PIL/ImageFilter.py
+@@ -77,6 +77,9 @@ class RankFilter(Filter):
+     name = "Rank"
+ 
+     def __init__(self, size, rank):
++        if size * size * 4 > (2**31 - 1):
++            msg = "filter size too large"
++            raise ValueError(msg)
+         self.size = size
+         self.rank = rank
+ 
+diff --git a/src/libImaging/Filter.c b/src/libImaging/Filter.c
+index 4dcd368ca..50936d52a 100644
+--- a/src/libImaging/Filter.c
++++ b/src/libImaging/Filter.c
+@@ -52,11 +52,16 @@ Imaging
+ ImagingExpand(Imaging imIn, int xmargin, int ymargin) {
+     Imaging imOut;
+     int x, y;
++    int margin;
+     ImagingSectionCookie cookie;
+ 
+     if (xmargin < 0 && ymargin < 0) {
+         return (Imaging)ImagingError_ValueError("bad kernel size");
+     }
++    margin = xmargin > ymargin ? xmargin : ymargin;
++    if (margin > 0 && margin > (INT_MAX / (int)sizeof(FLOAT32)) / margin) {
++        return (Imaging)ImagingError_ValueError("filter size too large");
++    }
+ 
+     imOut = ImagingNewDirty(
+         imIn->mode, imIn->xsize + 2 * xmargin, imIn->ysize + 2 * ymargin);
+-- 
+2.44.4
+
diff --git a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
index 942b0f1af4..4bf13e7bba 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
@@ -19,6 +19,7 @@ SRC_URI = "git://github.com/python-pillow/Pillow.git;branch=main;protocol=https
            file://CVE-2026-112900.patch \
            file://CVE-2026-112400.patch \
            file://CVE-2026-112406.patch \
+           file://CVE-2026-59197.patch \
            "
 SRCREV = "5c89d88eee199ba53f64581ea39b6a1bc52feb1a"
 
-- 
2.34.1

