Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11790.1796296491831413248
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MX5trYJF;
 spf=pass (domain: gmail.com, ip: 209.85.215.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7587063a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296491; x=1796901291; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdbOsUUG4xcZ2fXRm7qpl8Rr8d6282PEtYtHikLwXJc=;
        b=MX5trYJFcyxOuXnsT2K+UoXLp4xYwdm5qhQQlfu9/7cfuTMjVRfwdlGKDamg423YJB
         CIlqzWYGuJARetqdWYt2tZMou16uwJAG4zAs7uohOeArcFZi1BhTg3dEGOnMcRuQOCoE
         UsQtxWuMop3fuclYq28sj+OzacBthtAVV2c2OuEtuA2taMWIp2FlRaDAVbAisHIvvrhE
         vRjB5I+me8jebJFTFq6des9/tFGB+FYNawnp7Tei+fhBXQ7DTH6PuqLJXA09cb/nWtx5
         UxZuC/iX4f2dTuv4Tsnegb6+D0viu1T7Go7aPajNqz7eMAPJNmqX3j19DQYNwQrdOoCo
         C/mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296491; x=1796901291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdbOsUUG4xcZ2fXRm7qpl8Rr8d6282PEtYtHikLwXJc=;
        b=I/80JQFtBKpZbNJmIwA5O8is0DkP9VPSC1kJJIKxoX9cg/DRrDmXSOyfZ2C41URaQA
         HebMNzwkF4dY47yk9BK/YJuNJacit+Sdt7UHs1TcegMJ4WmJCU7BS6CzZRZ11HArBhaB
         jYY9V4QHak1NKShTF+xGnbOEVYBbyEZ2yit6J9AUqGxuQL+OsGY38hRzRnIZBWu4Iw8H
         RD3j1XeyDz9qsKPzQtaJAMJBulsb4HYr2DGsOMmLv1Z89N10E7s/eivwoogAccN57xxD
         Y9ZK7ocfGdYm/Vl/oPZTCUMd9YINXdUTC3edH614Osw+eeRU1Ayd+e4yS8wpm2WMte0s
         /q7Q==
X-Gm-Message-State: APuU4Z8CITZOm7jJDu6zxA//kG32E61FuZzX6Ud8WccAVE6Hz7GnP1f6
	Q/2xd6cjC4I1xur9f397YZXNro4LaoEfF+QXHNrKP2qXn9qt7bM+mmIBCMDztRG0
X-Gm-Gg: AZFdTZcmvQU6ZXtrVxamauhbcYVKPOEcLfVbkQuQjegABiyoSz7K2a6m/P6zaWz/Tm+
	HT0hyF9gP8ogAVIYh7PnWVW5pTVMf30lnGRdnE/EPUNwIxOe0fxFB3DLRcpDjvTgjOmJN/UfZqM
	q4Urw4R1aS+VnKyQE/6BkCA3HSNuzaoZMoaYmFALE6lu7pKOyNFbIjEW/cAzHwsG8a3p9m6c8OF
	urA5n0b+bkXzUz/v8zxlqae3hg7DwI0H//CC6AlbfqjwqzALZcJpqSFqHzMVzgHIPevQ/AKdWTb
	f3gMGsYoSzeUqaunotQNj6ico0Ou+w9PJXFh5uCA5mUatncVn3FPGFRy+E7Gu1ffEodALjtiWYW
	TY3+o/wT8JGN9ICS5dV4jftfHyeo+dTsqz6I8wjCZC6jQUCiI1acj7P7Cz7+LZ1fJpTi0nzQvdE
	8sjP/dl2sKUZPr1vTnFiGY+3RY/EeAMBFNHUFhVukeIeg/Uu+WAToXKV4xcAZ9E9vMIdARbcbq8
	CNimudoc62Qhp+ixzUTv+vKxatvnnl3cnJ26J4Tv86z2+zhnY3JpgiMceoeyP9HtP34NGnTv1HG
	StwVs6RLdjT6YaW8t7X1WW2a9bbwO2wdYW+ejj5purVoWTbdvYz7dtQxelBRIjVelB0uQLaJT3x
	0QhROKLXJL6pDZzW+rDnLYA==
X-Received: by 2002:a17:90b:5546:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b41c935639mr47212630a91.46.1796296491210;
        Thu, 03 Dec 2026 03:14:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:50 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 11/95] libgtop: upgrade 2.41.3 -> 2.41.4
Date: Fri,  4 Dec 2026 00:12:42 +1300
Message-ID: <20261203111406.4182597-11-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133901
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: ensure null termination of a buffer and skip the
colon when parsing smaps values.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5c5d0f8c3a26d7dc95b355e84a07e4af3abb98cf)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (85%)

diff --git a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
similarity index 85%
rename from meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
rename to meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
index 7131078994..31cd8ccdd1 100644
--- a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
+++ b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
@@ -7,7 +7,7 @@ inherit gnomebase lib_package gtk-doc gobject-introspection gettext upstream-ver
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
-SRC_URI[archive.sha256sum] = "775676df958e2ea2452f7568f28b2ea581063d312773dd5c0b7624c1b9b2da8c"
+SRC_URI[archive.sha256sum] = "d3c18158549218835a00517d9c454a2de825ac7808efe84101a8b7e2a8ab6663"
 
 UPSTREAM_CHECK_REGEX = "libgtop-(?P<pver>\d+(\.\d+)+).tar"
 
