Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2353.1796090131713543461
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Bb8V1KkK;
 spf=pass (domain: konsulko.com, ip: 209.85.214.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f052ae3c86so60833605ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090131; x=1796694931; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/OejyUGQzaTYXq8nnwxFCAoZtiF9iFZqKb6C7IWMuU=;
        b=Bb8V1KkKQebBI7kC3038SmXoAkm7Le8ayreSsh6KTrW2OWQ4ex9SQxciYsx/8CC/EX
         r1n8SbK9uYPIPjY6Rgn7EZFJcOII0z4csKk9ZiMnF9PmCdArEJtptiTpo/7hPUwfFLMz
         j3ex7+3sQu5ewFv48a9kxCl0njpvgj14Jm/HA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090131; x=1796694931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/OejyUGQzaTYXq8nnwxFCAoZtiF9iFZqKb6C7IWMuU=;
        b=WFKvfBPTPjYOPoqpwcpNWepsPbXUkNkQpeB3/5TVY2GBUuM99ynI9sPzJUE3c8RVtt
         BbLMDPsXGHp3JMYp2Njyl91Wuwfd6d0RT0mqD5UZCTcfBmuby/n/vaOxog241EweASyN
         PjvKTtAzBEzNbJ9iOF+/I63j0HiLyYIAsSV7u5CrhHU+OMVfstWH6Ud2y8AcYMbbmcbP
         F2/M+dOlwv6ukwACTpEHd1X7Eoscd/gsszAF/UeC2aRPSOG5KrKFgcf5zLRovNVIvRtu
         lKHuoBw5ToLCz7n+dbg3dkJy3gmJT7SkYSeoPO55/pAz8UsjX7ZLpOPk18rOXT4wnmcb
         lG1Q==
X-Gm-Message-State: APuU4Z/W84i/Cu+Ty5mpAxN3vMVNKbu01OXRe2jRf6YB3sPrEI+ZHZFv
	sD/onwfFAKd3s4VKVPoURqfp/p6p78HA2Up2h1U+gGsVnrKXt4PDjI3+WsklPIHo6hNHnhV9fNk
	qdFMG
X-Gm-Gg: AZFdTZerKSpsRO+IEtl2cicQAib6scR55H6CfIV08b2RchrbFhljkDm36WT71v59d52
	xFxgNuMVDh9uYdUHlt9IYFdqixVnLtH8+OU1Zy/LuQcKu60aHNQb7Rl7yrYlUX2eAvpNxKTRL7P
	j4mYKF88VLxsxtwehNsIlXTxVLc2Gyu5sq+kc7miv1Re4iMnB4G7RCgnX7On9S3ccuK3oXr60A6
	tdgtG9CLjqq7xdkeEzS8AzgTFZ7XkgGNm2Lwzvm0klP/X8loUU/A7qR20fLaL2xp8nyoRe9or99
	yxv9xD8fh1OHk+u889F9/S7abdVibmA7y6SR9buVO/k9o10R5mAeQ/DGUQPEMb7EfYby7ibLfDd
	LVwB/Nce1zwAG3SuPxY4CnvThTkEXitHPtfBQM4pnT6eKFvRykplVL5q7I1QQAGJ4wz/1k7Hkd1
	OYE5WNfveErO49liPWKOFA8aY7DJFfsNrgWJRR2soOn+8FheLK1EgUWIWBgzNgiCy5Lf1D1Tyrp
	4AiW3pQ7V6t+hJzSqM4OErFMbJVeksArEPUKWdMbXiefqm7XKm/nYlzEwa9+0JN+zBqeBPEfwru
	iXNWeh5LpXJOKT1hy7p4uZPLS77eCE7UBcsLtp22IrhCl4+hct4DI2uNOfYXAt28jIDYPmt7Jr9
	Hx7KZSjFIKjo+9om8Zc4esd8+J9g=
X-Received: by 2002:a17:902:f54d:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f060c4a543mr343469515ad.61.1796090131031;
        Mon, 30 Nov 2026 17:55:31 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:30 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 01/26] libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
Date: Mon, 30 Nov 2026 17:54:14 -0800
Message-ID: <20261201015526.1956497-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133620
Content-Type: text/plain; charset="utf-8"

t/rsa.t uses "use base". perl-module-base only came in indirectly
through the perl-module RDEPENDS, which "perl: generate perl-rdepends.txt
with perl.req" in oe-core regenerates, so the test would fail.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libcrypt/libcrypt-openssl-rsa-perl_0.41.bb      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-rsa-perl_0.41.bb b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-rsa-perl_0.41.bb
index 0ec5ed4035..0da30977c5 100644
--- a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-rsa-perl_0.41.bb
+++ b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-rsa-perl_0.41.bb
@@ -33,6 +33,7 @@ do_compile() {
 }
 
 RDEPENDS:${PN}-ptest += " \
+    perl-module-base \
     perl-module-file-copy \
     perl-module-test \
     perl-module-test-more \
-- 
2.47.3

