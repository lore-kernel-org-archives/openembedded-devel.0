Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3014.1796092580146325819
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=QmXWmtGd;
 spf=pass (domain: konsulko.com, ip: 209.85.210.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7827403b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092579; x=1796697379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5g3wjmZg4GILq7M7szpSXo4sysbmwcPFqMQHmHjps8=;
        b=QmXWmtGdWMx7f/S0vi4/sBB9pIjdvYifu15/c27NQG9+W602cLgrIfPTBkn4REULQa
         u+3Xh/GymQ1a71i168wOxteb5RPJ5cF8aWTk1c2QCD9ClRzHhRwgc9//iw4XaJBrrljt
         MV/3nnBrFf/qKlCnHinNQfSm0mQNWZI1+H/8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092579; x=1796697379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5g3wjmZg4GILq7M7szpSXo4sysbmwcPFqMQHmHjps8=;
        b=CcZ9FhCqB2Qdwvr3JH74nTBuSGsFrnOxscYHuIAvelXlzUi9VLnnqppkrpo07OsC8J
         dxTRaBbZ9sN1ChNM7YB3ARJ6va40HSdc1rVfABptvxvIEsGO/U8XY6iTCmWvVQnrdWGT
         OBmafo7R75Q85/G2Nrg4lF+9Tb2LWuahw2r819yuY0s0QaWSzb2vN27+rhbRa9U0U+fx
         DkZeDyyEWaTdKgMfeztJid3BK+OYWxUA55F6QPIoTdwILuYMGfamumrqBXw8vx2dQNad
         qEHo3eq1U3ej4MP2Sb926ooZX86U20F7FSNb9la+1u9EXEvny7jP1h+QGWJQt0Wmea+e
         tW1A==
X-Gm-Message-State: APuU4Z/hhzbYyMdlOVbVgYfXDawVB4tIlXD/QooSRkwiktYe1WMkcvJ3
	XMNvxlCG/ExvG6dQYU8W/8H6Qd7A23KUbGFuaqVO1yKMo5dx/j/KYREsA5bFtbI/Q4W14OWemwc
	v90zP
X-Gm-Gg: AZFdTZc8V57UJBxWUMCn6fGcKQERE8S+hs9bUZV8aQ38rpZv2iiwELGaVx9Qq5NPR8Z
	Y+h0tvAY7CSkBRr7Bp7fTegK5+CPpfxD6hhsTrgWnUGtSS1tpOi079usluOvgWxlFHUpbr+0Ft2
	pocTFwFtsK1a/9dSN8jmwlLYWfkkTRsXGRp//HIpkbfVe5nRrwPifZFwT03CG9pjjS6q44FDMAX
	xIw9eQBzko/D+BFBcRml6IpaVGB+ZY8hEK79URrn6LcbcLGVCtK3E60LQ5M4aJC5+dITP4AGdha
	7sK7lIvfwFuZGO9X+DsFIwsmOSeT/Emdrkfc0ttrvrpNDVCZZDh+ZpaPVKSPp/BQiGdBIFISRND
	2xZH/TT73Cygs7a34KCG/zezySfHx6LwcbemjapX1mRI8NICzSM/1VFbPBRQhGlYTbo3TjzwYJf
	uNAv3ldE6l+wBxzY6FXOCykQ1aQKQs88ebuHaL/A4xxN6QGNVUSxUPp31bWvO9e4x5H0d3iY7Ev
	pI76Kk1fzxbXjlPo+oZEuSCaauhAyo0R3Bt5tw8kH0h/rRdjde+XcP4djtZzlXQurXhKhtRYn3v
	QRzVOXtPSfX9Jz9hg8VECtDk1ep2r25Z4lN034XwvcsmtYzKxrT3FQl0bKFE/vVvyHuUJmEnt6j
	9ir0NJ7aKyJSNDtHXMW6BVboOAjsZ
X-Received: by 2002:a05:6a00:440a:b0:857:7337:5db7 with SMTP id d2e1a72fcca58-8c87bac95cfmr31669281b3a.21.1796092579503;
        Mon, 30 Nov 2026 18:36:19 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:19 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 27/31] libperlio-gzip-perl: add perl-module-xsloader to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:27 -0800
Message-ID: <20261201023529.2821291-28-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133679
Content-Type: text/plain; charset="utf-8"

The modules in libperlio-gzip-perl need perl-module-xsloader, but
nothing in RDEPENDS pulls it in, so they fail to load unless something
else installs it. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libperlio-gzip-perl_0.20.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/perl/libperlio-gzip-perl_0.20.bb b/meta-oe/recipes-devtools/perl/libperlio-gzip-perl_0.20.bb
index 7d25ba3c4c..9dc2c7e00f 100644
--- a/meta-oe/recipes-devtools/perl/libperlio-gzip-perl_0.20.bb
+++ b/meta-oe/recipes-devtools/perl/libperlio-gzip-perl_0.20.bb
@@ -24,6 +24,6 @@ do_compile() {
 	cpan_do_compile
 }
 
-RDEPENDS:${PN} += "perl perl-module-perlio"
+RDEPENDS:${PN} += "perl-module-perlio perl-module-xsloader"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

