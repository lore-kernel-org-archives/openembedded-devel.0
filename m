Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5772.1796805455792520360
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 00:37:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CU0F6TsZ;
 spf=pass (domain: gmail.com, ip: 209.85.221.41, mailfrom: sympthicode@gmail.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso639204f8f.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 00:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805454; x=1797410254; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTWT7Ip/yup+Xy9pTRTL4hdhAC3TUDNkGd1ErzIwvC4=;
        b=CU0F6TsZwdKPgfVJHivgcBzS6O/NAxc6nBNcfh0MLdr8RInS1xSnYGYG7vft+JwCkz
         vRyw+xqlnuhv/U433o0POgEh76ObUhCvwXzX0CUhWf0TwRTUcCvz09rfmQWDgXZ3UN7D
         vMNrTU9qNleD0p8ACkCkjfkjGvdeyFp9+7ODhLxINftSOYNbBQbqQGHJzRhgH1HhoMEg
         imb9L63TQ75FIuPb6ycnLjvGXYjvm6tPJKB6dfmhbltVUOWPFjaoN2LpHN/vNdHDdIbm
         UlwYPWerCFUBY5dCw8S4HaixiHL4CdWjM208FHgd0pn2fb8UrvQCcbuTftO7SXPtL7ru
         OmYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805454; x=1797410254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LTWT7Ip/yup+Xy9pTRTL4hdhAC3TUDNkGd1ErzIwvC4=;
        b=uJe5gk9CIlSy5K6kItEfcqfy/He//eZXayHty1mwn0vrtpN/RAzezlYvO9t/QV0zq9
         D70+XmcqoelFhTTobfHIeKkhFBgLAbn/YjhAqTdT5RctZRiNJAWs7U34ZUAjebIZSOUs
         roLnXKBdLiq+PqP8Aylse1NRWV6vUIwAIlx+O75SjmXcrC64D45Sfq/mXXFhrzpTpEiO
         DWQh9VMcmJv2au5RyIL9OI5Re/E5cAPABNdW1rq7mXmSLz4aMjJekl9xUGVjFGrF/MF1
         5qxAFa/yE3tExHXbudDvrhYAEeoEkbE24IfeLaRu1MI2BKM0AS8qwu6kiDJhbaIKq+8P
         QabQ==
X-Gm-Message-State: APuU4Z9W8UXg8x4Q/yEXjpRRgPyVomP8yiqTDdzChc2GKWGeyTxYx3Ek
	NA42LzhdFV/2khuVO7r8EAHTyJCkNE1CPJ4yI6hRXFxC89BOURkNUnNZ0mq0JQ==
X-Gm-Gg: AZFdTZfy5rt+5yu2ztXMi+XRHePQOi0LB+d8CZjDgWetlkBtzixQN8mypCzc9IDiyy7
	tR0bJGIpwHmkHxKVnutSseR33en8bykQFLow1cWXoQYSs9C/qoNYEGLplxAq2gghUhqRFHj/Kpb
	tWek+gLXG3W/CFKDVrHKfAVPwYSeHD61LhNOc3C9rVWwKgKBoQw3Sgamd5RJna18EMJ4e41ufjV
	93vPm20ZEJBKKEgLXJFOcRfCyHibmoB4ZTvvRa9+KMasneeFbzsvdrxvsPSqBdMiZoZ/uPi6tsR
	TV9xM+hSw6DrbUMIBQVwDrLQ16goy0PqxT9O0ZQ+JX0fv7o/eJuTHoGsxQM3mQFfGMFBYHH3Dnw
	d/ahHfpm91qaHw4vmE64Bcb5bTwP2GAweBt+Ln8gohTkf6F7sijF+PKmNRcpCbIEYt48mSYhDIY
	shDWBqNhdNblUtD4FPQamFNBnrrXsPpKF5j8AFy9PAC6gF5CHdiKXws4ZI1sZqRHJlBKjUHWK6L
	qBtW9dRuNdPUORDGgpNjTmAsdYcM6SYqz5lBNtRECw8Cous76DLBsYj/grR2ql2Pvow9TLAO9Fe
	L+LOSIoP/EQiWLlP1BnivMOpww8fGy5Mag+lS3g0LybEBWjoQj7XYFywCTWlzjnX1F1SpNSPZk2
	zQw==
X-Received: by 2002:a05:600c:46d1:b0:4bb:e287:f4f3 with SMTP id 5b1f17b1804b1-4bc0ed24c60mr38745565e9.15.1796805453698;
        Wed, 09 Dec 2026 00:37:33 -0800 (PST)
Return-Path: <sympthicode@gmail.com>
Received: from FLK-9XB2VN4.home (217.97.79.55.ipv4.supernova.orange.pl. [217.97.79.55])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1768ddsm26244425e9.3.2026.12.09.00.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:37:33 -0800 (PST)
From: Krzysztof Kaszubski <sympthicode@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Krzysztof Kaszubski <sympthicode@gmail.com>
Subject: [meta-oe][wrynose][PATCH] gpsd: fix time_t size on 32 bit kernel
Date: Wed,  9 Dec 2026 09:37:28 +0100
Message-ID: <20261209083729.128355-1-sympthicode@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:37:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134251
Content-Type: text/plain; charset="utf-8"

Partially revert upstream 42309b8f, that includes:

"include/gpsd.h: revert shmTime Sec fields back to time_t"),
which restores the 96-byte struct shmTime layout on 32-bit architectures
built with -D_TIME_BITS=64 and fixes SHM compatibility with chrony.

Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
---
 ...e-ntpshm.h-Partially-revert-42309b8f.patch | 52 +++++++++++++++++++
 .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch

diff --git a/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
new file mode 100644
index 0000000000..ab93244e26
--- /dev/null
+++ b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
@@ -0,0 +1,52 @@
+From 8f7a59f768a87d45f546643ec7ea0546be4e0dbf Mon Sep 17 00:00:00 2001
+From: "Gary E. Miller" <gem@rellim.com>
+Date: Tue, 30 Jun 2026 20:32:13 -0700
+Subject: [PATCH] inclide/ntpshm.h: Partially revert 42309b8f.
+
+Armian uses 64 bit time_t on 32 bit kernel, but does not
+set _TIME_BITS.
+
+Upstream-Status: Backport [https://gitlab.com/gpsd/gpsd/-/commit/8f7a59f768a87d45f546643ec7ea0546be4e0dbf]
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

