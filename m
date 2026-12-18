Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7854.1797589680221724470
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=Sj5wzCBl;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2FF84205AD5;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3laYbRw20/t1N8JfxeaCj4hZdXdimdUnVX71guASTKo=;
	b=Sj5wzCBlvN5HUrAvSra22ANqZSIN8A+LCq7tF1F0ASXceTchssA35pTVz0PHIddrs+VDaR
	VgfKRplqJ38IXgfVYXCMbxMLvpHi/DhWgxDJXgO+VlfE8wGOUZttrjhjDHqJbn5wLytTYw
	JAn/VD8fudBrhDZfcypFKs6BPtF2drvc4Bv6f7FMspDHxTaEEgiamfHlG/mAQt5UykZDKv
	sPNEn/z74jMCBf+qDo4AoY6ngIPZP1KpZQH9xzWmq9HZTUyN0j7vhQPd2MSoHU7YcLH9lT
	N5IGykmDECEEXqa1Q8fUiwX1FT6+nVgpSm9HOyFrBHYtlRM1b2KAc6CJUJnePQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=IwV4xuVzBGkRvIn+ncblypUyHnYZ+ZNqjysELRtT1UyUObSrtK0Nd+Rp7LqPNfE+Z3FYZp
	QPw+fH1zBsdzptQoX7s+hDNe+ujedt/hlX0mL0anRBDONNLzHmPW6y5wO2cEMANKnOblyR
	3FO7XFW1UTGRgDgcmD8vPoQTjCrfHEomahBgD6ji68DMsSR1n5aLEriN63lCLihtSkWo8s
	JGwOps7qBLmdcMI11aFaEryGHnDrsYFrU5yLUXwlYwSKF8jb8gdvzxRDqJJj8QBYAcU2vl
	xxG0W6DKqBe+V3wjQJEkCzW4zwYkgvhA0Twxt4MbreuuSUh2ltXC5ncNLYTP3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3laYbRw20/t1N8JfxeaCj4hZdXdimdUnVX71guASTKo=;
	b=EIh8SLS8bmttl2ksY0hycAZ7ObJsdZfXs3L/mAghUJLBZaRiuBsn03KP3CdiE6DaGA7NIO
	FiFKqqUOtWTKynjxF1mlsYawuNmUa9tEPeIg0oKFcKVe7JL3u61Z4SRPgunRO94BKFvVTc
	NlG/OCoSc+dAY8dJgDxmH0+WdhiCoq3EmvF1IjKs/nby2vZtRhXyclIgKOB0mOnbQmK+Kq
	iah+Cji4YsWvRCCvz5ZqnLBiazRsjjlSnfR/tWj2k1dml/sJn4t7mIHwh3qlOa/OAEpabc
	uY27pRqmTW2COm+d4Zdn0K7fp3DuHDwkeWwbfXo7TOt047JVLPBZZOu48Mp/Ag==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 1A6CA643A8E;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Fri, 18 Dec 2026 11:27:56 +0100
Subject: [PATCH v2 2/5] rsinit: add ptest support
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mfe-rsinit-v2-2-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134634

Add support to build and run the rsinit testsuite in QEMU.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
index e314e3101885a3a4974f891face3d6a365bca345..5c25d4477b1e2215621fa22210b32cada56ee2f1 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
@@ -11,7 +11,7 @@ SRCREV = "91732bdc0364e0bd0bc3a77dbedfa3a1dd330a1a"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
-inherit cargo cargo-update-recipe-crates
+inherit cargo cargo-update-recipe-crates ptest-cargo
 
 require ${BPN}-crates.inc
 

-- 
2.47.3

