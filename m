Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2368.1796090161170005917
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Uj57WFQf;
 spf=pass (domain: konsulko.com, ip: 209.85.214.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f066274caeso55444145ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090160; x=1796694960; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PC8EQqrYw2VOSvmbZjtZU9G7KkZwhtIr6O+fxaiwqU=;
        b=Uj57WFQf0NiGDhEnqd4rPZMtrZFuA8yjgQVTw2z4kIBNUcPsxDCm1dZhCidxJSPr7S
         v9OJaQdjn7Hlt/NguzZ8/9ys5CADJvniJzVZn873z9M9+ZmijgfJ/B583Cnw2XtztTF3
         Wm2BDwxN0SyVmqbECg6ir3IKJXFEkM6ahzeSM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090160; x=1796694960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PC8EQqrYw2VOSvmbZjtZU9G7KkZwhtIr6O+fxaiwqU=;
        b=u1MaMk+EIKP4J/kD44GZ6E99sawUtIl//YZwGz5ibEf+gtJvrQkWmEGsaTZ3Zbs4xz
         diRwcW2K/FOebCN6Yyq90vBnKePzZRyERjeRIQmWZWXQiLDW8ZDmPcrj5t72bBcSqWjG
         /mbqsC0L/p4damZ5T6hjqQPTVAvjVcZ1ceexIZmLhE3Zac9aZnqgDHeTzwrUxuB/nqe4
         z3thIR8VgRIBRAwOxYMNqHWdIGwgu1hEoajK5CU9QD2REnaa6833nMsdqh+XWq8WY0fa
         m7LbazN65dYDQfWyX+fLvn/eUFVXwcKYdmjTwNvj5UtEJCXW2f/9sOITNvJXVKjCYkoa
         mRmg==
X-Gm-Message-State: APuU4Z8V5Xd+DoY1DlGdhh8q1SE/Zog3UvIj7AMBD9C9B/GAkbMnfdXL
	sfjfYkUR9lLhmG9khFgQL/XUoN/Nxx7wGOWNR7qqDZWWWLsFztcX/ucilEncOaQ+Bq3pzQ3IBbY
	v90Aj
X-Gm-Gg: AZFdTZdQ12C7qlWpXE7KOIbTqYToLHswWm2VAIDJX4EDiWVWbFVkW5VoCGvo4CzJzwa
	6ch5zaWj33p6rwzMqnskkQKB0VITHNLmZKvO4UJusn0onebaTHQLqvlF1F0avp97pUCFDWln2Eo
	z3r6Y/zF+Ho+U4g+BVxjucnIfyPd3Ryc5SUoZ23UDQfoXarfbYLkkh9Facb7D2ZDogDDTJg6JI+
	rIlr3t95yGjJcrUclkZGlyLKMyyP71TuJBQ4F/Dr/EgqFB5gAR/AWGQTC96LPGq0bpEuhXEmB/S
	7gV3Ucnr6nVPq5q26Jrzwc8slgNuNeVhmzm4UwVy0VWTZGu1ujgLx7YvGp/AwqNeQl+B2z8dcTP
	tMjkjSbFs2hFLQL4R1VJ+VSVDj4BwwOqPFu7CjbMxy3cuYenBDQ5O+6acuFksujOoWqzGfRxYnK
	JyFNJOvpIGtsqYpBgJQk+MKQbiJXf8uyQE9FLcWPT1awexJp8bkFJtZhQGamKLvYYdAeIvkOZ2G
	839ICJNQNH12YfsLnOG/pa2KaAhD5u7mA82n629aPi1IqAAwza3zxpPcrneJZ8Cd4Z5OLFStVly
	6nRnzuDAo6N4M3HmD+f61Hdfe8r+J9CnydQR/i2wXwTtV1cR+ytY57QoDHaspFxVNR0oQmKvoTV
	0tt3dnMBqa+kbdr7Ywxpn3RXkvDyX
X-Received: by 2002:a17:903:41c2:b0:2ef:e348:505e with SMTP id d9443c01a7336-2f03f1ed345mr384113135ad.58.1796090160521;
        Mon, 30 Nov 2026 17:56:00 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:00 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 17/26] libfile-fnmatch-perl: add perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:30 -0800
Message-ID: <20261201015526.1956497-18-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133636
Content-Type: text/plain; charset="utf-8"

File::FnMatch loads its XS code with DynaLoader. Nothing in its RDEPENDS
pulls in perl-module-dynaloader, before or after "perl: generate
perl-rdepends.txt with perl.req" in oe-core, so the module fails to load
unless something else installs it. Found by the perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-extended/perl/libfile-fnmatch-perl_0.02.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-extended/perl/libfile-fnmatch-perl_0.02.bb b/meta-oe/recipes-extended/perl/libfile-fnmatch-perl_0.02.bb
index 2329f366df..53fe497c42 100644
--- a/meta-oe/recipes-extended/perl/libfile-fnmatch-perl_0.02.bb
+++ b/meta-oe/recipes-extended/perl/libfile-fnmatch-perl_0.02.bb
@@ -18,4 +18,6 @@ S = "${UNPACKDIR}/File-FnMatch-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-dynaloader"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

