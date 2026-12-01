Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2991.1796092552606193231
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=B6PBRMOV;
 spf=pass (domain: konsulko.com, ip: 209.85.210.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6642556b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092552; x=1796697352; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkBQdLCkIHcBWwDtnjWTKTGRbNUxdyMhCfGN9u3ITH0=;
        b=B6PBRMOVlTh/5ND5ftEHmXgh1x8U1RN7Zix/RXU/YG5Q7FvWIuGZuojNWzi3Rxxs70
         UflUreiZXmb+1E79BOXHhtGUq2glwhMhS901lk1FkCAuRLX8vjdTn8vJi9xrn4bDukuv
         TsEbZ5+4DxLcbC0qKSIKKmXAUGQp/LNpCN7Gk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092552; x=1796697352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkBQdLCkIHcBWwDtnjWTKTGRbNUxdyMhCfGN9u3ITH0=;
        b=svXxJTfsO3e83qbxsDauHUSj+8qje6HrnsYa3PoIXQ5JXjvy1ucubTvZY+IISYauTC
         NuHIpaEJnFfyTAO0iDy4euqAmzUPdlbJD5ZePCZaWJeGPnR/p1Fa6lp/iGTj0QKGkJyo
         IXltaAVWIQaVlg5rGUc85c2dB4iLZTQ6EEM8WuqJ7V1CaKoXwoyziW+xWKU00/nDLobi
         mMzru1VIYW7qq32W48yGgMtmEyG9X4JsU+Etn2kayAN+mLKS48kKGpczHHdHkIM2lLr8
         ef7RslquvCK8KMoJ2+b/eDrQsHj+jq1bktfrLBABe1BSiRBTo2U8gOB6Su17Q8TjrQ6p
         UKfQ==
X-Gm-Message-State: APuU4Z9L00AX0OOLAwN0KV6xT2tQAEB2En9pcvZ4GiJ2h/Qu1B3eUvYb
	cUSfGgMS6HkPhI1kPQk9Z6rFjWr1uMCwevVeCGQ+HAlhcGWTa8I3yijLv/agxaMG18O9OoZpy1U
	SiSfD
X-Gm-Gg: AZFdTZcHf1gbndn9T5CAr0E0rTQpNgK/kPL5PQtt2ELPxV2suniBZz65Y72MvS+htwg
	WoCvGs9MWImWjFpzG6+hgbczHEdmEIyGbsQaePQAlM+0CZ5IoN3JziC5TJbjsIl/YskO5/Pvn1g
	DCrSorHP+wI16i5ejoKwMcVkQ8PiwlfU30HGn78KCY6HNz446nsaYLd5SczmlmVHMInBc62Cm8s
	6sXakeSJVqNwUbAJ2GTkBFtR2eb4fDsIo+xOC1prWAyR86BbaA4YLqsoEJHEzj9ZGS+D0M5vFBf
	ZF2nu33f1XE78NEUSES1OHYnOuiu9FYL9Pdafp77nws/0+3LyzHjmF6K9eANYuaVWk4KmI23bcx
	kJy3fPTq4EENfM0dDJ5Q3wOvIHY/un7JyL117kJwy296t62ekL7ZB7QhnImUSWvkDdsJh2Bk8eK
	C0hHJ/H9naCk+4zv5xTYHqjCsGfoGSv+RCXDy7HPhJkmKZ1nqvVdP9ecS2kkHeS8kunGQmg7MzR
	gonah0WFyd2jaP1IkYxdG2Hmdc8nScRh/HWBaNGE2UElzUe0NWq+lQtb0UNeVKjaOQrK2RHMoaZ
	zmSn9+i7cAiiexd/Y7KFOSwZCnT8C0CUlt/koUddTnLALY4hl1e1eSTfTQiru1lHA0rLgOmtXzS
	yahERw2+BaRQmEZQ63n2dgETOR3I=
X-Received: by 2002:a05:6a00:2eaa:b0:8b5:fbd0:cb49 with SMTP id d2e1a72fcca58-8c7dd9d6a22mr25326874b3a.21.1796092551949;
        Mon, 30 Nov 2026 18:35:51 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:51 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 08/31] libcompress-raw-zlib-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:08 -0800
Message-ID: <20261201023529.2821291-9-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133660
Content-Type: text/plain; charset="utf-8"

Compress::Raw::Zlib loads its XS code with XSLoader, and falls back to
DynaLoader when XSLoader is missing. The modules in
libcompress-raw-zlib-perl need perl-module-bytes, perl-module-carp,
perl-module-constant, perl-module-exporter and perl-module-xsloader, but
nothing in RDEPENDS pulls them in, so they fail to load unless something
else installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libcompress/libcompress-raw-zlib-perl_2.226.bb        | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/meta-perl/recipes-perl/libcompress/libcompress-raw-zlib-perl_2.226.bb b/meta-perl/recipes-perl/libcompress/libcompress-raw-zlib-perl_2.226.bb
index 4920f28faa..605646e518 100644
--- a/meta-perl/recipes-perl/libcompress/libcompress-raw-zlib-perl_2.226.bb
+++ b/meta-perl/recipes-perl/libcompress/libcompress-raw-zlib-perl_2.226.bb
@@ -25,4 +25,12 @@ do_compile() {
 	cpan_do_compile
 }
 
+RDEPENDS:${PN} += "\
+    perl-module-bytes \
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-exporter \
+    perl-module-xsloader \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

