Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24503.1798190944507675724
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=s0zvcgbL;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2028317b3a.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190944; x=1798795744; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIKudPa3gajZCaHWlSVXyS+j9lWmWFvN7QuU527WuI8=;
        b=s0zvcgbLrzJt2yoP+nN13aZa+amrxLWag+9qF8hx3YqLWlXzxe/BHsrEQsQbir2zds
         ELoo0ypO6WIWUZd6YOOs9/dj8rZXHs4DIr9lPe1NVZyofCdaRHp6S+xQWXYRYFEXv3vf
         DPD2lNfGf6dvlAXmIaJemJxWCUsGl/59PLFxAPYUEai1M6Tw4d+U2vyBqbzekrJEShZp
         lOHRXowMHPXg8tBsQaeyxqoHzpljAkg60yXJ0UHCijPHYF64XbGNCBS0wUTeG+2xznvn
         Hkg0iZd+2zHVZEMVF6cMb5nZ23nC14N5IZxTQ7jRATu2HmJq5X8ZRMZCjDAHeyA3v0Jr
         bc3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190944; x=1798795744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIKudPa3gajZCaHWlSVXyS+j9lWmWFvN7QuU527WuI8=;
        b=PLsGh3ckNunhAzc0+jAPX7irUompS0B72vx+TNMVZoDXF9SBRvc85v5K/fdMC5Kh2i
         TFCWMMRdMphkfXcs2idL9M5Q9NSd9YuBfqrGPl0A30CBrbmMHf7rX1fiFIjOxsVejAuw
         DFJ8Nny1hs1oz5vVNTvVxoj72S5kKZAsAgKn0pVo5fZHGPz+MHuyMrqvcGnrZkXtju+y
         x/P/eZAynXfTIQ5eRhBCuE65za6vTcQWDVBPOxP8VkBeky/QNL7+dwohjGZcrScdPyv8
         fZbyGcsJe6Gd7RWqpDTwNFMUiJAMLy7cP7PlNqQkuFh+btUIy2PAZUOjzE3rmfSoFuCS
         zDdw==
X-Gm-Message-State: AB4q+uHDm7okZeXHe9V67yPR0VQGF71/cdKlywNkZgiW3s7O5bYpmzfr
	ixGlwQ+n+vr42mQi5RI9pgl/Bv5EF4sJcmyzhmlqUOc6uaupErjZYweK1Z2xbg==
X-Gm-Gg: AZFdTZcOpPYjLWMyD5jhFy2H2hMIIhdFpaGOd++2QyjYANJ2dF7AR7ge+b1H8y49xVO
	zMezf0RmFitQwu2oODNeZYqdHpC9uj+r1JD9OOE6nIonpysozXEoMez9EGUtwn5RZrjj/UcS52d
	2w06Fte+1WLtks7R0/j433/APGZoqnpsnTMLah92U9SqLovhOGvWY51+msfC4j6LXs8ELiz/5Fa
	pF+4DJbGBvpPS/04G3yT+apEGE5yvQ9MoEolXNKq4DgJvlSibF+b2cb46gTFzOLAWe2k/B6bItd
	1YANGfYnYbP7Y9kKw61NSDMKrw2O5IuMc3ihdkmfve873QrK1XIhed4Z/G7X2HF2vIHZt2JjroW
	RY7JZlaB3oWdnC5feUyRr5tPEuKfh9femiC1P2QFysNyrlHBvQ97alWIUrmOKYQldF2cQMVkwvM
	9UCygT7NOX8LiHMi16QHYbxItr1o+WRZBcQKe+mC9Sk88oTkjnhFHAN99n93qNsmYZ6J0e4s+QL
	H0Og/LlgUkuSChKj6YseZmPO+av0LjFT86w+s+xbALyhB4Pm8XUH5N6m+YRvndVzOy3m+mbK9SK
	6IGE2Wu0BWYU2fDVSWR+7hX1/yj0TYG/GpInbsmDD0AIWYn87cRFlXLcK8lqrif31EL7zDOVedp
	e1hUYMHDSGF1cVsyGZrEQzfcbhr4nJiQJAY9oe32U0XmO
X-Received: by 2002:a05:6a00:b704:b0:89e:37b1:b820 with SMTP id d2e1a72fcca58-8f274c06c82mr6670086b3a.2.1798190943849;
        Fri, 25 Dec 2026 01:29:03 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:03 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 6/12] ettercap: patch CVE-2026-131855
Date: Fri, 25 Dec 2026 22:28:36 +1300
Message-ID: <20261225092842.1485070-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135028
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-131855

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../ettercap/ettercap_0.8.4.1.bb              |  1 +
 .../ettercap/files/CVE-2026-131855.patch      | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131855.patch

diff --git a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
index d3406d2551..03b35c6e8a 100644
--- a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
+++ b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
@@ -31,6 +31,7 @@ SRC_URI = "gitsm://github.com/Ettercap/ettercap;branch=master;protocol=https;tag
            file://CVE-2026-129432.patch \
            file://CVE-2026-131853.patch \
            file://CVE-2026-131854.patch \
+           file://CVE-2026-131855.patch \
            "
 
 SRCREV = "0dc8409779f3a09cbfff4434b9a4d7b33480d88d"
diff --git a/meta-networking/recipes-support/ettercap/files/CVE-2026-131855.patch b/meta-networking/recipes-support/ettercap/files/CVE-2026-131855.patch
new file mode 100644
index 0000000000..adeb786399
--- /dev/null
+++ b/meta-networking/recipes-support/ettercap/files/CVE-2026-131855.patch
@@ -0,0 +1,40 @@
+From 5d2af236adaa0a5ec39e50054a911fef069595c9 Mon Sep 17 00:00:00 2001
+From: "Emilio A. Escobar" <eescobar@gmail.com>
+Date: Fri, 13 Nov 2026 12:36:35 -0800
+Subject: [PATCH] Fix heap over-read in the VNC dissector (GHSA-vphc-c3r7-3mh7)
+
+When the VNC auth-type and challenge share one packet, WAIT_AUTH
+advances ptr past the 4 auth-type bytes but the WAIT_CHALLENGE block
+then gates the 16-byte challenge copy on PACKET->DATA.len >= 16, which
+measures the whole packet. A 16-byte packet reads 3 bytes past the
+disp_data allocation; the bytes are hex-encoded into the challenge
+ettercap prints and logs.
+
+Gate the copy on the bytes actually remaining, end - ptr >= 16.
+
+Co-Authored-By: Devin AI <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+(cherry picked from commit 63d1a8498472cb37f76e12ac49e8c09531933e7b)
+
+CVE: CVE-2026-131855
+Upstream-Status: Backport [https://github.com/Ettercap/ettercap/commit/63d1a8498472cb37f76e12ac49e8c09531933e7b]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/dissectors/ec_vnc.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/dissectors/ec_vnc.c b/src/dissectors/ec_vnc.c
+index 068c4bc4..044d5a1c 100644
+--- a/src/dissectors/ec_vnc.c
++++ b/src/dissectors/ec_vnc.c
+@@ -180,7 +180,10 @@ FUNC_DECODER(dissector_vnc)
+          /* We are waiting for the server challenge */
+          if ((conn_status->status == WAIT_CHALLENGE) && (ptr < end)) {
+             char buffer[17];
+-            if(PACKET->DATA.len >= 16) {
++            /* GHSA-vphc-c3r7-3mh7: DATA.len does not account for the
++             * auth-type bytes already consumed in this packet.
++             */
++            if(end - ptr >= 16) {
+                memcpy(buffer, ptr, 16);
+                buf[16] = 0;
+                /* Saves the server challenge (16byte) in the session data */
