Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13653.1797436636817589591
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:57:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=WpIPD02j;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 38BD3202AF0;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3laYbRw20/t1N8JfxeaCj4hZdXdimdUnVX71guASTKo=;
	b=WpIPD02j+rvCPS0NGV1jpMfzL9rk6l08euRDeK+OclbZBnquq4BDHWtJV7kHPZPPiiTTBt
	mYkukWUDS5z0Mf5CEP9DPQ45T1l/GbyMtyGgUfsa0LpQwbgPVsPxD9PuzFft0eSc1P+omB
	7RhQSLAnLucXMwYGtsIiaO5tgw9pfOKFyCAr7mO54Q6uOlaSNb2pwUATvbeSx+8kW1Rf7S
	VxITUWxREYKY5CGjo0+wlRLApSgcM4n7ebEIcuEb8O4py0jY/vpNmRhQlB5bUgJ5zNERZe
	0Hb6BYK8fK5rdPkqBKuJ9oEQ60yp+cPrOEOekRsvGfwHHaqR03p39ZSiA7l5pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3laYbRw20/t1N8JfxeaCj4hZdXdimdUnVX71guASTKo=;
	b=YrcsTPj1IQ9SLx7Y+jga3SdHvym4VuWJ0CX07trN/GCMAKzPC/nlfQh43UFrsYm5nG86u+
	r932m2t/JA/RHvNI8h+QTRyM9/OGiWfTan3BGl+yb90HrfkSJ9H9++y6fyLkldUOolwUQL
	u9rGIj4VvG6H4oVqaP4+12vfKEu5N8P1QaRNeENlxU1RMwOsxhWRc6PQX18Wa9djcxfvc9
	J/GhQfnBjs28z8T/qXnJx7BsqyvqGe+VEoHG33jCqaItL39v1l2RlEvIRGAXv96kupGah9
	hOrvrJ+6RHXozN5voUre46mJye71P4v6J845HI2UjJw44ivhWIXqZXCOvrzO6g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797436630; a=rsa-sha256;
	cv=none;
	b=BiKXt5kz/TWUPojtu9ZpL2b+gBbuRwLhSWvaQ+C8nuRersY9QWlekoHT7dD5jy4Rk74ZIk
	KAubmnHgUg/lBxNTQnv1UY8KBoA1vxZuqt1g5XP/ghyVM4XNr5YVhLAEqrLrSiItGJSkgS
	uVuk+kiP+F2cAznQNXv3Wgbn4LU4b9xJc7cWk7f2ZiW5WGlkGfMX61xMgx/2Vd/xr29I4T
	nvPr1SV35aOw9h62KkblpcKOj4QKM0JHObl6U+Oiawu1m7ILcd4s1LYV55omqYSGQfFPDb
	Qo+KCyo6qVCI9IQ/IosK6/7LWvGgBFULZEqU354/mxhdL4984N4on9PSuYEF8A==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 268DF64498C;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 16 Dec 2026 16:57:02 +0100
Subject: [PATCH 2/4] rsinit: add ptest support
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mfe-rsinit-v1-2-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
In-Reply-To: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 15:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134517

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

