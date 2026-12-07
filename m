Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12786.1796634899242122497
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g4/2FxX4;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so4363499eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634899; x=1797239699; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/Hg4nIlQlG2/XC6AZonclGxHfyVa3VcGsMjl2Zbmhw=;
        b=g4/2FxX4gV51yXbIkFQX69omWXDJ/0bcCSt3kaqc7rXOYU9Sw92rXMRv5RopdlzJXN
         iHOkaB8CgUudjAIvIFCj8/uWkXpdHKdu84UUiMXqSmMEhX++HCj59oCHv9iQDUuvEBVt
         qeHsP3EbfkC4kQPMyxJTV6CBDgQSBaM2k42WVw0D4jV6lnh/hatg19jnEZ9xFV6is9/4
         DevGFXtb8WZR0xKdtUBRmwU0mKirWIAtAN0zkBuOLDcTF6BIuDjfttfK0cdd7Qw5NI6z
         sSxOs7NIQfSFg2tk9s6nXwy+biFydnE/M2UK4Fp6oTC+8oVIg4Zi1rYpraF6F2a/d5XH
         siAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634899; x=1797239699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y/Hg4nIlQlG2/XC6AZonclGxHfyVa3VcGsMjl2Zbmhw=;
        b=iXPJmxWER0qMARFc+eDxkJiHpI0P0hYKLUvjdTxQ8ArPGgsRp9CmJcbWoEZC7qGTNx
         SoYBPn2g+RWSRa1xx0oaYQK+t/yfwBZBqyc/y7IVS0fRH48chXB+cA9vhmkDda1kNxE7
         7SunCTUw7ENPP+0WAwSP0fwl/SXkO7kup742tkNxbC2nx6dPczbA0Ww4YrzZsKcvz4as
         VQqVfRYsS5zap/JdQfpAGk+ptnVTXggNQNgJRAVJO5k4HlhvmA1uWaaXam6yOpPsmmo4
         TfL8dVw/uZplhdivFGW1LAzn/I+UFYGHN51d/s28BxomLiBlcxo3jQvZ9h3vG6S7VMWQ
         A00g==
X-Gm-Message-State: AB4q+uEKqO7JeEh4PGuJ9kLHBCP3mu/UcdJOsWJovUAA2e5IptQ9CIcE
	MHFLBzqhPY61N9p4HyC+ReE3EORSJkONCDUE9/gG493ziKBzhsfjXztKpF0MitE2atI=
X-Gm-Gg: AZFdTZc7zSW4ESbQ7nY3T3PmCaHL8fYf7mtuMgb6VFE7c2h6NyoVDs8ZRt+F//xsoW+
	MGFGXXZ5PjFm3Hrt+5VXlK3ctiDM3I6AxwRzQyI4SDEQ8iSDEkOkBjQyzZ2HPp6mIBgZ1L5HSmE
	Tftxj5efrTUq3VFhGyJ9YCwcBvcdgLSgXntZ/QZ4lAERj+gUk42pkUaOMQfDTIYGAKFiotxCxV5
	DjSkkxchTshT37vbAvgZk+oDD8IxuzGg8tidDcqAyJxKq0qyEqgU1dzgTJ0vr7kTk1YqMP/vfmu
	Yl2ZsLYtniFXcX0Nen8oCEvSXL7D1gs/Ay3IHdWh/BKpQQfi7mS37P5KB/fPhN/UKviBIJToSPG
	ps0AgFf+sSJEk6aZGahyCUzJqWc2lVrbGvmubRt6mFVTHTOraU3XJZDKDrGeewcVEMCjwrCTsDc
	pNowE1wVJOYSODwntog9CllDoM8c9s1Eav5j5vv8P+G2qaORl/AnkUAiUhH1UNc3S9Q8T8L2wtf
	ZOLfWuyHwVrK2VmgpDXBuO52Llkh2NQ6OaAdK0BVyrNBbHomy/KoUm/J99m7cWldN27X4xbgROO
	+d5FgzQxcK5sylEWhCkTA8FAkJC2qtfpWLpNQJBO3DrrJ41XjHVetcTull8/g4wHQrt5OHEahfO
	Wzl32p1cIQFgPTnWw58wUx/srlqH5nqc+TKA6kdnSksg3JliwOAMYvdCQ0JPlzQpomj2JXYeHCb
	02j1AxfBCITJWwBNxf3Att43cCZqZCT3RYwlGh/hZQ7w3ObnEHoIHk69+BEbvTNdM9+CdV6pkSk
	LLra9ArlaT7u7NukKtEAbWlngVU8VHGwixMXJjYOoWL9Gg22TKErJmMFpN5W7vh3EriJg3ZjG4M
	qHsR
X-Received: by 2002:a05:7300:e122:b0:387:45c1:ddf5 with SMTP id 5a478bee46e88-387520b0f23mr10418787eec.10.1796634898448;
        Mon, 07 Dec 2026 01:14:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/8] python3-pypdf: Upgrade 7.2.0 -> 7.3.0
Date: Mon,  7 Dec 2026 01:14:49 -0800
Message-ID: <20261207091453.3768259-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134187
Content-Type: text/plain; charset="utf-8"

- un-premultiply soft-mask /Matte colors when extracting images
- mask password field values in generated appearance streams
- performance: hex strings read in chunks, embedded JPEGs returned
  unchanged, shared name tree arrays walked once
- ViewerPreferences.PRINT_SCALING deprecated
- fixes for Destination page references and text removal by font

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pypdf_7.2.0.bb => python3-pypdf_7.3.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.2.0.bb => python3-pypdf_7.3.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-pypdf_7.2.0.bb b/meta-python/recipes-devtools/python/python3-pypdf_7.3.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-pypdf_7.2.0.bb
rename to meta-python/recipes-devtools/python/python3-pypdf_7.3.0.bb
index 9033491db7..6f85de591b 100644
--- a/meta-python/recipes-devtools/python/python3-pypdf_7.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pypdf_7.3.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/py-pdf/pypdf"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=15692a75ec5daafc92ff9e5505a17cc5"
 
-SRC_URI[sha256sum] = "b2c637b6f0be3def1f762fd8be20118736bafdffc75badab80db003d7a9ed110"
+SRC_URI[sha256sum] = "770c1297fdaf07e9a9070f835a7342cc3baf0addca7507c2dbc7bb06fa4efd3d"
 
 inherit pypi python_flit_core
 
