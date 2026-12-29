Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.641.1798569901363687587
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pACsyvBm;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12213514eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569901; x=1799174701; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=InDrivws8oGxMUDPGSHCYYzjeowzjyuYdS8mSHpH+p8=;
        b=pACsyvBmPGz8OURdYxWpBp+9MGPKqPNS2IdFfmWKqmMgRTNEhsOSBDH3hcyRws009V
         jprS41CLTWFVriO7aVE15eOHf/KLxVeR+HFDbPF4pld8ox7HX2aRXO5xw+FxthLhKajS
         H7skeKgIXy1X4yLH6+O2DCJyIH1Gm6RC7wPnN0xaceTKbD2+IHibJbr21hVWPBxrMpZu
         t+W+LnWXe0Ja8MxWEH4urGwfVKJq8Pse/+kKI+D5WNYvMsmRzXe29yQ+yOKFLJY379nn
         mybNkVOZewX0qlUl623pI/r/r7b5683XMahO8EvM+RQ5F/a4My620cMiyHTNB2n6mN2k
         ocqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569901; x=1799174701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=InDrivws8oGxMUDPGSHCYYzjeowzjyuYdS8mSHpH+p8=;
        b=mBpHmuchjYOOVwIntoE7eNklvHjNWYlK1iukFkvVvjBXdNWYjsd2Kpyb8cMFoOkwFt
         +9Zip8SfkBJUrDRFesi4wFEDxe5jIvH3mdmX2nTOtgLvNfOgGhhxF+E1Gk7kyEDCrvIK
         Nxx/3AqVGpbN476Z07rITa9t/gHHl5pUM4WVLYVuSHhLPTwv17S6vW7k08QY7R49ibac
         Q0UsAVRaVtqkhFUar0JwK/wYgmJaLDTqn6SZlBR46sjNtkcVdB7UNj+mG70PzNrxniFm
         jR1/+5MC94bmUeL94b+sdjMCZb2k5Cz9/pySFB9Qem8GWGvYhTbAIhBpx6Z107fDgGuY
         /Z1A==
X-Gm-Message-State: AB4q+uHoSQyebOoIQp+aIv/7DqfcwdrRHoqMsll58ZdnAPmgpCaxoAIr
	1+NCy8OYZEMEzqUF+klaDaWhUO117e+U0lteT1enocmH3PMaYvxgMxsq28VFXR1Ygbk=
X-Gm-Gg: AZFdTZd9pAuLNVLjN2iCaO4vNdik4n4eqnTX/eIGyT3gdnoZ3Zho6O3V9K8qRi4D6FM
	6Jrbla4Gh6vWvkJXVRfvdvR3GQFnHJsMT3Gap6CQEXU2cQEq4bFbhP+j/rTAGpOAt86Th+7JikF
	UQ1rnbIE8H9sY/w0lbmfU03rbS09WiyqqvlETKvmwzeGFjCSzCTKSPR+tmdv+ZTwYVSLJAri7rS
	U/999CkVzK6c/0Njw0zFPuCXr3mUo8MPMAhi+2AXkcU3EzceMEZRX1RN6oOMG8Uv9NrknHOVJ3H
	B3OOxN7nCXuAadUoG0a3sxt9vwtU76G+Xj1J4PycFqQ/+L6dVSS6zVeDSwTrMZ/R3BrUHqd+Rl+
	z0EmYcW3pEK59is8GQlVDh8o0q5P++JGtXGPz/PJpsxXPJ3FLNlAdPitcEt7eu7AITQaK9/MN4h
	j6FiIDzyVO7JcCU2DQBH7irhogEwPD4yhs7/BHcoObWeNjDOf1HsImSwAnQ7j4fjFlgnwuhJCKn
	1K3zrZ9h12Nx9PAAKDPY1lfMMbJ1sDhQmqP52palsOh4kfRE1DVtVvv8FxwBYb6U9AwqZuBpisK
	QVztA2DEWPKXKuYW9aU+bo8NrogZS9rlBwumoSaWaN0lTVxk2D7Kde/noWX7Ctcnhe359vzWnDX
	Dvy7ct2xz4PX2FT/eBAry9EIIz2S/NZBj4jldbBfSJGXfdU3UdApwd3ZIsbmtggjI0siEr5aaHF
	Crk6GHW4w3nBj9dxZSyoCbEUolCosvujFnCu4P2FRen3Lo2I1XA9NX/jArRsn8yYzEy7PdSuv3v
	e4eq23f9Z8WIUcqVSfpOtXQjLopGutMICKJHdUgdIRRcFnVmlBT3Q70g8RRkwtE9ob8H+qnwPiN
	EjMz+lBaFg7ePZuYwA==
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38b145b4e78mr35834527eec.0.1798569900500;
        Tue, 29 Dec 2026 10:45:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.44.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:44:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 02/11] can-utils: Upgrade 2025.01 -> 2026.12
Date: Tue, 29 Dec 2026 10:44:47 -0800
Message-ID: <20261229184456.3644234-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135131
Content-Type: text/plain; charset="utf-8"

Fixes buffer overflows in asc2log, bcmserver, canerrsim, the isobusfs
tools and the CAN frame parser, a NULL pointer dereference in cangw and
endless loops in canlogserver on signals. The isobusfs file server now
checks handles and message lengths and follows ISO 11783-13 for
directory reads and seeks. cangen can mix CAN FD and CAN XL frames, and
candump prints CAN XL flags and can log nanosecond timestamps.

libisobusfs now has a soname (libisobusfs.so.0), so its .so symlink moves
to the -dev package. The time.h patch is upstream. Use the release tag and
add a tag regex for the upstream version check.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ime.h-for-timespec-struct-definition.patch | 28 -------------------
 ...-utils_2025.01.bb => can-utils_2026.12.bb} |  9 +++---
 2 files changed, 5 insertions(+), 32 deletions(-)
 delete mode 100644 meta-oe/recipes-extended/socketcan/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
 rename meta-oe/recipes-extended/socketcan/{can-utils_2025.01.bb => can-utils_2026.12.bb} (90%)

diff --git a/meta-oe/recipes-extended/socketcan/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch b/meta-oe/recipes-extended/socketcan/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
deleted file mode 100644
index 91b9dd3c4e..0000000000
--- a/meta-oe/recipes-extended/socketcan/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 4363ef59cc9f2169455f56453759d4a4d9b89a5f Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 13 Feb 2025 22:14:47 -0800
-Subject: [PATCH] Include time.h for timespec struct definition
-
-Fixes
-git/isobusfs/../libj1939.h:33:18: error: field has incomplete type 'struct timespec'
-   33 |         struct timespec next_send_time;
-      |                         ^
-
-Upstream-Status: Submitted [https://github.com/linux-can/can-utils/pull/579]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- libj1939.h | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/libj1939.h b/libj1939.h
-index 44393a2..7c19f43 100644
---- a/libj1939.h
-+++ b/libj1939.h
-@@ -17,6 +17,7 @@
- #include <linux/can/j1939.h>
- #include <stdbool.h>
- #include <stdint.h>
-+#include <time.h>
- #include <sys/socket.h>
- 
- #ifndef J1939_LIB_H
diff --git a/meta-oe/recipes-extended/socketcan/can-utils_2025.01.bb b/meta-oe/recipes-extended/socketcan/can-utils_2026.12.bb
similarity index 90%
rename from meta-oe/recipes-extended/socketcan/can-utils_2025.01.bb
rename to meta-oe/recipes-extended/socketcan/can-utils_2026.12.bb
index df4f91055d..1cf40877b8 100644
--- a/meta-oe/recipes-extended/socketcan/can-utils_2025.01.bb
+++ b/meta-oe/recipes-extended/socketcan/can-utils_2026.12.bb
@@ -5,11 +5,11 @@ LIC_FILES_CHKSUM = "file://include/linux/can.h;endline=44;md5=a9e1169c6c9a114a61
 
 DEPENDS = "libsocketcan"
 
-SRC_URI = "git://github.com/linux-can/${BPN}.git;protocol=https;branch=master \
-           file://0001-Include-time.h-for-timespec-struct-definition.patch"
+SRC_URI = "git://github.com/linux-can/${BPN}.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "01083a64ebf28cc716efe2d2fd51c141042ae34b"
+SRCREV = "29a478bf414dc04a4b1ef6ef932cd27be7684f66"
 
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig update-alternatives
 
@@ -40,11 +40,12 @@ FILES:${PN}-cantest = " \
 FILES:${PN}-isobusfs = " \
     ${bindir}/isobusfs-cli \
     ${bindir}/isobusfs-srv \
-    ${libdir}/libisobusfs.so \
+    ${libdir}/libisobusfs.so.* \
 "
 
 FILES:${PN}-isobusfs-dev = " \
     ${includedir}/isobusfs* \
+    ${libdir}/libisobusfs.so \
 "
 
 FILES:${PN}-isotp = "${bindir}/isotp*"
