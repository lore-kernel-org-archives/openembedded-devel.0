Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1425.1797537934105706573
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 12:05:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TqpQlH1G;
 spf=pass (domain: gmail.com, ip: 209.85.128.180, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4ea3c5afaso8573167b3.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 12:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537933; x=1798142733; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbAC8+kHx3KXL2d8q/c5uvMhvvMKcpDnOu9a32wRz3c=;
        b=TqpQlH1Ggg6wIslZunbMMCMb1BMLLepifoDTYXRNTIi99CqVbA+nk+zz1t4on2D1qb
         +IGq32n9T5DkhRjm61EcqzfHEekuqERMD2mZi+s9h+WWdorPtN5FvziSQPoOmhM8KrXj
         2MV9Pkfshup+DVXq6foU9R54xwWalFb6qLeOSDTF+QzpnK7WWw6BBRrEbyTSn9RHX5KW
         IX+OoPJVrLktGMHGna+kUG9f1id7PT+aPgXdk0Vdj0UgWFHFyqtM6yRyAGRvgJIrX70k
         0bAvLnW+4cJFBpT808y07TyzzJ4UQLtbPYzREkCMdFxWObNYMSdmiDsl6NpR5WIL/lca
         qOcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537933; x=1798142733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbAC8+kHx3KXL2d8q/c5uvMhvvMKcpDnOu9a32wRz3c=;
        b=oQjd6zpIidb2AmgaFyXTXTC2AcZ/0HI2tRlDgSUGiD1k7cwlyv9N7/wqkXKC+4yIrj
         n5yFsTIsLqmd1/tbsA9clmGI/q8dmxDTKaRGHauNfAm3JQmGE9L0La/TdJ+SWiDnKTUm
         GNYYZCEFI9ADcLDASXj+QkWCwznWxt459JWdAYQBSkjXB4Q1W4T2buR47b8N4kgQ9cH1
         dt5oD2fJMnXZVISOsG/LuQZ23oSoTPMRMmePWLcIZDY6jSWs4NtRA+Yg5jsbuCmCq+hk
         w/8vscwtMeZFDe0GEpNP2HW+5EN50SUcvzzdXmBADWJ3H+6GRHMq1f8Br7NSTBWktG4R
         OdMg==
X-Gm-Message-State: AB4q+uHXNSNQwep2qoEhbVqXxIqFyVbsija59mrp1Zcwds3eUR97cYFp
	8MmVgxdOCxqeTyPFAeMdyAluHZvOQrmHx4fT5ua0liJduS+3u1DnoGfrhzGcNdWS
X-Gm-Gg: AZFdTZcgd03479z8c8K4VHt3zCMFCEGOjkFY60iLykiQxZF5PpZcxh/2o8YieN83QTy
	K7YIM5c834qfYXbN9b9vW+QmnJTNnnYTdR1xKkBtF9zHJFXw1BrO1fbh/FOG+Gh+EMdD7HUokg8
	oTx5ARGlkPKSfOEnz46cOmqWnK7VMkP/Eey+a1sr6N7kOvwd3iQcAwCdoHa1Dw6TmJf+t51OQBv
	TgOGvL66z1PRw/nZL65hWhznteP8npTYy81M3RomjEyAqWe0KVom6dbXPY0DdSEGMGboXEZoPgO
	LZUccJ3QZ+I8aDusz+hbzCA9XWVjFPDWyMYmz8SMG6gnCn75/dAwh4mHUb3cufWv2yKlme3lZ6m
	srNy5Q6D05dWyMGKYEa7KTyFPkeO4urBAxDNE27w23bQCu+IjuyXKh6QzHy5yEaxQ7xGC/6uHNd
	s1RMIR4dz+Yg59VirxLsJRomOTd59NVhAWNnWfMYsxKJCR15ZLiaL6L+/0+Mr60xOCg7ohtxqrf
	nLttbGkQgwRLbWZgTr54bU/YJnMNlPeOmwrWA9akJXAOo0zCLbyoAQ5e9mKdM610Ai4mAqvv111
	6gck1ZI8PhpT9G+ubstgKEZpmoet71VnrEvLhIQr/qEbHAqxxyq+n844X7bIGGk7+Qhgg0iUn6N
	UOXNWyctuGjfSoQzX1krsf3X360ZI9bgt3YFmet1cJNUZrEKB1yPocwgUV2MxIfDm6azor4k=
X-Received: by 2002:a05:690c:60c1:b0:8b3:56bc:497b with SMTP id 00721157ae682-8b7d88d2674mr10524777b3.16.1797537933137;
        Thu, 17 Dec 2026 12:05:33 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7cc5acdf2sm21734947b3.32.2026.12.17.12.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:05:32 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][wrynose][PATCH] php: upgrade 8.5.13 -> 8.5.14
Date: Thu, 17 Dec 2026 15:05:23 -0500
Message-ID: <20261217200523.2775842-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 20:05:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134627
Content-Type: text/plain; charset="utf-8"

This is a security release.

CVE-2026-151113 CVE-2026-150630 CVE-2024-8928 CVE-2026-150739
CVE-2026-150387 CVE-2026-151070 CVE-2026-151070 CVE-2026-150690
CVE-2026-150691 CVE-2026-151112 CVE-2026-151055 CVE-2026-151055
CVE-2026-150728 CVE-2026-128988 CVE-2026-150185

Changelog: https://www.php.net/ChangeLog-8.php#8.5.14

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 meta-oe/recipes-devtools/php/{php_8.5.13.bb => php_8.5.14.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/php/{php_8.5.13.bb => php_8.5.14.bb} (99%)

diff --git a/meta-oe/recipes-devtools/php/php_8.5.13.bb b/meta-oe/recipes-devtools/php/php_8.5.14.bb
similarity index 99%
rename from meta-oe/recipes-devtools/php/php_8.5.13.bb
rename to meta-oe/recipes-devtools/php/php_8.5.14.bb
index 0fbcfd6ea2..4459469875 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.13.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.14.bb
@@ -32,7 +32,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/php-(?P<pver>\d+(\.\d+)+)"
 
 S = "${UNPACKDIR}/php-${PV}"
 
-SRC_URI[sha256sum] = "47d50c36016784a4a71f019cd7bfa29c31e4be0de22d3fa06095b280a6299e2f"
+SRC_URI[sha256sum] = "594630390311b5a5414c10976290c1c7ccc89dfd6527ea8ca9287b6643093c55"
 
 CVE_PRODUCT = "php:php php_group:php"
 
-- 
2.43.0

