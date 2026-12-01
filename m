Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2378.1796090176170459981
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=HNoa1DcL;
 spf=pass (domain: konsulko.com, ip: 209.85.214.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so60836025ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090175; x=1796694975; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEP1RFPeHAK+gIWKV94mPEEhf8exGnhra4n/I7Ai31w=;
        b=HNoa1DcLeC7PnYKyZZP19l3XM6MtwOYxVHEVjVk43MMtwzr58LG4p5YV2f+7IcCd/0
         PhZFfQ514zCSKIZDRuxUfoGF3UuskUl/KPisAQjVy0QLUHQCxyMhi33IF6TrY2OEw6dT
         /aLQ5OzIwqhlKmQly3VFH/jUstRNKtK15QRfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090175; x=1796694975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GEP1RFPeHAK+gIWKV94mPEEhf8exGnhra4n/I7Ai31w=;
        b=p3k6NajToOe5fM7n50j4AATfief9Ve+UsMJwY5zPb4FtEBjzYqQwQFH0rdlGnJx3uv
         j6zeXu4uDIrgMrjs7TEnUrPlyS4Xw/w4GV+b9tBWL5C0aEDOf8tMurZpIueAoOTOfD12
         987fUr6O2TorHj4WwAZIxpSZh4Ex51GBnSSwj/wVrbYs+d/CFAjnAcWPLMieXA/JdNPA
         ff4tq/QYWLSAMGKtb0i2WZRgY/6MISNEP4W1QzKWtPvZoKWE5Lx+PW/VqfmJAkyarAN6
         fOfkTV0d1LhV+p8AsPmBRNv5tRjo6V4r6H6CsJc8cqm7Uj5u4rYd3/a6WNfl8WloqqaE
         Pczw==
X-Gm-Message-State: APuU4Z+L4NC4+n9ECZQnS8r3x15NRJATfLgWxXf5WXckOk2bKDyxV0iG
	5yiDiWTF6W5p/+sM7vnGj/ZqUYrXCOTv50uHMgUxhASJBDDJzu4jzdD1IUt5DjmUcmyA5K8QIh1
	sjYTO
X-Gm-Gg: AZFdTZeUUN3I2pWhYSGOge8I5LCyp2FvHJfmuRdxGnuxgOjDT4XrPXm5f/Rixq3IuYP
	9dGACipeouA9UzZv82wITlNh77IFaUdMSxXedjegONCN3KebtHiV4pTIM070JCNILypUaJrqZxg
	uIGWcVr6emTn21KWdQcrxxyfrKgSnedkHrhRseqkgB0AznD5YEOEtvyXLkgDx/4jb9Hmr9EJjZe
	YHoB8XEKKhZ+L5NkNjRgL/CO8IRbCEII99tMBhC43SqZ8EBO5nc80C34iF+aK5DQUJv6HX835E0
	79+R7tcv8kaUvcwx7cRL1j8M+dY3XI7FMm+8pT6HU7cKFr7BBCNK/dRCtOm8vm8yQ4lbSZC0aoJ
	cQqxq+vTXkQric6b7JpXKweuB/p5EG9RCUHL9/RH8uQPXzkgwP4vPPt+GAS5o6RTfv4sI9CjhYZ
	4UHBAw5hiHQ0VkF9kg99CvDvltTOq95AbdZ4rR7SHMzQyXfJnVsqJWjChf954O6Kl53AxGSURY7
	yLzsKUobDS/Hd9LA3R+4+HlRJfpVJHuVDiCc62GX1gkRIdH4VYyhVJ3EkAuAuNkNYIVpKJFuNm3
	m0CzNVagnkwaz5gR50YePAbgAqlVDSbdDS/rnFYvxGizA5PZXL86+Ur7NbnOtrDxVwwRNzuR6Z4
	nxWFqPEo7x4+0hVc1fuUfjpQtDv8=
X-Received: by 2002:a17:902:dace:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f03f1cd7ecmr396327335ad.45.1796090175548;
        Mon, 30 Nov 2026 17:56:15 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:15 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 26/26] libio-compress-lzma-perl: add perl-module-io-file to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:39 -0800
Message-ID: <20261201015526.1956497-27-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133645
Content-Type: text/plain; charset="utf-8"

The IO::Compress and IO::Uncompress Lzma, Xz and Lzip modules use
IO::File. It only came in indirectly through the perl-module RDEPENDS
that "perl: generate perl-rdepends.txt with perl.req" in oe-core
regenerates without it, so these modules would fail to load.

Found by loading each module on qemux86-64 with only the package and
its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libio/libio-compress-lzma-perl_2.225.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libio/libio-compress-lzma-perl_2.225.bb b/meta-perl/recipes-perl/libio/libio-compress-lzma-perl_2.225.bb
index 5721509797..110cafd3cb 100644
--- a/meta-perl/recipes-perl/libio/libio-compress-lzma-perl_2.225.bb
+++ b/meta-perl/recipes-perl/libio/libio-compress-lzma-perl_2.225.bb
@@ -19,6 +19,7 @@ RDEPENDS:${PN} += "\
     perl-module-autoloader \
     libcompress-raw-lzma-perl \
     libio-compress-perl \
+    perl-module-io-file \
 "
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

