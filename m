Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2374.1796090174601387646
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=YFKUrqvQ;
 spf=pass (domain: konsulko.com, ip: 209.85.214.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02ee04378so87302545ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090174; x=1796694974; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0R7k+dok6/+4sdXd8kPu9/90IYnuKhCyIK5xX2000kI=;
        b=YFKUrqvQA8Z0QpN6qxDge3YEpQ+1k0Uu95AiwFlkwR/J1WVg6VXk8lrQJtCITtHWMS
         q76UZ6VOM/mRnDqQQ8ukpqj7jZBoDhZgAmsuUHhtLYDi89dG+WV4J/Uw6luBkikPUXbR
         +wtHIHBuD48QvOGM3bo46It2bP+4nF+9+UHFE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090174; x=1796694974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0R7k+dok6/+4sdXd8kPu9/90IYnuKhCyIK5xX2000kI=;
        b=rrEtwvKVT2Lbaa9/t/KWJpHe5j3H1XIrpwZvm4Pjy2qqBhGs8OZ6+9HQr1AQdo/+Ty
         e6vs1+A8B8XLsPkdIDRjoDNVnhwHpHNyXi5fNEIqRbkEL278btkkyxcdgzds/twbuxtq
         uvNb2SDZ8qVtiMO+0zZrAr2Vjq/endBJIga+tlK61xhNnNZjU+ulwbmPk47GEuYQgMId
         snxpuOXidcRdVqpyjQ8AtmNzA0XFuPBkVmCFl6s5GuC0zeJpW0EjorYf2PhcsGGvrwAw
         PNyGshLcbXaYf6cvwYVVjbORtMssi98cr5XWMnlO3Gtc6UwV3nbzVYCzNnPZyXapngUT
         337Q==
X-Gm-Message-State: APuU4Z8rDiu/aRttmYTGARPv8LG8riCGYkeCMK2++naZ81j5OM2qIVk/
	0kjmRD9qXLdyXu9l+W3kb8dLDNapSUUZHGAPlr+7VwlSLm4Aqo0pPzgeth6nsA05GSJPSDliviz
	5HLCD
X-Gm-Gg: AZFdTZf3iph8kZHgpG7BJkM7ZyYk7HgjXv88rmMFKPXWV/l1A2cg5hyxWyo2Dr3jVCj
	H15mTknufR4MLPfio2UUlctg2yf4z6Qq2B6ioPCzBGEgRNNH0CBg7zkb1R4bdG5h7SV8Rw9yjXi
	I/U1h4m86qbEzB9LWjTmJqrXCdlb51MdDD2NW8dzBg7RvYBinCwTu0cf7xZCuBWOUnmUc8bkfJi
	UQTFjJzOSeE5XDJ3e8OSDyCS33gnGSWJGktEvRvEtPIwN7prv13pUVGl9XHZdpe2Eqg+PDC4jPS
	kY2JmJ450ZIhIfEIOr0pUrbtiE8OXYrGFDs9kCR3XPnVPJDYnRwJPg+152Fvkx+AWDpnBd4M4EV
	ZVziNO7tdmIq9u03p+xlb7iSSAq2xi/BZayo7i1F4dIdaxtiohzz3ozJrqVxiuFguyNVnXXJhl9
	1Z972/UeRFMuA2Cwk32XTrlYQUe7/qWAeWLTt0GDr7d5/8fI/CoUYm0yXf1XsXRhqTpa/2Zirrp
	SKpEQMrhm7nmMaxPE81HCaF4ZZC5oYmYGnhoJJj4YDd+RxJG1aYoMxZSyoqh4GPLZ0SdzMYyUyH
	5zW/aVr8u6yP9jXfMwRrApaNTdUC7ZMzmczTVX6Oxk5lnlSvYjs45vXUT63SssfZSU66NhR/mw0
	ZeVFfQyyd4BhjdU4Z2YxWDXYGnrU=
X-Received: by 2002:a17:903:1a68:b0:2f0:2a4b:8f82 with SMTP id d9443c01a7336-2f03f2116fcmr372800965ad.32.1796090173947;
        Mon, 30 Nov 2026 17:56:13 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:13 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 25/26] libio-compress-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:38 -0800
Message-ID: <20261201015526.1956497-26-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133644
Content-Type: text/plain; charset="utf-8"

IO::Uncompress::Base uses IO::File and Symbol, and Compress::Zlib uses
IO::Handle. These only came in indirectly through the perl-module
RDEPENDS that "perl: generate perl-rdepends.txt with perl.req" in
oe-core regenerates without them, so IO::Compress::*,
IO::Uncompress::* and Compress::Zlib would fail to load. The zipdetails
and streamzip scripts also use Data::Dumper, Getopt::Long and feature,
which nothing in RDEPENDS pulls in either.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libio/libio-compress-perl_2.225.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-perl/recipes-perl/libio/libio-compress-perl_2.225.bb b/meta-perl/recipes-perl/libio/libio-compress-perl_2.225.bb
index f8d2eec721..33e01ef01a 100644
--- a/meta-perl/recipes-perl/libio/libio-compress-perl_2.225.bb
+++ b/meta-perl/recipes-perl/libio/libio-compress-perl_2.225.bb
@@ -36,6 +36,12 @@ RDEPENDS:${PN} += "\
     perl-module-utf8 \
     libcompress-raw-bzip2-perl \
     libcompress-raw-zlib-perl \
+    perl-module-data-dumper \
+    perl-module-feature \
+    perl-module-getopt-long \
+    perl-module-io-file \
+    perl-module-io-handle \
+    perl-module-symbol \
 "
 
 inherit update-alternatives
-- 
2.47.3

