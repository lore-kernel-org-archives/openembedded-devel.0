Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11080.1796626369884073559
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=MFRhNJO0;
 spf=pass (domain: mvista.com, ip: 74.125.82.174, mailfrom: hprajapati@mvista.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so4852854eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 22:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796626369; x=1797231169; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CB8isqHqnvJxeBEoPk+X1qTr0tphh56Vpw5/vsYc/cE=;
        b=MFRhNJO0GT0Q2oHdhDgOBS0OQK13sDjULS6x5Ea+dxUGqpFrOUUzeIRiJbIK5ko8+X
         6rhNoR2coVoDl9u34Run36JcuVzb9sfCBdeSpx9XXza54QKxi77IhnWN2rPzCUWjeSai
         XTyQDmPGc1cROo8VfoemPXsdEA0h4Hn27pqfo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626369; x=1797231169;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CB8isqHqnvJxeBEoPk+X1qTr0tphh56Vpw5/vsYc/cE=;
        b=ekvB6K65yAFYvfDT/rrgtze1Gqzcm2c8bLr3wTfQb9jnxk/douPJ4bc9c0iiR4734e
         H79NzLYlocrmLh3Gtzi6E70uGBwsF8llIT6gA6YGktfAgHlbFWauSZwn5utL3yz+ozhS
         aQezfnoKkilOzsdq3Nji4KjtdN9H4m3/R4sSyQBNysvsEY3O/L/YX3mJAEOhtNTvyZbh
         +qMJ0KdDhXAifRniD8hGojve4rhIbdShpbx3ls8ZSaJr84GhcwOf8Dtm1o4g1QeoMAkV
         L2kQ6BmYwAvLsapQTE9sREsefXGyiZ8VAQ09NoFofqlG7TqvAQ+AxrPzTsdkI+hFmMFq
         HHrA==
X-Gm-Message-State: AB4q+uFrLaYYecQTcmTnDGHzv3DU66hJACUm0JbLAsqyWEuAXbj7NfJm
	iHq/aWmjcQYPEsO+kK/Jw45u4zHtAxQMKbb8leN6FrVZUnBnY3V1cHWSOTwBmTIFQwwxvcNNGc+
	W97EQ
X-Gm-Gg: AZFdTZen5/ZbfAJtgSGpaHTOnDdxmqesZmgags0idx2CSSS1Mkpr6c/y7+jJJFdsXwp
	sP74hdgFY+xlrn+mHiWVBItCkAIvnpXSwY7J1dyv0cvJ7nyPnlvsgvYYTiu3QVzLi6nzwyrf41a
	54KA5Ykq9ruawfg/pBM53LwMa3HUpV3mxTqxtQ0d4LCA4UASn+ensk/jHw5Z5cspgHitV8YNFCx
	3q+mRiT0Kz5nvbV/RdJkLw2r52xCy/hxlETGFFTpq11+JLg+U1M8lCO+1fv5dN4e0rKzEjCjSZP
	+6MzeRNn7GxfiV0rkl7e7Jf8V0owvCPeoGzOv5pctG4smdwRkwSbaPDf8yVEE9IbYeAjvx+9bFt
	pMeYJA4FwiNrMIXhbS2s1PqyWDPVGJv1Y7Z9wGhDkitXAzYuk6YhjG8M7nuCHyzadoq0eLx4nuE
	TqAGaGq3yca5RgJsI556LcgPsZNhJ+0C8WZzkn8SK4OGv3hJNT/PKIYzw9GlYMkunilJs+6+T4C
	4HjNF0NUyeX7OfilWq1et4vpEhcHUON5uViMHvKmTQ3SLhoFqvfIhLZL6yel5UCzd9heiBIsRcQ
	C4KOakmcLJqwoYFmiXEu2wqFCS61Dmky4EL+69TOdQ==
X-Received: by 2002:a05:693c:87d2:20b0:385:8aea:11bf with SMTP id 5a478bee46e88-38752191203mr9469850eec.41.1796626368830;
        Sun, 06 Dec 2026 22:52:48 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm43304342eec.2.2026.12.06.22.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:52:48 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [meta-python][scarthgap][PATCHv2 1/2] python3-pillow: Fix CVE-2026-54059 CVE-2026-54060 CVE-2026-55379
Date: Mon,  7 Dec 2026 12:22:24 +0530
Message-ID: <20261207065230.74282-1-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134173
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [3], [4]
and [5], using the commit shown in [1] & [2].

[1] https://github.com/python-pillow/Pillow/commit/0a263e6264aa5399988d9acd3bbfbca2ca3ec77d
[2] https://github.com/python-pillow/Pillow/commit/ff4f5d4cb68f6cfe9713dd72ad343e505b57b1f5
[3] https://nvd.nist.gov/vuln/detail/cve-2026-54059
[4] https://nvd.nist.gov/vuln/detail/CVE-2026-54060
[5] https://nvd.nist.gov/vuln/detail/cve-2026-55379

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 ...59-CVE-2026-54060-CVE-2026-55379-pre.patch |  50 ++++++
 ...-54059-CVE-2026-54060-CVE-2026-55379.patch | 169 ++++++++++++++++++
 .../python/python3-pillow_10.3.0.bb           |   2 +
 3 files changed, 221 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch

diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch
new file mode 100644
index 0000000000..1cd64582ee
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch
@@ -0,0 +1,50 @@
+From ff4f5d4cb68f6cfe9713dd72ad343e505b57b1f5 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <radarhere@users.noreply.github.com>
+Date: Sat, 1 Mar 2025 21:41:30 +1100
+Subject: [PATCH] Test ValueError
+
+CVE: CVE-2026-54059 CVE-2026-54060 CVE-2026-55379
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/ff4f5d4cb68f6cfe9713dd72ad343e505b57b1f5]
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ Tests/test_font_bdf.py | 13 +++++++++++--
+ 1 file changed, 11 insertions(+), 2 deletions(-)
+
+diff --git a/Tests/test_font_bdf.py b/Tests/test_font_bdf.py
+index 136070f9e..8d78019b3 100644
+--- a/Tests/test_font_bdf.py
++++ b/Tests/test_font_bdf.py
+@@ -1,5 +1,7 @@
+ from __future__ import annotations
+ 
++import io
++
+ import pytest
+ 
+ from PIL import BdfFontFile, FontFile
+@@ -8,13 +10,20 @@ filename = "Tests/images/courB08.bdf"
+ 
+ 
+ def test_sanity() -> None:
+-    with open(filename, "rb") as test_file:
+-        font = BdfFontFile.BdfFontFile(test_file)
++    with open(filename, "rb") as fp:
++        font = BdfFontFile.BdfFontFile(fp)
+ 
+     assert isinstance(font, FontFile.FontFile)
+     assert len([_f for _f in font.glyph if _f]) == 190
+ 
+ 
++def test_valueerror() -> None:
++    with open(filename, "rb") as fp:
++        data = fp.read()
++        data = data[:2650] + b"\x00\x00" + data[2652:]
++        BdfFontFile.BdfFontFile(io.BytesIO(data))
++
++
+ def test_invalid_file() -> None:
+     with open("Tests/images/flower.jpg", "rb") as fp:
+         with pytest.raises(SyntaxError):
+-- 
+2.50.1
+
diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch
new file mode 100644
index 0000000000..058949c38f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch
@@ -0,0 +1,169 @@
+From 7d525ae2ccf9109079f6f640ad88c8cb117853d9 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <3112309+radarhere@users.noreply.github.com>
+Date: Tue, 23 Jun 2026 11:41:22 +1000
+Subject: [PATCH] Add decompression bomb checks to FontFile classes (#9711)
+
+Backport Changes:
+- scarthgap 10.3.0 handles standard and jumbo PCF metrics in separate loops,
+  so the decompression-bomb check is added at both call sites in
+  src/PIL/PcfFontFile.py file, upstream’s shared append helper needs only
+  one check.
+
+Ref: https://security-tracker.debian.org/tracker/CVE-2026-54059
+
+(cherry picked from commit 0a263e6264aa5399988d9acd3bbfbca2ca3ec77d)
+
+CVE: CVE-2026-54059 CVE-2026-54060 CVE-2026-55379
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/0a263e6264aa5399988d9acd3bbfbca2ca3ec77d]
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ Tests/test_font_bdf.py | 10 +++++++++-
+ Tests/test_font_pcf.py | 21 ++++++++++++++++++++-
+ Tests/test_fontfile.py |  7 +++++++
+ src/PIL/BdfFontFile.py |  1 +
+ src/PIL/FontFile.py    |  3 ++-
+ src/PIL/PcfFontFile.py |  2 ++
+ 6 files changed, 41 insertions(+), 3 deletions(-)
+
+diff --git a/Tests/test_font_bdf.py b/Tests/test_font_bdf.py
+index 8d78019b3..156ad9397 100644
+--- a/Tests/test_font_bdf.py
++++ b/Tests/test_font_bdf.py
+@@ -4,7 +4,7 @@ import io
+ 
+ import pytest
+ 
+-from PIL import BdfFontFile, FontFile
++from PIL import BdfFontFile, FontFile, Image
+ 
+ filename = "Tests/images/courB08.bdf"
+ 
+@@ -24,6 +24,14 @@ def test_valueerror() -> None:
+         BdfFontFile.BdfFontFile(io.BytesIO(data))
+ 
+ 
++def test_decompression_bomb() -> None:
++    with open(filename, "rb") as fp:
++        data = fp.read()
++    b = io.BytesIO(data.replace(b"BBX 1 1", b"BBX 13378 13378"))
++    with pytest.raises(Image.DecompressionBombError):
++        BdfFontFile.BdfFontFile(b)
++
++
+ def test_invalid_file() -> None:
+     with open("Tests/images/flower.jpg", "rb") as fp:
+         with pytest.raises(SyntaxError):
+diff --git a/Tests/test_font_pcf.py b/Tests/test_font_pcf.py
+index 997809e46..3aba19a35 100644
+--- a/Tests/test_font_pcf.py
++++ b/Tests/test_font_pcf.py
+@@ -1,11 +1,12 @@
+ from __future__ import annotations
+ 
+ import os
++from io import BytesIO
+ from pathlib import Path
+ 
+ import pytest
+ 
+-from PIL import FontFile, Image, ImageDraw, ImageFont, PcfFontFile
++from PIL import FontFile, Image, ImageDraw, ImageFont, PcfFontFile, _binary
+ 
+ from .helper import (
+     assert_image_equal_tofile,
+@@ -107,3 +108,21 @@ def test_high_characters(request: pytest.FixtureRequest, tmp_path: Path) -> None
+     _test_high_characters(request, tmp_path, message)
+     # accept bytes instances.
+     _test_high_characters(request, tmp_path, message.encode("latin1"))
++
++
++def test_decompression_bomb() -> None:
++    with open(fontname, "rb") as fp:
++        data = fp.read()
++    b = BytesIO(
++        data[:900]
++        + _binary.o32le(0)  # jumbo format
++        + _binary.o32le(1)  # number of metrics
++        + _binary.o16le(0)  # left
++        + _binary.o16le(65535)  # right
++        + _binary.o16le(0)  # width
++        + _binary.o16le(0)  # ascent
++        + _binary.o16le(65535)  # descent
++        + _binary.o16le(0)  # attributes
++    )
++    with pytest.raises(Image.DecompressionBombError):
++        PcfFontFile.PcfFontFile(b)
+diff --git a/Tests/test_fontfile.py b/Tests/test_fontfile.py
+index 206499a04..0908a9953 100644
+--- a/Tests/test_fontfile.py
++++ b/Tests/test_fontfile.py
+@@ -7,6 +7,13 @@ import pytest
+ from PIL import FontFile
+ 
+ 
++def test_decompression_bomb() -> None:
++    font = FontFile.FontFile()
++    font.glyph[0] = ((0, 0), (0, 0, 0, 0), (0, 0, 10000, 10000), Image.new("L", (0, 0)))
++    with pytest.raises(Image.DecompressionBombError):
++        font.compile()
++
++
+ def test_save(tmp_path: Path) -> None:
+     tempname = str(tmp_path / "temp.pil")
+ 
+diff --git a/src/PIL/BdfFontFile.py b/src/PIL/BdfFontFile.py
+index e3eda4fe9..ff71e236e 100644
+--- a/src/PIL/BdfFontFile.py
++++ b/src/PIL/BdfFontFile.py
+@@ -80,6 +80,7 @@ def bdf_char(
+     # and x and y displacement (BBxoff0, BByoff0)
+     # of the lower left corner from the origin of the character.
+     width, height, x_disp, y_disp = (int(p) for p in props["BBX"].split())
++    Image._decompression_bomb_check((width, height))
+ 
+     # The word DWIDTH
+     # followed by the width in x and y of the character in device pixels.
+diff --git a/src/PIL/FontFile.py b/src/PIL/FontFile.py
+index 1e0c1c166..abd092e91 100644
+--- a/src/PIL/FontFile.py
++++ b/src/PIL/FontFile.py
+@@ -74,7 +74,7 @@ class FontFile:
+             if glyph:
+                 d, dst, src, im = glyph
+                 h = max(h, src[3] - src[1])
+-                w = w + (src[2] - src[0])
++                w += src[2] - src[0]
+                 if w > WIDTH:
+                     lines += 1
+                     w = src[2] - src[0]
+@@ -89,6 +89,7 @@ class FontFile:
+         self.ysize = h
+ 
+         # paste glyphs into bitmap
++        Image._decompression_bomb_check((xsize, ysize))
+         self.bitmap = Image.new("1", (xsize, ysize))
+         self.metrics: list[
+             tuple[tuple[int, int], tuple[int, int, int, int], tuple[int, int, int, int]]
+diff --git a/src/PIL/PcfFontFile.py b/src/PIL/PcfFontFile.py
+index 0d1968b14..48c5c3ab1 100644
+--- a/src/PIL/PcfFontFile.py
++++ b/src/PIL/PcfFontFile.py
+@@ -166,6 +166,7 @@ class PcfFontFile(FontFile.FontFile):
+                 descent = i8(fp.read(1)) - 128
+                 xsize = right - left
+                 ysize = ascent + descent
++                Image._decompression_bomb_check((xsize, ysize))
+                 append((xsize, ysize, left, right, width, ascent, descent, 0))
+ 
+         else:
+@@ -179,6 +180,7 @@ class PcfFontFile(FontFile.FontFile):
+                 attributes = i16(fp.read(2))
+                 xsize = right - left
+                 ysize = ascent + descent
++                Image._decompression_bomb_check((xsize, ysize))
+                 append((xsize, ysize, left, right, width, ascent, descent, attributes))
+ 
+         return metrics
+-- 
+2.50.1
+
diff --git a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
index 240fec967f..82de99be96 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
@@ -14,6 +14,8 @@ SRC_URI = "git://github.com/python-pillow/Pillow.git;branch=main;protocol=https
            file://CVE-2026-59198.patch \
            file://CVE-2026-59204.patch \
            file://CVE-2026-112393.patch \
+           file://CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch \
+           file://CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch \
            "
 SRCREV = "5c89d88eee199ba53f64581ea39b6a1bc52feb1a"
 
-- 
2.50.1

