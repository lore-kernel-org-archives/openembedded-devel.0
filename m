Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37231.1796058995721051345
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gYTUahFX;
 spf=pass (domain: konsulko.com, ip: 209.85.215.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4994467a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796058995; x=1796663795; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z+L/tvc6dzecEAlNGwtdNY3KGbUr7qSC6TxMkeuGN6Y=;
        b=gYTUahFXEPUn9sJOElMtBiyKhESgndOwV0oZrao6S031UQV8h45TSpxILwXMcsnA2n
         tes//pNPfbh6EuTSg15UJQEx/GDKSWeHwRucQbqDrg+Z0ZQT1LUJkmhYPbV0XO6YC1Gx
         2vKWm2Am9m4SJi3C2NeUbmHSJJwprjoJOGFHE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058995; x=1796663795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z+L/tvc6dzecEAlNGwtdNY3KGbUr7qSC6TxMkeuGN6Y=;
        b=FD/TTnl/5ufV4FpWwb80zbvmOYxUnKnL4QTiW2bwMZ/kq/OG0CgcmDgHfCuIBK1vTX
         jz8cG77eAp9YSaxqPlVd8KBHjDzAFZe300G9q47uqFrvtPzWHYwhH++G7tSEUdhShWzm
         9X4lhIdMbLeKfmM5AsF6tK9E4AcZOycLTkiQZ6G6Eg7do7nJBemf6EQZ3vhSWkn75QJH
         qi9WKcNdMEBegaADRp7BG/MyWUNZPK0UHsXIEJecrdQQ/cUloDdchxijFhiS8m7wpO+m
         e7TXn4B+GX2R99VCAnyeyj88LA08qZcueG3fppGNyMKbmXwD3fgPxjwBZ5gR3thcacab
         F13Q==
X-Gm-Message-State: APuU4Z9iAHu/P6IH4c/vCbgJ2iZ9OExf5+OrLPde7T1GODGZEVfUsq5a
	YucpjRWJcngrv/KvpHaGr78ibHVMx2/dEfJLGfPGxFBn7icicx3jjcj6vfAoEIfYFMQclYjmdcX
	LLC+Y
X-Gm-Gg: AZFdTZciWme2PLjN6XKQp8xP7Ej3LYDLi9F0yrjAOX/9NiPLpCm1L7zmQSRb6xO7BJv
	elyNEImtm3rGjd2w9gEZRQOab2exwACpJ0ByTXSeHHfdS6PoREF7tnn5KoeQg3nN4ySDyjp4EUT
	UfWY6Y6kwpAijz2oGt7MNN/DGTK2pSn4xZqpqFYcHy08e8ac7Vyd/qzlt17IdF/hi7wzDVxFe+7
	EdzjyGDSn/J+f1r+GRrjSvCJy5coyRqZbBQWdUW7iQhhQCqP0pXbl0g3S17Fskpo5AyuhKEqxbf
	rOjbXJ+okZDsIb72gvAWdEM4qZIDbtMFe7cFxVKtgYDEXYzDsQ5+rCzLfljP0ByvooipR/9m0fK
	1us87E8MiA5IQYd4nPWADQh8uvF6lSbhVq10aPdWXAVDZATOE97O/PQwzybr4WNA3RzH/LmrmqW
	n4eDpPrpaIdUdk6BCdAENuC9AhKDUpHSOsD3KaybNtqueJedROwRE00WeVI55DMvzzGCXlgu2PT
	Aq0PU3SOQhwRCldJv3SS5NyxH0aar1htZ0TSGpROtVgZTpklAQlLlenQ1EIX8VUim1HTlOMiTPU
	SRr8F21Dg0O3bbfnbZL4mmsBRGTmZQBPigPKUOvar5/Vit0/SccLmwDd9USxSkowaP66lWmz/AM
	s8GnR7HW9UvlVdIdCx0gq4bcWQ6M=
X-Received: by 2002:a17:90b:53c6:b0:3b5:834a:e1d6 with SMTP id 98e67ed59e1d1-3b5834ae2eemr3999191a91.63.1796058994692;
        Mon, 30 Nov 2026 09:16:34 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:34 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 01/10] libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
Date: Mon, 30 Nov 2026 09:15:29 -0800
Message-ID: <20261130171625.722642-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133576
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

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

