Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34388.1798721614482196011
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vlQQSF/j;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so14123257eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721614; x=1799326414; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RzHGDgapwwsPuztB3kNF9ShLBhYWqd6Rt4MbojVJtHs=;
        b=vlQQSF/ja4OFV2PFtxaw1HHj1CbfmK4qs+r+CRbnk6Rp7gEq/tHggc2LkGo9Tztj0T
         5UlIqK/W1YSu6IAudkTI6Mhvxj0XF9fjWl8Bs6qQqh/3/gALS6QcVS8VQK0NB7C+hawr
         +II1GFS6SB8cs+kGLqPzXoAUWX436gMTzTZ1q47SdQQbv6GvXm02SVLMqWT3+AXzmurl
         Y6X89Ww+EVJziOy7f6IwMCjWn2OUftA1RA50QUe+tkaZ/SgXAq38ff5L73cKC3T0uqU5
         LW+Wav2bXLLEHEJjn6ToBVpMp2NiHLYHpIClRS+JwXMAjOAJw5yDTGiNzXEbGoYByzhn
         bQdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721614; x=1799326414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RzHGDgapwwsPuztB3kNF9ShLBhYWqd6Rt4MbojVJtHs=;
        b=mbE8TREdz+CFi9O/nSlefNBSsUiovVsg8UUqVDTG5CMDi38xtqlkA7s56FOg+6xJYm
         /S/qMiRb0FQjdaCyGqiPBGJ+FmJ8JpWqhXOekCubEuSrqqjMG29v8oNZgrL36BHC8eFV
         qyviLd8xfaKNiFTLkz2z+kGCWpuVJ/YCPJYsMvWBTq26ZpNtUVYY1bm5/TZgxMw4dL4B
         yryA5scl4vvxvaLPlwp8x6sKpK5h8VvLVmFdY6Aclgj2wxdeVqxJgXGp6hf02Jepb1Tu
         mNh81V3f1P0JRclAYRkPUckt9gB+n2Naq6v1kPyIKkJdzwQhmU/VPSPZCTDbvmOr4a3c
         9kjw==
X-Gm-Message-State: AB4q+uHtPmRswtoXryfu6rWbnsxj9zv2YX+XCgVi9MXI4GtGKTP6WG/v
	3rUgq1gRbemaX+bp24RNBZHI3TKNnpjzQ9FfYwn8yurFtGAXpoPD8oJ4RO0ai44XoS8=
X-Gm-Gg: AZFdTZf8Ue4DzhmZwPhAgN/xCm1JGn9wWDbz4vZSMVLLetnZ0gd655iPNYnJ7yrZlHY
	0Q5Rei28qBUjNDLhcBW3NWIKxACud9E2zMMUn983xct+b4X6KoXfCFp+Js1GtiFcUbtF+6N2DzP
	v5bdJHJMoVBCIMaGWnZT+F0hETtWn8mtfwnAaPMLGbtS3Pkfvbhvbi9YMokZQen2szFgE5pbJ4b
	cQZEIvuik+AZCyX+AjDYG2X91PwgSEfsQPp/L6tCcXnb2/u2CHlxlzfpryOlel/TxluhE0Eypb5
	+hIRPRyboOo3a4NYJqcxou/EjdMmqTi8O9bL84SA11p19nOZ/NMwST0kpYNGJtxiCoV0yQy4MnZ
	yUvb6wNte54EDIW9Nz7vhOToPWKmzES68hksT/I9/1SF2hyE4t0uUNEpqxfHbDzsJSJljADAA85
	+nz+cMFm06PgapZVrH8HrxVRmElnktHZlfgPjmW/RyCJo303xgfu/f12kCuq0m7r6YLFAj8KWXE
	YdpfQFYqPni5h4kkaxO6Z3noyVvCPKH10Ouc6DK3tMQQ2qqi9GImQigbnHCgCWsEqDs96eE8DzJ
	1Yb9CkynkmEIPOtvkytEGLfFO/71KvoG7FZ4TCZieHL0Tr5tqWCzibdVchkDV2oDLUCZCNZ5+7h
	6Fsqx8LAgHx4sNP8DE2c79Ysl3MJn4zBULDX+gJsWIHRo1zWMXFOjp356F43sYE0X/V/T2GflYo
	gP17a+qPd4r4XXdQ2a0qED+9wTBc9z5TMJiKoSEmt00iBWtNyujaMDA22R87oJEZNpexbDcQZDN
	syvvJjj8ob7FHwjgGDt+vsk1MWAOaXVL5aEKk3fnr6pkiF6f5YUE8yTuPCO4ua2r0pz0JOObI2K
	JxaAfMeyt8s8Db+Ao5tJamvJrQ==
X-Received: by 2002:a05:693c:2d86:b0:38d:5509:3528 with SMTP id 5a478bee46e88-38d55093983mr18788656eec.24.1798721613822;
        Thu, 31 Dec 2026 04:53:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.33
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 09/11] tree-sitter-yaml: Upgrade 0.7.2 -> 0.8.0
Date: Thu, 31 Dec 2026 04:53:22 -0800
Message-ID: <20261231125324.167838-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135218
Content-Type: text/plain; charset="utf-8"

The grammar and the scanner are rewritten. This fixes a write past the
serialization buffer, files with more than 32768 lines, block scalars
after blank lines, flow keys without a value, and errors that dropped the
rest of the file. The parser uses ABI 15 now. The node types and the
queries did not change.

Limit the upstream version check to release tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{tree-sitter-yaml_0.7.2.bb => tree-sitter-yaml_0.8.0.bb}   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-yaml_0.7.2.bb => tree-sitter-yaml_0.8.0.bb} (68%)

diff --git a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.7.2.bb b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.8.0.bb
similarity index 68%
rename from meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.7.2.bb
rename to meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.8.0.bb
index b23932e8e4..0d14060176 100644
--- a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.7.2.bb
+++ b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-yaml_0.8.0.bb
@@ -4,4 +4,5 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=92d9c25147972986a42a9bdc1886746c"
 
 SRC_URI = "git://github.com/tree-sitter-grammars/tree-sitter-yaml.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "7708026449bed86239b1cd5bce6e3c34dbca6415"
+SRCREV = "53883504a69172b4d9e94684ebeacf0b53dc1d83"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
