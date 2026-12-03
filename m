Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11636.1796296607762093410
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g3sagHdP;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb9f760337so476500a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296607; x=1796901407; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+Hyy5wpLPtPvGaP5qiiXsGcfbopfsZJnfIAjjJYX6E=;
        b=g3sagHdPhnbShQTpqvkpVuACvC64T01Oud3z1z4b8NUwcl6E7P5kGeRX8GbnOCqUqb
         FGsLanNARad/aywyMSEUWexdxHvT8Mj0lltmye2UkSOfmW41lq3rm3bvnHLMJkALzPeJ
         +efKr0mV8D6pi+V5GvZVNAVqdX7VtjfFMNuE2YGqbTfeKT8vCXyRNy2+h42bPuUkznpO
         uiBxKgfKqxW7tBnGk1rwcZDP4dX5WfBH59JVlPwVY4IS4Og0ixX9Czx9rdw4Grd/HOdg
         9yVnKO8eCGUEx5XZh/44gxRRNGWqg6EuRKHLtQsjOBJWJytadMD8YX2RHwajnuFJfR/u
         TSQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296607; x=1796901407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j+Hyy5wpLPtPvGaP5qiiXsGcfbopfsZJnfIAjjJYX6E=;
        b=is1CO7Z/MqqY7x7eY6AqQM//6IYSohBhs5GmfmZkiWbPz9kb/KyZnAkpGUCjhGGAHq
         AtrbB5ZY4T+T3Xybwd+UlINdSaMf1yp0vA9guT/MFVWr7W25KvF7ki3TLNKZBFSM9Qg6
         PaLP85JMwDtRtfjl1cGIlMGQi6gOQqnjsUSdvbYDy2CQ2me1twEXfdlteHxoGVdkquxl
         embOS5on/9nfuuF61MYRC3VEKPthO5LvP3Y7IomL/vhqWFD3WN67SyoovkF5P64xkoyt
         bztuwrbLH/Q6o3Kao4TMoWHRp2bACcTbCJfQO/7Desh+T4I28403fJGuf0YNnsWRlcnD
         okBQ==
X-Gm-Message-State: APuU4Z+aIOXrYSdhtxecsyu98X856rFoNafckEQsM/KNDZ32FFlhEL1r
	eXxcBg5VfrtjD0Me+q0wIDWYqS0E9hX1SlZc7cnXmmb0Qie9PG6YXrYKpsFKmzYG
X-Gm-Gg: AZFdTZcTUujn1AYTffoNgxphrr5oyDIqL2E6azAdkH37VFYliWHwYkaS0hBWytcFVQK
	fFizk+aBYNMMnT6a+tPRXQClwzdwzRyEzO7qY0xIr3MjfpD2jHoNhJBvk415axP/zj/TvGjWJHE
	86Jl+un8nXu+ETinNSz6qjfQa7xdmvM0ZXCisIe4yZtmegdrjc9GDcss0L/zCTDddNTLPFkhxmy
	QYSXyBelXpRcbPVGpdSoEBbUuBPRZts9HHeMnB0EOSHuH21TcYvy2EgP3FCNoBqG9QdIlMafRyx
	/d8f1zKbWjHH89r0nIKR0JlZtjnca4aHGrLWBSG9ApHJ+Xlw4vivRfZJEU6AilTrbNSMenwt9kO
	/GbxZk6f3tL0wLZUtsYUTU/XoUdVq2g6MXmR6MBGBOtxwlfHcXVTAiaRj3ljgNXo8QoZO1EqAZo
	JunJLqc4+vJSPZFSLovqH2RuimtdtOf3fjJQ4TmqZAePrCz115uYuJu4YYAm8baE+YdziA1rQM9
	8iS/jYbwWxcL87vupqH3f8nfR+9aN3i43WAjH8F3Buz44roVBcvRD6+dmNtiBP+W9vgnrs+Y5UK
	lxk9CRJfylj8rgaD+G2ZCi1dZ+qn0YSpZ/pG10qYdAgXL+5WaLZAt0+LlFIcWOMJpk1KV9rZonL
	gcbX0wZQwkytYs/0gfNPupVxCNQIeh0pWzeBNXxDLlMk=
X-Received: by 2002:a17:90b:184f:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5cb8698fbmr1136310a91.37.1796296607039;
        Thu, 03 Dec 2026 03:16:47 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-perl][blacksail][PATCH 47/95] libmozilla-ca-perl: upgrade 20261020 -> 20261105
Date: Fri,  4 Dec 2026 00:13:18 +1300
Message-ID: <20261203111406.4182597-47-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133937
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6e512d5dccafeda0c9d3fe91dd5704e4b7a9a2b1)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...zilla-ca-perl_20261020.bb => libmozilla-ca-perl_20261105.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20261020.bb => libmozilla-ca-perl_20261105.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
index 7a37f9567d..186ae18a9c 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "1aeed97a463389e582e085e82de03ae0bffae74d46cf8ee4c511341e5508c21d"
+SRC_URI[sha256sum] = "b29dfd05d0f0038091fab9d7a184e8e476bc24fb5de5963cd23d21d262e0be10"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
