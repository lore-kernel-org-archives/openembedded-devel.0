Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2360.1796090146095588747
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Kw+/3v74;
 spf=pass (domain: konsulko.com, ip: 209.85.214.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0426a65e0so63479995ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090145; x=1796694945; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p91a8CXxyp/kjRJtTwI6t2aaaHUN5P/eR7YkAQYDrT4=;
        b=Kw+/3v74UOHYU2mxgdi9alZAck+pOrTjnvI8xV9+fhWkHYqkxJ6T25SkOLvSjRMgwU
         VlVNTDBwLKKynEJi2fyf5vwpG3pkgN/xVRUcSGpTImkhOHjqJShyEkUhuA8383sPsfDC
         cxAKwDRcXef4n0PD7U/8/eC2kgroSCM2PVTBo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090145; x=1796694945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p91a8CXxyp/kjRJtTwI6t2aaaHUN5P/eR7YkAQYDrT4=;
        b=unOKnje289BaYJFmjYj6xzoCSumOdAXdkj87139/X3ACEBRdoQuOF8EntRWfpYShjl
         1+YPIlzEFbBxGn7N/6mFYSPkw8t1uuPetU7nhAhKgnMHetJYRCR7XKchIA+utUiLEv+Y
         YpmjHkAXv8UA+aeb7RMEmLOwVV2KkI5F7N/EWMBPxrIXIy64jjsgcE8teLQdaOjHx9RA
         hvV0JIOP+Y73SVV78z2K7plaIrwG6jWVA5fCArDhRNU8wz14e4XB28PJAP7wTjJCBKyQ
         OY/+ccpA2rY7ybCdUydySQIksJYx7w+WzM0YXmplegITk8AsOuRFPqL6nJEt6sgiI/t0
         REew==
X-Gm-Message-State: APuU4Z9WGQyzvxE7sBJ5LY4BRRiGFtHL3+XZIqnB/OMZe7CanxeMeD/q
	3kPYWA8p0p40jBNWn8ANCijTw/IhzgCkqB1yfgjZSknPj/NtxRTaspQg8XamF925JOGIBKutX84
	HBkHi
X-Gm-Gg: AZFdTZdkQwSoeY8U/Jp76XFT2Sy47PDDj/h9YLwgUBHtSfkNYv4asJbyJP2b6y2VBPx
	NcBMEgSaifY6h9tKg9WMA4Y3ej13UF7D9erQUOarFIZOZlALPTkDt82bxtoAIAquQ5VoiY8nUpV
	luGfZ/Pc4LtI4DOJWh/jGunhvhv2z5+WeNFy6Efpl1TeZ9oETLmXcj2PoGFk1J90vJBQX+lmGKp
	81AAz+5fR2ZI+pgeClTFs+aGqDFQJliAOLRvapLfqFlhbhGUMY5+XkjAOFS7gh6Tt3+u/wMJ9/L
	pUYAN3DQmDcdnpU7ajyw/ZqGOic8BrfmucBS6xqkPALgNyoKwTL7ZO2uuOfYqbTMKAsRhkraMkf
	BDcha6DuM+Ofzl/BXNpLIR2Cxq8PDTRzYaWUWu68yn4EY9/1t1tjKiYjYm91zmY1/glC7meXuyB
	/HOah4RdEMz4LohNYlZXDso1H8X0SJwXKh4zH47pksxhSNfUzoInbaWtaMola0T3cVbJsy38meo
	Q7JD3bDxQzrX5mSBDqiDhWJ+gxUfgs267sj9NSqpuXav8EyA/JcJcQEU2uw1YIwWbJSGmfbd/t7
	qU7cljbXAbFcJZs5I0lEKtwpCDmL1p4uNo9mLMDHTw1a7Q7L6TNbcl8kkf4a79AwY4xAxUKLw5B
	qd/Wi7OA0NQU8H3eGsafpk/g1Bw4=
X-Received: by 2002:a17:903:298c:b0:2ed:42d5:e682 with SMTP id d9443c01a7336-2f03f21d8f7mr337549665ad.41.1796090145551;
        Mon, 30 Nov 2026 17:55:45 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:45 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 09/26] libxml-libxml-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:22 -0800
Message-ID: <20261201015526.1956497-10-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133628
Content-Type: text/plain; charset="utf-8"

XML::LibXML::Reader uses "use base". perl-module-base so far only came
in indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb b/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
index 91bfaafb07..e8b6e8d2a8 100644
--- a/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
+++ b/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
@@ -17,6 +17,7 @@ RDEPENDS:${PN} += "\
     libxml2 \
     libxml-sax-perl \
     libxml-sax-base-perl \
+    perl-module-base \
     perl-module-encode \
     perl-module-data-dumper \
     zlib \
-- 
2.47.3

