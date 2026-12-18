Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9309.1797595444212397447
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:04:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Qnf/o97f;
 spf=pass (domain: gmail.com, ip: 209.85.128.42, mailfrom: sympthicode@gmail.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18549955e9.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595443; x=1798200243; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jfyi+JogpPz0GV8KasQjNW0J+kpENqQNpeZvgCsjYw=;
        b=Qnf/o97fwP/p+hsPNI+e+ZyWklmSO9EaGVDJQEbymEzQ7r4xyWn1na1ltOSLttDgyc
         SIWykKRyVLXA6ibaBl2fLevWrtvaPXyUHMbdkxwX3fhc2orw5saNP+70Eaj+aSPO01Rt
         BDEPmoNaGUMTREfHDNRHEHl2rnYOAXJ5IcrP5Y9Dpb2FqWfmLhrTED7fCWRINwA6UN0N
         GJ7HQ7yC2jWJfrP0uVNQyZPDLTC5x7h33pvyZKMUsIyW7z4bTh8ro+khpvZxb882Xu2N
         yMrGhNN1xdNsd8Yb6kSpI9U9a7Ut/MWKqjwmSNEnAIJMKk23avGDd4gflAbSCKHXLpN7
         dDVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595443; x=1798200243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jfyi+JogpPz0GV8KasQjNW0J+kpENqQNpeZvgCsjYw=;
        b=hMmIJjKWl32sdXpvnXCMKnCfba+ky2OpxYrbtwsFQyNcw5fWArh0iDPpNn0XHAKWv4
         r+NLCtyWlaHfx7M0gY91WRIMsi11THhtSXNNvUG6Ngo4GUiNnvI7JvxAa0HkIquMispC
         Hz7una3GsqR9AmLDlyzbtB5I6og2NigeQ8GeDr6g4Nmj4Oq1Q3rQkDC16Kw3+z5QSNPp
         gLHQ+zmnuO+p6wlZbq/FLjHgRF/wYv3fRkAo78UjVpe4VH5GKj2vRuwgoDCXIHYT6yJn
         VxWMTG0X9ZS/4Qcg+3SFVNbsMROz0K3ge/Lgz7OeUSYieTkqjVME8/QMwEcpmVG/d6bz
         lBKQ==
X-Gm-Message-State: AB4q+uHNQGCpEIw7Ts9IilYorgxfHT3UXcdcfR4l4h4O2mqR/15D+7lf
	Lpkq0frSK+2LIpJ8enqgsUB/Uxfe2NcEYCT9KkxWoh5mWen9G+s0cu4W90Hnhw==
X-Gm-Gg: AZFdTZfzs+nNQ0elXD+q/Cems9Vk26NPcvHek7vnFnCiBPvy9IFU3+kXTLhjOtXgP3A
	IKehcxJFOZlsy57wAyyNPvjtLgcEjIYW3J39Vxgd9BHLDjTn1c99VwRIu9dn49Sngb2r7k0Rhrm
	+D4bGAUbmQ3BmoM66VQyhdzvaKBJCHkfb0Ms6B2ijp8enkfU9XTvITaAKM9JiqjABO8vIOM2f3D
	9tReFXbNJ2qaSa1wtMfVyp3YTwekkiMMQB87R3u2kdf0MGMnJygHvEtyc/7zxEl1WLidMZzonRc
	O9Y/KOtO49nnGntWcfYPGfqPLCDUl6aFhTwqPmoCYvKudfBZPyy5+t/sI4enb3ElpT/h6UXHUIs
	DAusDsFXH87aE6SNYjbEct2PXKuk13bUhtSI+zxzHzqJoaLuPQVFAODnRKKlzi4TYcp+GXN7O5L
	NgSw8LLRaG5BPhhgCfbpsdvqg9zT6JPPaWy02HML4fiN+eXLv5b9kpnA853gK9jdTOR5Wg0QXsz
	Tzgzics6jF+AavlNHG0Zk/JKn+YwicAJUCSLGJi0/9Um89bJMPX0BlSkoJVJBdoiOXR/5Gl3uPC
	wZhyQOZa4rDCd6urX5UyfQuMg0jG8YY+YYBM4vJBimPDFSxoGRUoiW8gJTvhBlcCpACWa2rMcyY
	qBNkdaz3+nXDIbDf4cuAcXUjvcw==
X-Received: by 2002:a05:600d:3:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bd9e0cf7a1mr68677285e9.31.1797595442294;
        Fri, 18 Dec 2026 04:04:02 -0800 (PST)
Return-Path: <sympthicode@gmail.com>
Received: from FLK-9XB2VN4.home (217.97.92.213.ipv4.supernova.orange.pl. [217.97.92.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm285363095e9.13.2026.12.18.04.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:04:01 -0800 (PST)
From: Krzysztof Kaszubski <sympthicode@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Krzysztof Kaszubski <sympthicode@gmail.com>
Subject: [meta-oe][wrynose][PATCH v2] gpsd: fix time_t size on 32 bit kernel
Date: Fri, 18 Dec 2026 13:03:03 +0100
Message-ID: <20261218120356.102693-1-sympthicode@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134638
Content-Type: text/plain; charset="utf-8"

Partially revert upstream 42309b8f, that includes:

"include/gpsd.h: revert shmTime Sec fields back to time_t"),
which restores the 96-byte struct shmTime layout on 32-bit architectures
built with -D_TIME_BITS=64 and fixes SHM compatibility with chrony.

Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
---
 ...e-ntpshm.h-Partially-revert-42309b8f.patch | 53 +++++++++++++++++++
 .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch

diff --git a/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
new file mode 100644
index 0000000000..9f707e7869
--- /dev/null
+++ b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
@@ -0,0 +1,53 @@
+From 8f7a59f768a87d45f546643ec7ea0546be4e0dbf Mon Sep 17 00:00:00 2001
+From: "Gary E. Miller" <gem@rellim.com>
+Date: Tue, 30 Jun 2026 20:32:13 -0700
+Subject: [PATCH] inclide/ntpshm.h: Partially revert 42309b8f.
+
+Armian uses 64 bit time_t on 32 bit kernel, but does not
+set _TIME_BITS.
+
+Upstream-Status: Backport [https://gitlab.com/gpsd/gpsd/-/commit/8f7a59f768a87d45f546643ec7ea0546be4e0dbf]
+Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
+
+---
+ include/ntpshm.h | 18 +++---------------
+ 1 file changed, 3 insertions(+), 15 deletions(-)
+
+diff --git a/include/ntpshm.h b/include/ntpshm.h
+index c8d5128ad..1c118525d 100644
+--- a/include/ntpshm.h
++++ b/include/ntpshm.h
+@@ -1,5 +1,5 @@
+ /*
+- * This file is Copyright 2015 by the GPSD project
++ * This file is Copyright by the GPSD project
+  * SPDX-License-Identifier: BSD-2-clause
+  */
+ 
+@@ -39,23 +39,11 @@ struct shmTime
+                  *       clear valid
+                  */
+     volatile int count;
+-#if defined(_TIME_BITS) && 64 == _TIME_BITS
+-    /* libc default time_t is 32-bits, but we are using 64-bits.
+-     * glibc 2.34 and later.
+-     * Lower 31 bits, no sign bit, are here. */
+-    unsigned clockTimeStampSec;
+-#else
++    // time_t may be 32 or 64-bit, depending
+     time_t clockTimeStampSec;
+-#endif
+     int clockTimeStampUSec;
+-#if defined(_TIME_BITS) && 64 == _TIME_BITS
+-    /* libc default time_t is 32-bits, but we are using 64-bits.
+-     * glibc 2.34 and later.
+-     * Lower 31 bits, no sign bit, are here. */
+-    unsigned receiveTimeStampSec;
+-#else
++    // time_t may be 32 or 64-bit, depending
+     time_t receiveTimeStampSec;
+-#endif
+     int receiveTimeStampUSec;
+     int leap;                   // not leapsecond offset, a notification code
+     int precision;              // log(2) of source jitter
+
diff --git a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb b/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
index ed16ee4fc1..b63a6c43c7 100644
--- a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
+++ b/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
@@ -13,6 +13,7 @@ SRC_URI = "${SAVANNAH_GNU_MIRROR}/${BPN}/${BP}.tar.gz \
            file://CVE-2026-58459-3.patch \
            file://CVE-2026-60122.patch \
            file://gpsd.init \
+           file://0001-include-ntpshm.h-Partially-revert-42309b8f.patch \ 
            "
 SRC_URI[sha256sum] = "409873f5048462ef1ac413a51ab35caa8b50b31be62b3347bee1cc2994e7c649"
 
-- 
2.43.0

