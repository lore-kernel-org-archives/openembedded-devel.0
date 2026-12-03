Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11629.1796296573345915226
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aeSWDApE;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6136099a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296573; x=1796901373; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVZevSiQdrlOisvzR8QakTlHrlSsJ4+aywQbyydzYCE=;
        b=aeSWDApEww1Guo4hYe0w+0+e9vewHCXfjG3en8SvE8CSXPQqJPWgOTFHNjKwUHjP++
         vAjITLkkdGHP0eWnmfUZ0pZeoPr2+Y5Xj5q6bJb/lizVHYCKwXpvGySn6ADq7+Fc2GbJ
         Hpns10Pv9gOlast60gwMFPfTA23vM1kcDuIsolBZQxmVjIA+RvCsEtzE+ZvRWIfyQ5yS
         yIhAZIbnMr+9hbKNgYGh0ermcmHtLaAvcdAs4Mx+evAgvvKAHgYnJins6RFVPI7c/QBK
         A2Da75W9ENEMAFK6fu+v7QANQK77wsBG6YkefUFVTR6YtPKN+9FGHzPvTfIUcgSq5U29
         ACtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296573; x=1796901373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVZevSiQdrlOisvzR8QakTlHrlSsJ4+aywQbyydzYCE=;
        b=y9GsqVE1QfXgMZEHCjYtWLN9WJLvAm7pLvzrXuYYZieVBbiklR1RkiLh92oseu9mxM
         rIPn6SPJTUBK2qFD4W8+mgrMXdXkuWP8OilhmUPZduLY9FNo1BdU1DpOT3Vqzre5ev+B
         8Nhuhoaw7fE784ivz1MlcQoerHj43iwIumYL3M3IvfkWDr0zlO5X1K/nYLyWlTFew8x/
         Wp35xfW/kBRWoj0RqXXDE1FHtzpm0k0rqgj8PLJaTc89GTFV/T1lB++mlJcaKOc7+5N4
         zwnd88vrDsg4pq9p9IK2BsHwoOlbz4LewmYiuGqFsxxzEmW0kfJR6bmEKM+x+SioRCPo
         C/IQ==
X-Gm-Message-State: APuU4Z/DJhL//h1snzKR0RMKG7tdCasQDIuOG80yMHC40XT70HTfOJzO
	q0YhuEXmPYwnrXrVV685JmRyE+zZnEeJDLjT5KMclZRUxGDtTbtuZKx994e/2hZq
X-Gm-Gg: AZFdTZdDtxze0XihnUYZiGXdt+h3KKUkSEsOk9AdDLS2Mu5vmZ6TsbP/v7YinGWjKxR
	PZDwGRESk45G4p+V5A7RXBXxcUSCveIIGdf0lUjFMF+2B/REAGN/PJtNDKp4zihvZcpzP5fRR3p
	gELG3gc31QjOD0AmaSUD2dcRJIoECrMQg12y/gbsH7Mt3XNq10QonVvWxG0IFuT5TFfwpbzTffW
	8j1Yw9PJyzCE9lZ/PWYsxnftG+PCVV8x8Q/8bRwdVtemX28uohiVRkd8YxqUb4gzT/UAK9X/FUB
	BWee8gCruOykoCO0EO2tSROR3eB2yYhbsHL4Co4SIdGwdFnbMokHfcj/WVJi7N2/KKQ0N7PO7ZC
	G1i+OdbLga7escvBVgFPi1NAfD2VKA/Iz2nQV8tZgmLkuxu9DsCVTS0i3mu6HXkDjJcJ+4aKMLD
	8RIB/8KJEDHmmpzXPSInB++IIrSgnjmTwGyxvXISdkcOO3UVwDgd9e8pmvLv0zDJwJen7hZnEhB
	ocF+a8fbmU6dSGtMcYICkR2g0O4KW/GKx7DliTgFfQLB32YLb5/gyM7bC+5SOtOykZSs2CFnR6G
	6Ug5D1krtiAANYysafrU5AskMcYcr2+/bCm1lBEIBLstXBGaoDhVWtDwMUADVj9eITw6Q//V08b
	9j9sqf4kHYaI34fyCMgDDP+OXiRN7Dae+k7MYp3RDv/U=
X-Received: by 2002:a17:90b:2f8f:b0:3ac:9d14:feb2 with SMTP id 98e67ed59e1d1-3b41c933eefmr43051309a91.35.1796296572707;
        Thu, 03 Dec 2026 03:16:12 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 37/95] plocate: upgrade 1.1.24 -> 1.1.25
Date: Fri,  4 Dec 2026 00:13:08 +1300
Message-ID: <20261203111406.4182597-37-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133927
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The release tarball no longer has a top-level directory, unpack it
into ${BP}.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4a267384e7bf19b356849e75278baf96a562dc34)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../plocate/{plocate_1.1.24.bb => plocate_1.1.25.bb}          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-extended/plocate/{plocate_1.1.24.bb => plocate_1.1.25.bb} (76%)

diff --git a/meta-oe/recipes-extended/plocate/plocate_1.1.24.bb b/meta-oe/recipes-extended/plocate/plocate_1.1.25.bb
similarity index 76%
rename from meta-oe/recipes-extended/plocate/plocate_1.1.24.bb
rename to meta-oe/recipes-extended/plocate/plocate_1.1.25.bb
index b33c339d14..156ffd4570 100644
--- a/meta-oe/recipes-extended/plocate/plocate_1.1.24.bb
+++ b/meta-oe/recipes-extended/plocate/plocate_1.1.25.bb
@@ -9,7 +9,7 @@ inherit meson pkgconfig
 
 DEPENDS = "zstd liburing"
 
-SRC_URI = "https://plocate.sesse.net/download/${BP}.tar.gz \
+SRC_URI = "https://plocate.sesse.net/download/${BP}.tar.gz;subdir=${BP} \
            file://0001-Include-linux-stat.h-only-when-sys-stat.h-is-not-inc.patch"
 
-SRC_URI[sha256sum] = "e55a757af1d7efb15ea674993224da4f0258479f8f720bd3dae0925d27dc04a2"
+SRC_URI[sha256sum] = "68c1d5fbb11864403ae39c1a5937f13afd80b03e68041368831ef58cb613578e"
