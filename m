Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37460.1796059011989589503
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=fCS594A9;
 spf=pass (domain: konsulko.com, ip: 209.85.216.54, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso4364745a91.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059011; x=1796663811; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QvLBRLOf7MeJWtqTABl2ur/DnJR7vMYDvmOQM0v510=;
        b=fCS594A9c2vDBjLcxPezszSJ7GxmE+3Ax3IFR6+RhYO3n64A+iXixXwrdy+fh+71jg
         OgrDY5Las7saq1LEWyPLmL1SR7HqsZUmq0aLkFoIY4SiqRvDnKdJrXOqHrTySDmdTw2c
         MGPmaOPpPgKL0JYCFHAJcneM6cG4CoQdMj1MI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059011; x=1796663811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QvLBRLOf7MeJWtqTABl2ur/DnJR7vMYDvmOQM0v510=;
        b=r00QxbXG3OaMUSdtaCZyChBZrttgpueJPxju5pFxagaS//xArQMMnmwBtLLyNicOwh
         5cYahCA0KOZjb/JMAHUIC0UkagXrmdsJ9ZvdQTKSseoysjAz0CeK8WLhfrcYkg1U/sDI
         38o80hjQOYeTY466dtnCW1WxhlA+j6JeNWBgB1QaG5+xjlRScfMeD0GCySoPjjwZCw7P
         OUCpjXYZmhFGsHWmv/QJbch+9dnG+e8Vh18BLf/L6kfFPZ6JwRcriMH5RE9jaztMYcIK
         KIQ/CEZqX2keF+uHXyiAejVYQLmXFeTeSugaehtaZj+9mya5DymiI3RDH08jTPWqUEov
         /waw==
X-Gm-Message-State: APuU4Z9oVgklBuQEnn3N8NP8oaQOtt2RGaJWh+Y6fHv0sTXRtkBIT0kb
	0Len3xYCWDLeBR9d9Zu2b2Uj7VK0cZmoRdqUH10jYGxaEmyfKPPDN3KBN0VlR90LxwMBuA4wP60
	d18p+
X-Gm-Gg: AZFdTZdDp0CuuH54soYoVp46yHcJhDXdqCCeTPoabmJ8kEFVXvOkxZ/cwFYhm0+dj7u
	HbyRdukxyWvdcg1KEK28AQJvXYukLgFR2hdSu/ZNHxLY+c+cMsUf+R5jqAVIvDcDU33l+NLY/NL
	SbKbXe71jMEIZq2IMv1WxWRVsehGkYemGFUoRG+9SEejHc4a1Zr5ry/Ey/oOy6LrfMyG/Jzg35f
	Gpop+2GdufXE0JL3bq0Xoa13YageQRexhcKx5mQJaq+Yx0VhnEeKeH08IPNcAF5zeIOx+mTQq8A
	wbYGkHOB36nsY0LHohE40fSxGrhgqz1w9Q+K3gELyo4EQ3FZu+xM4FFq4y5+tLTS115HibUjKvq
	Pf+VFHgG+IXRy67afEeLk8vsguVg/Ew7oczwX7bKJD2hIlxnnIsnAdJ2eskaG3IvClwgDJGUdV2
	OplOsOg0XqjowVyqGtblQFa2AGNyoBPAMJZLr2OtdfKOnQXBw2cpuy6eaXXlAxNQAUuC8k7jBTe
	gR/bHlKczNk2LtXi9nuR2PFg+pnSZBZmLUoCjEx1hd5zzkpjfx8fMkLCifuDPK4yvd4XPR/a4p8
	8B3kyR3nBqlS7+5Qb4emsUc/wJbjhgfWJs/2vA4BYcdDJc/VqqbUr3YAr677Qi6tpdsxlj5/CBC
	6pGaJnPqewqeIwbnEaWd1LriwxIE=
X-Received: by 2002:a17:90a:e70c:b0:3b3:a9a4:a60e with SMTP id 98e67ed59e1d1-3b41c92643amr32553754a91.25.1796059011194;
        Mon, 30 Nov 2026 09:16:51 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:50 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 10/10] libdbd-sqlite-perl: indent with spaces
Date: Mon, 30 Nov 2026 09:15:38 -0800
Message-ID: <20261130171625.722642-11-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133585
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

Replace the tab indentation in RDEPENDS and do_install_ptest with four
spaces, as in the rest of the recipe. No functional change.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libdb/libdbd-sqlite-perl_1.78.bb          | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
index cbd51a8ea8..54cc204878 100644
--- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
+++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
@@ -24,12 +24,13 @@ DEPENDS += "libdbi-perl-native"
 
 inherit cpan ptest-perl
 
-RDEPENDS:${PN} += "libdbi-perl \
-		   sqlite3 \
-		   perl-module-base \
-		   perl-module-constant \
-		   perl-module-locale \
-		   perl-module-tie-hash \
+RDEPENDS:${PN} += "\
+    libdbi-perl \
+    sqlite3 \
+    perl-module-base \
+    perl-module-constant \
+    perl-module-locale \
+    perl-module-tie-hash \
 "
 
 do_install:append() {
@@ -39,15 +40,15 @@ do_install:append() {
 }
 
 do_install_ptest() {
-	cp -r ${B}/MANIFEST ${D}${PTEST_PATH}
-	chown -R root:root ${D}${PTEST_PATH}
+    cp -r ${B}/MANIFEST ${D}${PTEST_PATH}
+    chown -R root:root ${D}${PTEST_PATH}
 
-	# the t/virtual_table/11_filcontent_fulltext tests load these files directly
-	cp -r ${S}/lib ${D}${PTEST_PATH}
-	cp -r ${S}/inc ${D}${PTEST_PATH}
+    # the t/virtual_table/11_filcontent_fulltext tests load these files directly
+    cp -r ${S}/lib ${D}${PTEST_PATH}
+    cp -r ${S}/inc ${D}${PTEST_PATH}
 }
 
-RDEPENDS:${PN}-ptest += " \
+RDEPENDS:${PN}-ptest += "\
     libtest-nowarnings-perl \
     perl-module-digest-md5 \
     perl-module-encode-encoding \
@@ -58,6 +59,6 @@ RDEPENDS:${PN}-ptest += " \
     perl-module-file-spec-functions \
     perl-module-findbin \
     perl-module-test-more \
-    "
+"
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

