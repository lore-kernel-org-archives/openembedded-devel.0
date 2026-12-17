Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17940.1797503736453179574
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ly7S1tG+;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso833664eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503736; x=1798108536; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Mu6mNvir9e0S/SVfPWWRi6tlWG4syWZnLFL+tKPV60=;
        b=Ly7S1tG+dmxer9B9Fpqi42N6CQEc/yKbbhbIUeWsOMwLVlmkLmvbzWl7su2VqcLwBl
         muZj5at+rVeLlj4OPWhPtyxHznqmgruzOgx2C5UJnErSotLJKLAywdxJOS7oxvTzcGdB
         yTJLyaJWDscnpVafcEyY+bTR/T2UGW8R9NlCOnnYBpYfz1srorw+nQkFNiJ9xm8daaRh
         pGUYafH85te7P4FFDz0CBxcuSJitKbswKvVongxnmpln3oxmtBnLgIEkVi013tk5iUqT
         tz8Ys8wIYLsME+VOv9keACKq9TdcHc6uaAAoBdgnuK8dUE5gn9koX3blfDHoGpvA8nRq
         liWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503736; x=1798108536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Mu6mNvir9e0S/SVfPWWRi6tlWG4syWZnLFL+tKPV60=;
        b=hhXcpKxN1RxEFfiOW2CIGE3IbBv32IA7wX3lwXxlY/JqobK345SRPwbjVvRPWDKSkU
         EHn1vTjqItFtPsP6qy1L1KnwYL86bJ6ZZeDK4Z35AI/FlGo/jIOZueMk97EaPKs9MIqm
         lQ7L0Hk4X2icEuPf9DXx8WGVVaoTy2HLkJNtEdwGmUvWAiGU/oijylOrxcA5aVfdFsBs
         +gCeQ9KV2cImpZKA+cztQRv8UEKVpAIBbiyNmlWSWDbEEPQ9h1CnvO8zjF6aDv1+JIN5
         FBGJHsqS8ygm1iVezxKBdpPtm6WXv9O9bhY2V6JTPWIBCKz5nqGZgivnFzbeBQr3rOam
         dafA==
X-Gm-Message-State: AB4q+uGZh96grEQI+tpDMejqs0nEfZ4PFq3/cL/UEXgMQIDmyMlDWWPT
	qRNW97dGTg/5ZS5SRz/QK2yJq32cnWpccfvQUjKUN479jXEjMDvBOFPaF8Ui7ttjfMo=
X-Gm-Gg: AZFdTZeBeon6NHiULiFiazGKxuQN/EepaE9aPIxNR8GOZSuocsv9vTe95kMfAieWy5I
	mOfEp3W9MG+JSf1jFioNWP1Zhr3x0BtmIMovdgvWRoIQUm32toyy1UeJBQfSKr5YwTZUNxYmXnw
	X3/PbSnzzzCg51JEDCInDRagm7mcOTnpMwKlKQSdzqKRfpKdZI9qveJdT7gZShrrTkZFqrMzVZm
	g/I6lz8IS63gbSfAAAtNc6BKHE750EqQRvR3LSNg/CiWntJzVREzXrdvrlwiLYokV8MpkeLyUhW
	UPsujEpB21MTm+emSWr9CxHglnXvjE755qcS+7rcioncbMMJQ83fTXeTtGn7yhY1AhhBOtrqAm2
	uGUP2Zco/O4ZDdyEtRqLRsNPLFbHDK+3DBD+yETXJZ6y2dpB6EOqOmeOqn/2f9moeTGALD2I75V
	IntFMKJDVUoP1uSBfABi5Lv5A+RLSYUcESLMRCpe9Vp9gd+Ja8KcajInwxNJyREWlO0cF4hJzcF
	uhE2FjN0dWE33mb/+GC9vCwkg0CaMlybbo+zskwhvfGS1fzSt2yqiZ7C7mlbk1jnIh+JFwgjeQg
	hu+vholaar9ClniYyoGfI1No+R9m3l7cY7ArI40XUlR8TI/FChMNcJLZ7VLizwW7ch4X6n9ya/c
	11tDJ3b7X6XB96VRaCxHq7y0WIlycGqY8JD7/Vv1tkfHHeaVXSGe1LSwqF1UZK/Vqj8kkTZ2TJB
	y017mlpf5WGIkN6RTNysVr2Sh1Rn8M4kgkt5WwNZ4Gcj9rSsUyzBxnCo5m/JKkerwtCTfhNUTE/
	jdjL1w/XuB8HoWES7WVDJf0E4kOFdCp/ITg5hMPYPcCl3Q9/qFDfRgN1wkDsptpCF9PJyCVVXsY
	JBRdQeFMMmP4q4EXse0nKVVpjg==
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a725d17a1mr1555055eec.14.1797503735704;
        Thu, 17 Dec 2026 02:35:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/5] pgbouncer: Upgrade 1.26.1 -> 1.26.2
Date: Thu, 17 Dec 2026 02:35:27 -0800
Message-ID: <20261217103530.603318-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
References: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134539
Content-Type: text/plain; charset="utf-8"

Security release: fixes CVE-2026-145678 (an auth_query NULL password
was stored as "md5" and accepted as the password),
CVE-2026-145679 (wrong HBA rule checked for replication connections
with ldap rules) and CVE-2026-145680 (SCRAM login with an empty
password accepted), among others.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pgbouncer/{pgbouncer_1.26.1.bb => pgbouncer_1.26.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/pgbouncer/{pgbouncer_1.26.1.bb => pgbouncer_1.26.2.bb} (96%)

diff --git a/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb b/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.2.bb
similarity index 96%
rename from meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb
rename to meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.2.bb
index f4eaca0f44..fefef7190c 100644
--- a/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb
+++ b/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.2.bb
@@ -12,7 +12,7 @@ SRC_URI = "https://www.pgbouncer.org/downloads/files/${PV}/${BP}.tar.gz \
            file://pgbouncer.init \
            file://pgbouncer.service \
            "
-SRC_URI[sha256sum] = "00886a2994b4844cd37110970df777772cfc42a74c400522c82fba509a3f42d9"
+SRC_URI[sha256sum] = "bc3c7241160cda1648d34a89bea317b2a0be5db0a276b4232b4a880d603956d7"
 
 UPSTREAM_CHECK_URI = "https://www.pgbouncer.org/downloads/"
 UPSTREAM_CHECK_REGEX = "pgbouncer-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
