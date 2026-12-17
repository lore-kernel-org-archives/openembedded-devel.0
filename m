Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2990.1797531280594025448
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 10:14:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r6s5QkC3;
 spf=pass (domain: gmail.com, ip: 209.85.128.182, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7c85ac7f6so11400477b3.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531280; x=1798136080; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQsmZa0MTn89RJiyQoKwQxXISPCA0WshFLRJWiUoVhU=;
        b=r6s5QkC3qI8KN7KaVOTBLhxjNeT4x4o36qzEkYsN7xE1lTs99WefvvJaLenpIYVFJJ
         pFeIy+rJzHlZ7bSVyXapDQEt4WHjEfLa1FTrRqvNCcywNDDPgoPhIhEdkwrl9PoMwrX2
         N0p2M2DmVDSoam1ld7T9xDQEksKFJGQ6rIF+zMv8QRqtCt2868t2dsU6P26/f/pH6v9m
         L4ZZRliIN8MnpXh1OUGUCjAgZwgQIT5QWRFG49kRvzFr+i4CtQ5pNHCd7guhAbgp19eI
         h386S/lAFdbnCfyv2Hg+XlE/u2X7NX53ZRdefj1PlqHSLiFBcgHwydhdtpftr8G2bQAh
         DUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531280; x=1798136080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQsmZa0MTn89RJiyQoKwQxXISPCA0WshFLRJWiUoVhU=;
        b=gOCycbljoMnPSK4qj6NamDtvfjywDT3bbMcEG1iApMQRviNkGUV/i6XhMcvn+RHteU
         c7jUTe+PHV1lkDCVehzHXUHJKX3LtlYZy4n3ovNLRGuwY0sV8OxMfwTDxCfGLPcefVlR
         qfKzn+xL5WDYkWdkhmkdTFez8h/dCTVzJ0bYpGl4d2sEgxsfo47RC3d1Nddr9L+oV2NZ
         HJwlXkZZkz5DYXkXoL3kH0VRrDBLCIh9fOzd3JeIguxys1kTxSjwPUAj3xsKc/otwwD3
         OPll0cFGlDjVIR1uUfH8+sptI51cu4ZFaVOiLj007dl/jNOhBbkk8DLqzNVG+eydM1tr
         ZXpw==
X-Gm-Message-State: AB4q+uF3kcvBgKU30Q2eTKhD6607xkE04y/hy3gi5rm7X8WQ83Z6jdv7
	8tQUrRghf0FF381vu+5mcg5TsnkmLLLhP1B3k1budlUduC4cAuxDQqUyOH4Kev9d
X-Gm-Gg: AZFdTZecbVsoGkVKi+JXhUvxorwbm7AzlVpws0X3thkMXdqCqM0TkBoetWHZGb4v70z
	wvPZAKIg1ng/LLfd87kO/eFnc8v7ScguaTR/q0SFWm2WRt4Q+klh6uW5+mFg0X3MMFWDFIziEzB
	jIPvBHSssQalpa+caVPfMOmgcDaI69BLKXG0575cr5XNK5L6F6J6ZXehPVfXcyuGp3zCCduQEix
	9R1+cF1vk/R8flVuZGOPIr9yTjWSTZSYceabNvrAo+X4zk0NxSDT92HIfP3BL8tiCQVDGORbfoi
	V8iggQEB4SSwOdUrkTu7QSIAsqdljbATNAvNSUGGv6HW2twrQOrWHyw9ZEEBEZPWWGjAiCJLCX5
	5i0t4D4x9ohE+I31U/Gxd/XYFHr6mBOT//kk/nDWxdYlXf7MrH7R+gfMu2LA+a7NICstPRaRc4a
	LPF9d53uNKqCCq227D8JTbK4tC1BFAzk/GA9BZ3AykTZP+0lklXwMVD/elNtRhX2M7gyRpr10fG
	9qPtQ4Dyslj5rbDbGAWQqjAL3KLcT+am4nNFhzdKL2tZ51beCwh2W3+mX8kWCTnIvpz+qJREz4f
	oMBrNGDlqqXcmHqLxjkzZQls/+QKGj8RQBZrIzYJtqKpLnFBsL5SqGNvh/hFaE8okEW2tcq1RI2
	wU092r1MVa4ZksZzs5uzVQh1/Dd58VImFdPjzpcGyjRp0Xud1xauqMS1deARFmUPTgwahUJ0=
X-Received: by 2002:a05:690c:a19a:b0:8b5:341:a113 with SMTP id 00721157ae682-8b7d8a21007mr8237737b3.64.1797531279568;
        Thu, 17 Dec 2026 10:14:39 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355766sm42944917b3.6.2026.12.17.10.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:14:39 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][scarthgap][PATCH] php: upgrade 8.2.36 -> 8.2.37
Date: Thu, 17 Dec 2026 13:14:32 -0500
Message-ID: <20261217181432.2514160-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 18:14:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134626
Content-Type: text/plain; charset="utf-8"

This is a security release.

CVE-2026-151113 CVE-2026-150630 CVE-2024-8928 CVE-2026-150739
CVE-2026-150387 CVE-2026-151070 CVE-2026-151083 CVE-2026-150691
CVE-2026-150690 CVE-2026-151112 CVE-2026-150728 CVE-2026-151055
CVE-2026-151056 CVE-2026-128988 CVE-2026-150185

Changelog: https://www.php.net/ChangeLog-8.php#8.2.37

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 meta-oe/recipes-devtools/php/{php_8.2.36.bb => php_8.2.37.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/php/{php_8.2.36.bb => php_8.2.37.bb} (99%)

diff --git a/meta-oe/recipes-devtools/php/php_8.2.36.bb b/meta-oe/recipes-devtools/php/php_8.2.37.bb
similarity index 99%
rename from meta-oe/recipes-devtools/php/php_8.2.36.bb
rename to meta-oe/recipes-devtools/php/php_8.2.37.bb
index c7bffa3087..015063266d 100644
--- a/meta-oe/recipes-devtools/php/php_8.2.36.bb
+++ b/meta-oe/recipes-devtools/php/php_8.2.37.bb
@@ -34,7 +34,7 @@ SRC_URI:append:class-target = " \
           "
 
 S = "${WORKDIR}/php-${PV}"
-SRC_URI[sha256sum] = "f4306b4ada602637ef35df2e0f4aa059d559952bc87926ed746fad2b0a777b72"
+SRC_URI[sha256sum] = "2dd641c14a70a215fd76dcbeb3378deddcb84fcdb89f862e2ddd23a5a5de7186"
 
 CVE_STATUS_GROUPS += "CVE_STATUS_PHP"
 CVE_STATUS_PHP[status] = "fixed-version: The name of this product is exactly the same as github.com/emlog/emlog. CVE can be safely ignored."
-- 
2.43.0

