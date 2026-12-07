Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11089.1796626388721999796
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:53:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=Wc2eTf50;
 spf=pass (domain: mvista.com, ip: 74.125.82.42, mailfrom: hprajapati@mvista.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3577061c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 22:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796626388; x=1797231188; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymBWNWcMy/CK4KhC+XahwxsT+yDeQiA89kluCd+RXs8=;
        b=Wc2eTf503Qy5gwoY1ZfYG0o/d/SkmjubbZPM+/RWvWy6eEIxU8k2oq3cdefYgAuqhk
         Mc/lAO/57mSBHqX7A6kpIoEPZKuBUaJ3NbCuR6Lw9Fl0QxNoBNgnXtyNLCYki4PYcRPb
         sBttRgseneAiuovyXw7Ih1ReuVJ01mFPweols=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626388; x=1797231188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymBWNWcMy/CK4KhC+XahwxsT+yDeQiA89kluCd+RXs8=;
        b=a7PaLzIo5KokyowAKcU+DUUo/dFoWEGlgUfTVJX7kpTlxVbm7vk0DaBHfmYYaEptdG
         0l/c47+Z6NY9d/0DxXTQAuglfyJ6nB4zv8AOHZw3ircBj2vXBwZaH2dKKUreTgoO59yQ
         kEmX+W0G6iwQCu06KhXhyVgm2G8KWeg4FTG52dUVW+BHTpqAVsLM/j5wYIuB5LZnGmwM
         eTvh5WcVAdMl1VPXcjEx92DNoDq0Srr7PvTzW5s2uIESTsQhOSYhEVSOllDmFR14Jra7
         8S/FolkPBqQYWhwLvE+wf7EGnQruYHY0mVWCUa/PnB7Ur9iZtjA1ki1DxmIOTiYv75pO
         gnmQ==
X-Gm-Message-State: AB4q+uHt2p0RXqLSrj7ghZ8Nohv3v/TXBxtC2J/+yxNTkZffEXvRowYt
	NSfHRVEm25uupxP9zjSWvoqt79RxG8opyOf7rSO1HukS8WK1/PNwEFHgBGyrqYhFxJg2yevlRpn
	E76qj
X-Gm-Gg: AZFdTZfeO+BnRbVhH89umid9ZjgJZaFdPku3yWkgPEPZssgrlXlota7fMMCvf0cCCpP
	dZeQbxikjwMlCw63v1I6/6LgS7RN3GESXlnAu0FHAwIAflbTG1w/kJHXy3bOrf67RFQto9drO9/
	K9GkYslW91Ea6IdcL4oI0yG9HoT9acXzCTpfy9jh6rIlmRD8DA0WXb9hop0706guSEkIDoBd9lD
	1P99ZlAAhC3lhmFcs/LSMaEQcNhap7fVPQdsNnRbx5ZQSJ72XmT7yHBF3evHIjPmadpHKn/Odg8
	YryDz74chqczfbk9H9lULsY9DR1o7pSGGcIyJsniPjtytcoYia2ODqXCFL093xGcJWt567jsqWl
	r3w36esfdj8/WK7QfMEdR+II/e5U6DNTxXelgFtzZ/wQHTCiS/JQWq9167wuMe6bFG98FwWGGIp
	T5rSXSBFbEf09qUh1o9j2EQK5/RDxcXJoQEPSFxwfLJM0w/BfoeoLudD6KEWFb4DepmUlzNoW58
	7U0sEi6I3bIniHPhfeEyGJED6DiRXttHPaN58VKZwaS0g9uhPEIbkcVwFkvOoFzNTQOiC8I+pQ0
	/dcqmLkI8awxgfqpJNZur2ZGpy4HljTOnByBg0pU2w==
X-Received: by 2002:a05:7300:4fa5:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3875216ab65mr10792663eec.29.1796626387684;
        Sun, 06 Dec 2026 22:53:07 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm43304342eec.2.2026.12.06.22.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:53:07 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [meta-python][scarthgap][PATCHv2 2/2] python3-pillow: Fix CVE-2026-55380
Date: Mon,  7 Dec 2026 12:22:25 +0530
Message-ID: <20261207065230.74282-2-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207065230.74282-1-hprajapati@mvista.com>
References: <20261207065230.74282-1-hprajapati@mvista.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:53:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134174
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/python-pillow/Pillow/commit/f39b0ae6624eb2d7c5c5d651d9bb5fdbd96a8675
[2] https://github.com/python-pillow/Pillow/security/advisories/GHSA-phj9-mv4w-65pm

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../python3-pillow/CVE-2026-55380.patch       | 66 +++++++++++++++++++
 .../python/python3-pillow_10.3.0.bb           |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch

diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch
new file mode 100644
index 0000000000..0c4ef9658c
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch
@@ -0,0 +1,66 @@
+From 176781ac99ebf9aa5486384e6e2e4896b30d95b5 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <3112309+radarhere@users.noreply.github.com>
+Date: Sun, 21 Jun 2026 14:06:24 +1000
+Subject: [PATCH] Add decompression bomb check to GdImageFile (#9693)
+
+CVE: CVE-2026-55380
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/f39b0ae6624eb2d7c5c5d651d9bb5fdbd96a8675]
+
+(cherry picked from commit f39b0ae6624eb2d7c5c5d651d9bb5fdbd96a8675)
+
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ Tests/test_file_gd.py  | 8 +++++++-
+ src/PIL/GdImageFile.py | 3 ++-
+ 2 files changed, 9 insertions(+), 2 deletions(-)
+
+diff --git a/Tests/test_file_gd.py b/Tests/test_file_gd.py
+index d512df284..3db71463c 100644
+--- a/Tests/test_file_gd.py
++++ b/Tests/test_file_gd.py
+@@ -2,7 +2,7 @@ from __future__ import annotations
+ 
+ import pytest
+ 
+-from PIL import GdImageFile, UnidentifiedImageError
++from PIL import GdImageFile, Image, UnidentifiedImageError, _binary
+ 
+ TEST_GD_FILE = "Tests/images/hopper.gd"
+ 
+@@ -18,6 +18,12 @@ def test_bad_mode() -> None:
+         GdImageFile.open(TEST_GD_FILE, "bad mode")
+ 
+ 
++def test_decompression_bomb() -> None:
++    b = BytesIO(_binary.o16be(65535) + _binary.o16be(50000) + _binary.o16be(50000))
++    with pytest.raises(Image.DecompressionBombError):
++        GdImageFile.open(b)
++
++
+ def test_invalid_file() -> None:
+     invalid_file = "Tests/images/flower.jpg"
+ 
+diff --git a/src/PIL/GdImageFile.py b/src/PIL/GdImageFile.py
+index 88b87a22c..9dd79de3f 100644
+--- a/src/PIL/GdImageFile.py
++++ b/src/PIL/GdImageFile.py
+@@ -29,7 +29,7 @@ from __future__ import annotations
+ 
+ from typing import IO
+ 
+-from . import ImageFile, ImagePalette, UnidentifiedImageError
++from . import Image, ImageFile, ImagePalette, UnidentifiedImageError
+ from ._binary import i16be as i16
+ from ._binary import i32be as i32
+ from ._typing import StrOrBytesPath
+@@ -58,6 +58,7 @@ class GdImageFile(ImageFile.ImageFile):
+ 
+         self._mode = "L"  # FIXME: "P"
+         self._size = i16(s, 2), i16(s, 4)
++        Image._decompression_bomb_check(self.size)
+ 
+         true_color = s[6]
+         true_color_offset = 2 if true_color else 0
+-- 
+2.50.1
+
diff --git a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
index 82de99be96..b8de68fd19 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
@@ -16,6 +16,7 @@ SRC_URI = "git://github.com/python-pillow/Pillow.git;branch=main;protocol=https
            file://CVE-2026-112393.patch \
            file://CVE-2026-54059-CVE-2026-54060-CVE-2026-55379-pre.patch \
            file://CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch \
+           file://CVE-2026-55380.patch \
            "
 SRCREV = "5c89d88eee199ba53f64581ea39b6a1bc52feb1a"
 
-- 
2.50.1

