Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34419.1798721607586967162
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=acIroiBw;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso15342143eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721607; x=1799326407; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UCQ5f5F4NbixmeHR9cPmYMHjBOZTzc7K2bmoV4Xz5oM=;
        b=acIroiBwYEcPHkWaZ46S95gLBLnkh7a4bUiT0SnHdkty3XXW3yEeFLAkjyemFPJXqb
         Fj13DWmVHq5YeNGa0HLKApvbGfkDjnZSwnDjC+Ivv7XUTA9td7Nr6JW+DyOKvTou1wKW
         20HIYuXhkBH+010qJFV/YBpJJNgjmOcKAZ5fEod03NpjdC8jugjfodwZwLZxzdFkVJL0
         Yp81eQkAnyYMFfakrc0cX6PgiZpMFkoGGP1TAr5ucYg6gtrz+9Pp8OFbVdgtI4fFHsSy
         DQSQwWFNQSb01t6qBT7ikcG3lpwCQMPdn1EANCfXIy1rGcHiAK8ySc/Aympo5gseI5vL
         IXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721607; x=1799326407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UCQ5f5F4NbixmeHR9cPmYMHjBOZTzc7K2bmoV4Xz5oM=;
        b=vMy+bg7oNvRd6Mn0DtFKEEBguL98J1ys5HSY2RngFOkMhUcqTNmlS4pIqJvqjyvTQv
         w/Zj8hoidwPuxbNF0/IfRdYwPHkeqWklPovwpahrrqpy9746DoOYQaz0gSKm5OHW9jSB
         kV1Qkwd8hO3fYa87ixq/6hVOQ/WG8QFfbx9F3K2GxegNbazXeqtGpCwl2Dp0MAbx6fjd
         BX23Br1CC3qY3RftVBatcc7CHVSAgi4ahLaSqziOpEs4v/FY7lNER5kf/5RYU0ot62ro
         0DmJLgAyGH95XjmwnJEA0t/gWaa9/2oBeTtFyfI8VJ+HWH0EIQTlfU/Qj37lEiXmsVBi
         bycQ==
X-Gm-Message-State: AB4q+uGhTVFZeGHM+2It5ukoPrT0WRJEUzNMo9r1GKaq+iWSYjrk3pIO
	Rsew4Rz1wCO1ogJKMJ2326B6tguzogjXg7FQwE9qXHmS/fav5nV2rA7fgkScmDg9/6s=
X-Gm-Gg: AZFdTZdlqr9B2Or8TiAIgvz3RAWmOayRnPN13nBmRR1EBT4J9un7ZYkxuf91ir44FsV
	0yNe3je3dMQG7Z7Ac2vUQwR7I7HZXUvefPrvLhA2/EX4IC8LhlWXXcUPRTWUyTpUBpQhgTQnwGe
	5dGX0yyLJUU0P4lhcty7JbhQUSHqMp4MLN1DkqZIBvLBs6geusBvaOTvaQPWVFL9qmN6OpLfSbM
	ydOWX580XMEzwXehwdAR/pU97fse9NsHQEGsXapXGzGGnxuFyzReRnm5vNvVw84B7irFcfgBoDt
	B2gN/Y6QQiWRUGQNHhzx8yiJv8bG6COmrHf1PJcNde/2df3yapbFcwZI/YFt2NUBqrjIiznB8Ob
	4UfbI3RNuD36+YGLPAoSAO2R/7duS7vtLuVO3hEgIWp9R10Dp3st6Mpl2xPZGr8RQ8UprH4VHba
	uyTFdQ1LMwN8Oc1y4+l3MS6ZRDpDQlD1uu9QK9Zz224mHv7jq7GIgXB1qlQgeY4FfnXZYmunBa6
	hnxKUZRlN4KYLAtJL01OS0q/j2ux2H4yp5D2yfFDUNEUrOUPiqIQIdDiAynyNUB/fWNqhcnAv7m
	ZZeV7bnXJFshBEI7R/LTobCAwa/6Mx4hAeM/yQwGoo5sq4ViPNCBBkzxrCxYPd+kCgJUYr56Z/T
	rLOfQU+qXHX6N+wb0ElXnbQ8hlst+BlgHTmidQHZ685uqkv6/iyT4ldGlucvaxkRQF0Up2mV16/
	qkIUrfbE3eES/lD6MWiGjDcmhEzXuUe/hdcMPahtUO+pLi0XeqofdW/zLMZEWr/IzEE5/F49/Jz
	v3cDYqDgsIMncB9HLac8ZaT+4YlEcjlYNNrlsYcUpH58JYALFLv6dqf318h4OHJxTuoaNjKST/A
	+FOxvO4oLI+pHVFrh3iVKCg6gA==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr40590178eec.16.1798721606861;
        Thu, 31 Dec 2026 04:53:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 01/11] 7zip: Upgrade 26.06 -> 26.07
Date: Thu, 31 Dec 2026 04:53:14 -0800
Message-ID: <20261231125324.167838-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135210
Content-Type: text/plain; charset="utf-8"

Fixes some bugs and vulnerabilities, which upstream does not list one by
one. The C decoder for 7z archives mishandled specially crafted archives,
and the single-call xz decoder failed on streams with more than one
block. Support for ISO, CRAMFS and CPIO archives is improved.

Replace UPSTREAM_CHECK_URI, which the git fetcher does not use, with a
tag regex.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/7zip/{7zip_26.06.bb => 7zip_26.07.bb}    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-extended/7zip/{7zip_26.06.bb => 7zip_26.07.bb} (95%)

diff --git a/meta-oe/recipes-extended/7zip/7zip_26.06.bb b/meta-oe/recipes-extended/7zip/7zip_26.07.bb
similarity index 95%
rename from meta-oe/recipes-extended/7zip/7zip_26.06.bb
rename to meta-oe/recipes-extended/7zip/7zip_26.07.bb
index 375f55f0ef..266e375ad4 100644
--- a/meta-oe/recipes-extended/7zip/7zip_26.06.bb
+++ b/meta-oe/recipes-extended/7zip/7zip_26.07.bb
@@ -12,9 +12,9 @@ SRC_URI = "git://github.com/ip7z/7zip.git;protocol=https;branch=main;tag=${PV} \
            file://0001-Remove-treating-warning-as-errors.patch \
            file://7z_wrapper.sh \
            "
-SRCREV = "d3296e39e1f1f92c7b41c0c3848e65640428d42d"
+SRCREV = "c1cca6e5e2f62b5db537c5ab7c2d918e6718cc9b"
 
-UPSTREAM_CHECK_URI = "https://github.com/ip7z/7zip/releases/latest"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 EXTRA_OEMAKE += " \
     CXXFLAGS_EXTRA='${CXXFLAGS}' \
