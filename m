Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11801.1796296510209463027
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Bd3k6fMo;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso423088b3a.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296509; x=1796901309; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mxuiJ5RpiKClJ/IctA75+flrm7SCnhKoFKaE+YxTVw=;
        b=Bd3k6fMoMT9+I9BVLrVoT2x9Lk2DjvEV9kQGR6bAr28gTXB8Gmqb880ky12kBHoE63
         u45HeozE2GC9ivGLOLDXt/Y7K002HN0Y8FqESHh42jn5/7sHej637QfN3x3m4iv0tS4h
         PP+FC1cIXfAbpmhXGi6rHaKSiHtm4wPbLx8Nw5wkcJY+iBws1Ekr8Jlf/troxWXJoJ3E
         25Y/zawy7Nm+91D8Wm7AD9hmbfF6aYC/pf0cG8tAfhyLla8YIGiNarEVrwdaqO1n3K10
         PGj6HDGkKwKvSBax3Mhv8RQr+gvOVUyvqxU7jnW79J6QaBeSb2rcKwfTco5MRCMaNlXu
         c/Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296509; x=1796901309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mxuiJ5RpiKClJ/IctA75+flrm7SCnhKoFKaE+YxTVw=;
        b=pfV/Ny/3cnVkV+Mp/nBEHjTIaF4GXfpo4fuQYIekzVY5xDuiMi4glG3OAAI2Tt/9oa
         1D7arhAAkLJ1Zr40pv1AHKx9UvBs67UvFW6K0Q4/kK5729YN0/UFTUvQsWYww4uTQGVv
         HbKn4C8e9PB0+1OBBbmkNkg6V0nZF86Q+g8m0xptI+GyMil0EVSVL+P46kJVn5P0V5C0
         HcVn215ywVkYsB7Ql3aVNBUubmOA85nBxzLoPOb5cVjoYIs5DPysrnEWQ3Tx57TakVCs
         s4ikfMmOb90oCGYWczhWk1uKSqIqBd+QrPak8nX5b5TUv4YVkTnd5wMrx0VyOOiMZjS6
         Nqbg==
X-Gm-Message-State: APuU4Z9jB6xn/CO1kqzMuqvBv+FznMYGh0TphGJF66DkcDIbSirKnW+0
	u4sTTg4DnsOtrWFEu5WO2TTqCQMnVHzGr7uX4U6DgmGWpMvAe5oBOvdKaOjIczOW
X-Gm-Gg: AZFdTZdiZJlUqXQLwz5wD2ySNjF8pYKz98d1EWdh38A7WIgIYaC1L66AjaZnMut3h/D
	oNoGVsPmmqIlzKqTOcg4K18n4axBmcW5c45SDFfR9NS5UzT66uCDhgUbYgDDtKmNJxqO8U4n82x
	xIoz2roduNoa5K8rQpywNpucQykDhXNVYKF0Ic2NoKDXC+G6KCMc1q6CEYpIzYhrbL6d7j0yaGZ
	Ems7p4XIz9dVlxHRgVMqw2g7AxPATLRSNvl7Otf4W2o91m2Krtt669wIMx5QQR1TTeI2TjbBIJw
	OnecLF9Lc104L/3HTwtJnR/Ucs9L6nGK/oLtdpEbmntQvqkyCFHdwd4Bd7+7WB32vcE+Zxt8bSQ
	R/lKtZHndQ6ZzQQVI77thWiLrVvMpU2AWY6ntMJnr8RBnQkcERwMOXWO1Ek9Bpfs9uxejpsZ4Wi
	1WkvVz2B9jFl1l/220tkSGwb/4xORz+zRMG1kg7rEcU9GL/oir4g4o9m/MUAc5cpCcj94zQI2bb
	Zt6rKuJmOqrP/7f1edAInmYIoAroBPzTSQlrjxsLb80bAS+KzJyfJXZ3hIM44QAGH6BekzC9tgl
	SdpcRqeSNC7DhX/zEQkciW85EAfMB6Fq67+aZD7XzOKXbuJLuSeZQcIzXlwfI35w6pNN4GPV7Cv
	ylxbjlAZjfWQSz96S/DFEgLqc/ZQuqXEYchLKtnRq4VU=
X-Received: by 2002:a17:90b:4b8b:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5cb696969mr1069509a91.18.1796296509067;
        Thu, 03 Dec 2026 03:15:09 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:08 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 17/95] ndisc6: upgrade 1.0.8 -> 1.0.9
Date: Fri,  4 Dec 2026 00:12:48 +1300
Message-ID: <20261203111406.4182597-17-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133907
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Refresh 0001-Remove-use-of-variables-indicating-buildtime-informa.patch,
upstream already dropped the build date and host name; only the configure
invocation remains.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3afd99700bb93b9dd0996d02abf899e6b492b84d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...riables-indicating-buildtime-informa.patch | 38 ++++++++-----------
 .../{ndisc6_1.0.8.bb => ndisc6_1.0.9.bb}      |  2 +-
 2 files changed, 17 insertions(+), 23 deletions(-)
 rename meta-networking/recipes-support/ndisc6/{ndisc6_1.0.8.bb => ndisc6_1.0.9.bb} (98%)

diff --git a/meta-networking/recipes-support/ndisc6/ndisc6/0001-Remove-use-of-variables-indicating-buildtime-informa.patch b/meta-networking/recipes-support/ndisc6/ndisc6/0001-Remove-use-of-variables-indicating-buildtime-informa.patch
index 7bfb17bf08..b569aa8503 100644
--- a/meta-networking/recipes-support/ndisc6/ndisc6/0001-Remove-use-of-variables-indicating-buildtime-informa.patch
+++ b/meta-networking/recipes-support/ndisc6/ndisc6/0001-Remove-use-of-variables-indicating-buildtime-informa.patch
@@ -10,75 +10,69 @@ Sourced From: https://salsa.debian.org/debian/ndisc6/-/blob/master/debian/patche
 Upstream-Status: Pending
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
 ---
- rdnss/rdnssd.c   | 2 --
- src/addrinfo.c   | 2 --
- src/ndisc.c      | 2 --
- src/tcpspray.c   | 2 --
- src/traceroute.c | 2 --
- 5 files changed, 10 deletions(-)
+ rdnss/rdnssd.c   | 1 -
+ src/addrinfo.c   | 1 -
+ src/ndisc.c      | 1 -
+ src/tcpspray.c   | 1 -
+ src/traceroute.c | 1 -
+ 5 files changed, 5 deletions(-)
 
 diff --git a/rdnss/rdnssd.c b/rdnss/rdnssd.c
-index b87edb2..7201525 100644
+index f03bc1f..7201525 100644
 --- a/rdnss/rdnssd.c
 +++ b/rdnss/rdnssd.c
-@@ -741,8 +741,6 @@ version (void)
+@@ -741,7 +741,6 @@ version (void)
  {
  	printf (_("rdnssd: IPv6 Recursive DNS Server discovery Daemon %s (%s)\n"),
  	        VERSION, "$Rev$");
--	printf (_(" built %s on %s\n"), __DATE__, PACKAGE_BUILD_HOSTNAME);
 -	printf (_("Configured with: %s\n"), PACKAGE_CONFIGURE_INVOCATION);
  	puts (_("Written by Pierre Ynard and Remi Denis-Courmont\n"));
  
  	printf (_("Copyright (C) %u-%u Pierre Ynard, Remi Denis-Courmont\n"),
 diff --git a/src/addrinfo.c b/src/addrinfo.c
-index cd73722..6316abd 100644
+index 23b3c7c..6316abd 100644
 --- a/src/addrinfo.c
 +++ b/src/addrinfo.c
-@@ -148,8 +148,6 @@ static int quick_usage (const char *path)
+@@ -148,7 +148,6 @@ static int quick_usage (const char *path)
  static int version (void)
  {
          printf (_("addrinfo %s (%s)\n"), VERSION, "$Rev$");
--	printf (_(" built %s on %s\n"), __DATE__, PACKAGE_BUILD_HOSTNAME);
 -        printf (_("Configured with: %s\n"), PACKAGE_CONFIGURE_INVOCATION);
          puts (_("Written by Remi Denis-Courmont\n"));
  
          printf (_("Copyright (C) %u-%u Remi Denis-Courmont\n"), 2002, 2007);
 diff --git a/src/ndisc.c b/src/ndisc.c
-index b190b18..6e222a0 100644
+index d6e80da..4a8c70d 100644
 --- a/src/ndisc.c
 +++ b/src/ndisc.c
-@@ -920,9 +920,7 @@ version (void)
+@@ -920,7 +920,6 @@ version (void)
  {
  	printf (_(
  "ndisc6: IPv6 Neighbor/Router Discovery userland tool %s (%s)\n"), VERSION, "$Rev$");
--	printf (_(" built %s on %s\n"), __DATE__, PACKAGE_BUILD_HOSTNAME);
- 
 -	printf (_("Configured with: %s\n"), PACKAGE_CONFIGURE_INVOCATION);
  	puts (_("Written by Remi Denis-Courmont\n"));
  
  	printf (_("Copyright (C) %u-%u Remi Denis-Courmont\n"), 2004, 2007);
 diff --git a/src/tcpspray.c b/src/tcpspray.c
-index 39d8939..6347795 100644
+index 7dac373..6347795 100644
 --- a/src/tcpspray.c
 +++ b/src/tcpspray.c
-@@ -302,8 +302,6 @@ version (void)
+@@ -302,7 +302,6 @@ version (void)
  {
  	printf (_(
  "tcpspray6: TCP/IP bandwidth tester %s (%s)\n"), VERSION, "$Rev$");
--	printf (_(" built %s on %s\n"), __DATE__, PACKAGE_BUILD_HOSTNAME);
 -	printf (_("Configured with: %s\n"), PACKAGE_CONFIGURE_INVOCATION);
  	puts (_("Written by Remi Denis-Courmont\n"));
  
  	printf (_("Copyright (C) %u-%u Remi Denis-Courmont\n"), 2005, 2007);
 diff --git a/src/traceroute.c b/src/traceroute.c
-index 489bc55..604b6af 100644
+index babfaa4..604b6af 100644
 --- a/src/traceroute.c
 +++ b/src/traceroute.c
-@@ -1251,8 +1251,6 @@ version (void)
+@@ -1251,7 +1251,6 @@ version (void)
  {
  	printf (_(
  "traceroute6: TCP & UDP IPv6 traceroute tool %s (%s)\n"), VERSION, "$Rev$");
--	printf (_(" built %s on %s\n"), __DATE__, PACKAGE_BUILD_HOSTNAME);
 -	printf (_("Configured with: %s\n"), PACKAGE_CONFIGURE_INVOCATION);
  	puts (_("Written by Remi Denis-Courmont\n"));
  
diff --git a/meta-networking/recipes-support/ndisc6/ndisc6_1.0.8.bb b/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
similarity index 98%
rename from meta-networking/recipes-support/ndisc6/ndisc6_1.0.8.bb
rename to meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
index 6931c64d4a..3d83b242e9 100644
--- a/meta-networking/recipes-support/ndisc6/ndisc6_1.0.8.bb
+++ b/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "http://www.remlab.net/ndisc6/"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=751419260aa954499f7abaabaa882bbe"
 
-SRCREV = "92e5d1cf6547fe40316b2a6ca2f7b8195ae0cbe5"
+SRCREV = "329ed9780676ad47903bcfdf1c32b2a53574ebeb"
 SRC_URI = "git://git.remlab.net/git/ndisc6.git;protocol=http;branch=master \
            file://0001-autogen-Do-not-symlink-gettext.h-from-build-host.patch \
            file://0001-Remove-use-of-variables-indicating-buildtime-informa.patch \
