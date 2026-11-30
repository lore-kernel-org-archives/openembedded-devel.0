Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37236.1796059004755880309
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=La6eRyDB;
 spf=pass (domain: konsulko.com, ip: 209.85.216.44, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5628546a91.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059004; x=1796663804; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gezkl1C1FNwMtRK71bYl4rS+qmURz4KQPERravDPzG0=;
        b=La6eRyDBZ7Sd/W2sKGudX2xzEyNSr82UWH5+JulKEVLGTVYqfZkLXhsugu7YkcsSQQ
         /DFQMGlVMTqqqflfo/IHW9OGqb/S3G81w6l7LqRID+m8pq5Nnu3KL8OdZ0POZEkEWmZF
         EKbK4Inizx2P8fSQnlB0sNj/icyIN5oV7dG9k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059004; x=1796663804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gezkl1C1FNwMtRK71bYl4rS+qmURz4KQPERravDPzG0=;
        b=CcFpZyvZCYbgSxufPxwYTJxSGbjCkzH8kg6DGwAGNHrxf3GIEjtbVokwI2rYKbEkt7
         UoVNekfnXG50EmrKmfI8zwS+Eq5JlAvLUdgPIoWfJMavQgs/G/MuZDBQLFzlVN9xsFZQ
         Uvns7Gxw84pgx/LJQAc6hb75zLDwGWekdIhsv/KEqxK/MQVVCTo9Ba1FIHO/PpScE5k7
         74GhldpGGcDB0a7zacyvEYg0sWAGdQWmNA48LrlRvh2YYXJVlKRzwEWcLJj/DoPa5RgF
         h4qelq65dkiqGLgq/IetAjfx4wJ32tgOyYY52/UmpW/s+jnwM4G9McNoyGNMIMA3mXFO
         rmjA==
X-Gm-Message-State: APuU4Z+K/DkQVp5CoWWgvlRE+U3QctrsTzQ5qQsesN73DYE7DQHAMzNS
	Uv6F0w4YvKgcF0wa99fLYtOFKCNIMLwfIIz6sm2lVibilw0EX2+jM0o482kIppGLZ4YFlXYLxAE
	OgdfM
X-Gm-Gg: AZFdTZcHM5OpPo6AelfxwhZ7H5RCJfI9LrWs3iVNjT+Fx64/Wro+AXDkueME0wdy0jt
	JKSIDraqYRZTK+6QVW17+PCqgYXk3VKjHWqWfqzxG9QWoWI0Ti+dqyinYz1nCZs0n+GKJUKraZv
	bG/7qjgZfuU6adASpaKJpyC/PYhqU7Sx1jU4OhXSE89HmaAautGYHxUDTABMOfaHpGBK4NJCel5
	Rjuv6XzNgm4lQNJI73ay0Z8JitHwJHh22tBQvEFLhHmt4uvstVGirBue8mxFBXQFOUinJbCAHG+
	qsk85PmpsDMDCCHO14QzOGXBN6vdwDW3S18+LOG5RPEN0LTSXvgBlPpcC7e3FIsp71fs5/mMggZ
	3vx4p76ylrz6aaFNX3RWtui7ONKLko51jPJ6cVnHblPXZo7NVchUZa5e05l9U6jFcw35qMYaPsB
	XPEx8U8uuTy7w1AWsEcykJjdx7784yv7ZOrntTTsTeQn2A9oIFhI93KL2yUdnogIHekhB67mxKa
	Civ2ErH/gs1JvXChksAUGZcORvZgr8ZngAsOO8Af+y6hOs33jHJOn5oQa2ZaOL868KIisRB7Tf4
	q1WYpsnsns6R2mCS7Z2gy556vmBL4cGG/brV9QdvgpkPJouymYTd+WJBbOeFKYJLyYceVu6Xp1k
	j50t5w68nfFsjpBUPU5BmEIYbipY=
X-Received: by 2002:a17:90b:3c0c:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b532db04fdmr13446047a91.22.1796059003871;
        Mon, 30 Nov 2026 09:16:43 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:43 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 06/10] libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:34 -0800
Message-ID: <20261130171625.722642-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133581
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

Term::ReadKey inherits from DynaLoader, which so far only came in
indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb b/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
index 8136f9f1f2..744953869b 100644
--- a/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
+++ b/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
@@ -26,6 +26,8 @@ DEPENDS = "libterm-readkey-perl-native"
 
 inherit cpan ptest-perl
 
+RDEPENDS:${PN} += "perl-module-dynaloader"
+
 RDEPENDS:${PN}-ptest += " \
     perl-module-test-more \
 "
-- 
2.47.3

