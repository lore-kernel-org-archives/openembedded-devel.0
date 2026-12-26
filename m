Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38709.1798270102367633476
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jI/ivkgJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7563979eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270102; x=1798874902; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cdB/XJRUoCxhB3NeRyXVfnFahu9Rir1s7JoViM4O3FY=;
        b=jI/ivkgJWl6B1Utphb3G9+ooD4+/CSzWkXAw/69J/7lhGr/0RkbNa9rqB1hGcBUCtI
         xP84ZUvUdSi1wrGosQdIo5poN1oWPCbWXxQNCFAlKA+OCOFt5E4pQ9T6BRCRXGl1jAse
         Jk0cvtG922VQiMfE7jDzWisl8M34NWsidslN8dgBcj1mPLBKesTsEvk18dKoazNfjLiF
         E7Ffx9j4StXe9UQ7MyuQPePs8pXGCRt6Wyw9dmemPq+Y2DcGPoZeTYr07KPDWfnaUEN+
         DoBOnyrWODIQ7PZJ2J6h/UJ3AhNUH3xICXzW1U9xcZM9EMUzCaAcusyr+0+JUdKgsqjE
         A/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270102; x=1798874902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cdB/XJRUoCxhB3NeRyXVfnFahu9Rir1s7JoViM4O3FY=;
        b=2raawXAdPoOrXXs5jg0PIK7ip9qQPNsT/1r2Ru+8verzsR/bqpfeRBSN5JwyG5YjUL
         voHsKhwn8t7jVb7EvoBzeZ5mqGtcKBDtVsMNGgneAlLXQN1tcXNxRWvS6+6GPdEIKeIW
         cHK/mBdYzKQJAJ5Xh8YAvhzGjsqfdE44sVs+7r2l+IZKCJWI23WZGdVex50/4AWoPBY+
         T8aHZRZHZdMnGXhCWAJpbpWpnKZffQHnkk2e6GHRwKi3Lr27N/alwb+U0vXTbM0PhUqc
         XTQ0BmMQ3HfNNkPFJzhL+jsq3cyzBg6l76zHcMkmKjtE7hBEyjdHYI6/tDqQLmjIDBUs
         aiWg==
X-Gm-Message-State: AB4q+uFBvNbKh2hDOr9VwIfxqo6nt87fEbuNtLTbR9atlSDCJYonS0Xr
	Y8IhNEGUsV2IWC8C2TAj74KQSlFgodFuT0g9kv86l8A2CVjfAcm707sLyEG7UfQyPlg=
X-Gm-Gg: AZFdTZfpFbV98wbOHqxta7+evnP8wDVU0O6MJYMHQlMguBU2pIvOR9d4BfV8EqnePnw
	TYbuEBUr04NAGxyg9FOffF7mJqStjo72iF5nYWWioONuJ7cCZ2u1UVXZMRyrh+2etok0FwamWVA
	YD2fk/5uH6cXDrfJOiwMjTRTU8rUsKbYZUBuILN8DYiY/1o0oJaLHLv254qG1/3ojwxp2hc0ELq
	I+AFvCWCb2+YzLJ0lb7REaZzexyqKULygieLw9lSJAwui7TgVSPEzH02KqIWHiOsaCd76JWNXQd
	99g1G+UhLF86F8Bx2wiPSZISKqJbJlU4khF72NFNgaBwG8eF6BDRNlkDyH94eaaFTJVhZRKUxJt
	aeeqSrRrxfXozaFG2ITAu7lVKNokndFZXEYL+VWa0LZE2jtYBXsUzjSglGmV35UVrw0d40zoFSD
	Soz9CC+bLXYbUgBgVCqYtj5oFD+qHwjiKHQUvhTTX3YN2Lm8bgKjWcqcPzzuq6HP8lNn6MD1ap8
	ia9L+x+/6m33IKyH2kjDkCOSu3DNBY1oxNCDtWzAObgnzEKUiGmETlp+xx8V1hEErR4/LIAYpYd
	MsJJm+2LkTFuTq19P0agUGAChmGgX1IiqqLPAgIXl6ad445XJAVTXcr3ml9xDrZ94RbtrS7vIuN
	YlF4RKPgoHndkCNaumiDtyv6K2aHLBzSNG2N8xjX+gV4baU6UKyui+z3z8t1DJD7dWcnT9eCEpB
	IX5mnM2i6UnXUiigQh7VXxmFkxM7CUqJm5jcdsZor4xRp9f9MaqjsQzrFYpU7MbonpohnqVkJgt
	62yxwrdeHf/2PuwCwSkGPiC5MO74eEFTXDBdmP4zCyBDaWdHA8+QPe0FVaouEbpU3PBbf7NJmED
	EDqOFMYM4WCCRypSlPxXfGHxpnhOB+zRsMVBw4+4m0WA/1o=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr17417601eec.27.1798270101703;
        Fri, 25 Dec 2026 23:28:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 20/22] python3-wand: Fix loading ImageMagick on musl
Date: Fri, 25 Dec 2026 23:27:57 -0800
Message-ID: <20261226072759.648047-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135077
Content-Type: text/plain; charset="utf-8"

ctypes.util.find_library() always returns None on musl without a toolchain,
so wand could not be imported at all. Fall back to the sonames.

wand also imports ctypes at run time; add it to RDEPENDS.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...o-the-ImageMagick-7-sonames-on-Linux.patch | 31 +++++++++++++++++++
 .../python/python3-wand_0.7.4.bb              |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-wand/0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch

diff --git a/meta-python/recipes-devtools/python/python3-wand/0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch b/meta-python/recipes-devtools/python/python3-wand/0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch
new file mode 100644
index 0000000000..978acf987d
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-wand/0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch
@@ -0,0 +1,31 @@
+From c50e0d92bbfd35a3ba78744cfcf8eb9cf52674fa Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 25 Dec 2026 17:33:57 -0800
+Subject: [PATCH] api: Fall back to the ImageMagick 7 sonames on Linux
+
+ctypes.util.find_library() needs ldconfig, gcc or ld at run time. musl has
+no ldconfig cache, so on systems without a toolchain it always returns
+None and wand cannot be imported. Let the dynamic loader find the
+libraries by their sonames in that case.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ wand/api.py | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/wand/api.py b/wand/api.py
+index e5acd22..cab345a 100644
+--- a/wand/api.py
++++ b/wand/api.py
+@@ -116,6 +116,9 @@ def library_paths():
+             if libmagick is not None:
+                 yield libwand, libmagick
+             yield libwand, libwand
++            if system == 'Linux':
++                yield ('libMagickWand{0}.so.10'.format(suffix),
++                       'libMagickCore{0}.so.10'.format(suffix))
+ 
+ 
+ def load_library():
diff --git a/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb b/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
index 6948b4d97b..fc1e08764a 100644
--- a/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
+++ b/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
@@ -5,6 +5,7 @@ SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2a2b05e6331064556e971cfa0efca0bf"
 
 SRC_URI += "file://run-ptest"
+SRC_URI += "file://0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch"
 
 SRC_URI[sha256sum] = "97de7565a8c37a89829925092af74d7b39ed18c098455db82ba58573a50422b1"
 
@@ -15,6 +16,7 @@ FILES:${PN}-doc += "${datadir}/README.rst"
 
 RDEPENDS:${PN} += " \
     imagemagick \
+    python3-ctypes \
 "
 
 RDEPENDS:${PN}-ptest += " \
