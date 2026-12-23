Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3891.1797998872142551264
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GcaSdhT1;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59f770a06so9013775ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998871; x=1798603671; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YG8/kym/O4BaeWmv21bcpIlSCzs+isaXiPXouLawPA=;
        b=GcaSdhT1KJtTHPOL7iW7jA7g3p9X/RZ/dhNHTaunxpLSqkJ3qO9VV4BE0aWr8osUOE
         KedbtKalYh8ncfuIqx4AjGsEAf8noqOhPa4dhjrXZFET9JgeyjukDM1a/swA/zHn7Lc/
         qS7WhujJfCiBJuHfyXKZe+Ay5oo81pTyoVwWTUl4WHiJzjQv1sVblGSh8HICqcw5cHH3
         1UvMO7CjuJFcPXZsRxc+4S52sqYzx8+9VQY6RGt7L4EiR48SchTe7GsLMer2qIfc50Et
         ar4ipLeRfEwuw76rm3lZRBdQMDdVPha70R1ZSlQsmIdSIoZTMIXnl+v3wGytTAQFWMTs
         TPdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998871; x=1798603671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YG8/kym/O4BaeWmv21bcpIlSCzs+isaXiPXouLawPA=;
        b=0sA/+SDA1bS9Qopt0AvtY7Q/QlHr/vaozSVWb+FMuMQ9oBzUCpAWe9+GC1VPB6BZNh
         drdpbW7hPd2lhTca5MP65eqirVmEpQ7+CoiZLsDaeclliiSCs3hMxTuR3iqubWz3erkp
         1uBmfojfOeIE8UM8n5aPrS7epGsVAYhy6Ft1j8nm8cnVO5Wkb0bFPdwqKocKiKbP2WGI
         oMAxlowrEFxK64cVszjzb8qVDiCOLQv3x9fCJnXFf6ya7U0W0qLUPymw6Eq8kkV7y0Yf
         zmdKPa1PQ4fOHqTnI4bGJpsDsVvLSVd2Hnq2Q8y75c2/ciYZ85/EsTR4P+HE5l0Gg/oQ
         8j9A==
X-Gm-Message-State: AB4q+uHZbj6mltUcFM/bfe6VMlWjDvmASF7H5BcaKtQzBYQgOlGwVReo
	cm0QhpnJsniWMdHLgdDQgrQ16PoFrNQGx66FJzlLD6y2/MInrMm4u72ooLnWgg==
X-Gm-Gg: AZFdTZcMOtiMGzut0hGUPSZic1JYZ7l+zZL6dug9mz+ZXoX8CYF+6tWd72HRe0sTd3z
	MWpdpTZxK+pS5VlPNvxLaV3bUEZ2h7EFn3DrPBltNQBnCgipA5xAX++47pLPKhNvDbDUj3FEqWN
	hbTtKW3tCJ/ypsUSUjrCB6+B4+ZKRV4Xx/IWXPPaNcOK9t8AOcPpLh8FXasvcwsk9nAIX7S4ZnE
	kL+QVNZ9dRZ4RD3rZ3hDgloIXLXvLsuP8MtA4U5xpH9MSPtf1wvx7K6Er+7/fNw1LWUNuMgfrn0
	8y9FWgMKFKRLjnexrIohCn0NQbUtjo/yjGK93RE6TKcQUgdTZr5kSlhEw1A5L576fe8aby/nldo
	/F/V5fYAMlZQzhvXp18Oobh3mMTUWsuDxDERYUR1Iw6cXdcECrfc1QxFM6D6a5Vnw8SPwPYlP8F
	dQry+qfdfoVepMb9JRHQIRvQqd7TgORuCi+kmTsxNsZI52QBgoUda9Leqpl1rle1E8TCLbiKy9I
	WnGkpwXqQY39YOpU6xP9TfAPW/iNafaooOfo0+w+9FQjKXn/tb6cQubW/QQvZOJSBCjZXCwNFaS
	a0yvV+19mHE7GVsUSdzhHV7cMPFifi2CvxhTOXb/LjTRnxiw4Z47M4zkRKLQl/Xk3N79xpm8uPS
	KrUFhDoY87DILCchxPJjn1aYR26XUVUKej/AEhQgGi3O+fA==
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr34163295ad.24.1797998871549;
        Tue, 22 Dec 2026 20:07:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:51 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 4/39] libid3tag: ignore CVE-2026-145361
Date: Wed, 23 Dec 2026 17:06:58 +1300
Message-ID: <20261223040733.814184-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:07:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134897
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-145361

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb b/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
index 23487329fb..79d4cf3fe5 100644
--- a/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
+++ b/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
@@ -24,3 +24,5 @@ SRC_URI[sha256sum] = "63da4f6e7997278f8a3fef4c6a372d342f705051d1eeb6a46a86b03610
 S = "${UNPACKDIR}/libid3tag-${PV}"
 
 inherit autotools pkgconfig
+
+CVE_STATUS[CVE-2026-145361] = "not-applicable-platform: Issue only applied on Windows"
