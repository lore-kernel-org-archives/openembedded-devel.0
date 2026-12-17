Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17952.1797503770542810285
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R+VudXiX;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so1192886eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503770; x=1798108570; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhE7iOC1dpVmFpUju+pzfuA0bSLUuAybikwg3zOMb1Q=;
        b=R+VudXiXPBKNDQeY3wApDkBSsRKZoao4S7i4jydNGH7zjDM24g9CsUp63CuI4lFlX4
         MOQWEVr3stgbHxqLlcBeVYN/FSy3BX4qsraTeCItzehe7PaSE+m1KXSvIZtK1U0XLgAR
         +ju8HjQ8Far0LSMq0ZtJS2tJXDR0I6gv4wlO5MryvCYQJvYc3krY0pe2Ip4JXOQZhYkz
         FkU2vQdcaVUdlxyvHcyZWUU6Va8nYdilCGA5vpZRqcAc88AvSMmdQd9qq1MKCJy90kef
         szhT0mMQ8+yoUngvmxYvDZ+JuRJTYHR6e6u2npYEfCb3qeSo1GUEHY+TMEuZFsFQjU4s
         mxCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503770; x=1798108570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhE7iOC1dpVmFpUju+pzfuA0bSLUuAybikwg3zOMb1Q=;
        b=nTvlQdR10K821Bn/JSdlVSU6iblJ1kaI6cGQvu1fgbNTzl6BYV+jEr4J7aNwafP4KS
         FPOeKjMTo8668cvgV0BtZ/YF9y0w6R6LRW3sb8L/lsBYE3GscpI2bmN5oAXFbwLYhGFU
         ngvTIItkohcKQU69HMwWnRKrx+mbx5ApsmDoVB0qEhqNKoZy6DBE62lm1voqzC1jK6kA
         XhnGap6/UkiACmcaZ/kY2WgcmiEhjhLKAFPMc9f4NhxVeZCHQEUJKOe9RSFCa0ZC7Bm+
         Zs1MnCU21+aipAy13LU4sRIVFyysEDqPoHmPCBTZqNmBvX9RNvEZ1ueC/9wL0gPRtPnN
         Qz6g==
X-Gm-Message-State: AB4q+uGL8hFEDxZHhEaJMq/AnJbdH7q3T5fZK4Hk487EKicjg+LEyc/m
	IuUfEWOG9c/AJQczAS3uQtmpZbcccjucoVlfxGu86gpGFYYtJHPwVUHEaO5nZbyisOg=
X-Gm-Gg: AZFdTZdwTVw6cLNzczXFiwYBoWERViReFG0TDhMt+fU92/SKsUKs+sOknyOlnMDU2VQ
	JbofABYevEvkGyq0t2lsK2IrO85zyGl7WwN/BKH/bkju2b9Vg/uJL7TJtdtzDbMaF7Ee+PXd7A1
	hRwNs5e4mq0k4jbd0c4ynoq/7/4wY81uWug7e8QYc/QVcSsTpJzNz86bWbLLpIaHEh9fRdwVVrw
	Y3TkGLN4QziR+83IEkVLjvCha50RnyAraM99wQfHp1cDGhLHyadah7yImlCeyXt8J1I4OU5l8kD
	JHcvevh+f5/vPu9iHzFQMjQyZ1wBN/OgW+kKYvT0tfqoZaHXRLGDZIQQQnwA28rGs+mFRRSYq2a
	fbufW6X6Yyap/pkp7Wz4pDkAxXiXa5+jWwsUVUpaXKCxD4WqkAAlKpXOcCMnAmAisLx/+bV3ISN
	LEvSQnyJyreQWQGDCwKQvVMsZGIowgXNrrqF3RLGINBx1zLanHWt8r4qWRoS+yLdKlhmDoIeikA
	77iMuKwR6Z5juwumt/ja6tq8JZ3Jq7icUTQZFy7pgVhKYl6JCRsgPR6jCr4mjbh04BpmWvS9V8g
	58khpYaIKGqrw6ZVUw4TrkVEDkJ2hXE5HfBBll4eowwIgbYXiitzmNCR6bUaGXoRwNZQmD9gozA
	ruUTYvWugUhQrtk1NvZxboTRD79PMqVl5tRh4616CKgujQZM62FlDrayxDuM5ZO8nM43c9YCHMJ
	YStghMF0znTPBZ4OI8Wq16Ygyeaalv5oL5LYG1iWm00+2PfVx41GhVH1YDpVDIgf4iCTZSKvl24
	eJBpTyKtDQrGxKC/q7Fo+o6p13oV/5cdoskuTIbJdRWh90ddxJ2k6l8epXv686e+7/8b6PNnLl2
	0Fd5Jv8PdJ6SbHOeT5ubIriCTQ==
X-Received: by 2002:a05:7300:691c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38a7261a6a8mr1601812eec.23.1797503769875;
        Thu, 17 Dec 2026 02:36:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm18216860eec.17.2026.12.17.02.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-perl][PATCH] liberror-perl: Upgrade 0.17031 -> 0.17032
Date: Thu, 17 Dec 2026 02:36:08 -0800
Message-ID: <20261217103608.603515-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134565
Content-Type: text/plain; charset="utf-8"

Error::Simple->new no longer strips the trailing "at FILE line N" with
a regex that is quadratic in the message length (CVE-2026-119252).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{liberror-perl_0.17031.bb => liberror-perl_0.17032.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/liberror/{liberror-perl_0.17031.bb => liberror-perl_0.17032.bb} (93%)

diff --git a/meta-perl/recipes-perl/liberror/liberror-perl_0.17031.bb b/meta-perl/recipes-perl/liberror/liberror-perl_0.17032.bb
similarity index 93%
rename from meta-perl/recipes-perl/liberror/liberror-perl_0.17031.bb
rename to meta-perl/recipes-perl/liberror/liberror-perl_0.17032.bb
index fe9647c4b8..bbc5e81621 100644
--- a/meta-perl/recipes-perl/liberror/liberror-perl_0.17031.bb
+++ b/meta-perl/recipes-perl/liberror/liberror-perl_0.17032.bb
@@ -33,7 +33,7 @@ RDEPENDS:${PN}-ptest += " \
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/S/SH/SHLOMIF/Error-${PV}.tar.gz"
 
-SRC_URI[sha256sum] = "0a85374cf9cbde5a5075f16e62246e5d36abde63ec08c5c5694f128f4546852f"
+SRC_URI[sha256sum] = "66674dccea5d1eb58366112ccef2bcc2437b0210615968215c6f4de64c6b5871"
 
 S = "${UNPACKDIR}/Error-${PV}"
 
