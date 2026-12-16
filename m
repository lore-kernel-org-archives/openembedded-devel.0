Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13654.1797436636817747575
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:57:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=b4eha9jq;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3D4F1205A28;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zc2ZhiWqycX2CIMWXrQPTg/JPzkPQD3+9Q9I1oSW53g=;
	b=b4eha9jqs8SOBH4BEQBNBTsFuQwEfJUUhk3ntiJVCyKjMr5GE3Td2HX65nYYKNze3Xvl5l
	D7oIT04NYGTMEApMqmNeEOZblmY2c4fq4wy+Gt1B1LhaMr8HOhaTzhB7DuOLiMigyi7pVF
	z46c9qqdCy43GP2LjYbq0Sp/way/dZxjfK1PMqGTbBea6XD7jWTIRA7HJZI+j3En7ruFUY
	OPAuFTfjoH3nUo+AqdMYJpm7WsH8I66J4tErjpjQTDARu2ymuYnuKTugdXHEIdhznawg/q
	HlPLTXKX2gEK8CrnWRc9FFbA9rEXy9XT+NE7aum3AByvIHX/8uIM57is0QHxTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zc2ZhiWqycX2CIMWXrQPTg/JPzkPQD3+9Q9I1oSW53g=;
	b=K9KV4jcbf0npyT2ftQA2spWwxEeii4HXb42/07xtQjN9fpuf/Z/Rs0M2TwGZM9N0ceCC2n
	FQkhq19rUvPCLcLrv6D0xv0f1UZeBV9RrQ7cXIxd124sYjuaqKjLOJp0okPp7qQBWedi2u
	RoYt8oPOxeRn7wUZ5Qo2wmTy2XqI3iJeZgkX/3XWX5e0Aq7BzcdBdEjuGN4o8qVqr9uSMq
	h9xYzFmMEZXR9CiSPfOYehEFAY7jnLgljG1CY3Rr1/BAiBwfOJGL6GAgX1Q2npeuyQTrs6
	RxKa77LAP8ZC3LOV8vFgT4enKmAtT2GZm62HEc2Fv7Ggex6tZKO9EemS8mEOdg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797436630; a=rsa-sha256;
	cv=none;
	b=P+pOqTtafNDga2LRYaQGu6E5M87+UuW47ZO2b4ACjE5Dw+PSTWl5TNUQpZ9PA7KBU663yh
	nNr/nhP5v1ZYB2E7gq3nPSPXqPkuIDrGrrNbpXTk8cmMWxY8cDglv03z3IFP4t9od22naO
	stZO1jGZXDss0BO1VHuINEcBxiMWwgGgy3vBKZXuQk53n1GARAVhEl6x+A6tf1jFQ9aRgs
	SmqWyJZgS7aP6TXDI+3jEu72DmshhcDp/NWOeNAu22Q0t64Ip7eVxppD4nElheIw0kr40x
	LdIO+gzj6IIIBhNMbF0UIi9KMoCM9JcReUjVmUGHtCp0bG1LXifDNtDZgtKqzw==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 264F06443E3;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 16 Dec 2026 16:57:01 +0100
Subject: [PATCH 1/4] rsinit: add dmverity to the default PACKAGECONFIG
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mfe-rsinit-v1-1-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
In-Reply-To: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 15:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134516

The main purpose of this init is to mount a dmverity rootfs, so select
the main feature per default.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
index e4e1d81f14a6a9a9bc225356e4b704d8f27d134c..e314e3101885a3a4974f891face3d6a365bca345 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
@@ -20,6 +20,7 @@ INSANE_SKIP:${PN} += "already-stripped"
 PACKAGECONFIG ??= " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'systemd', '', d)} \
     reboot \
+    dmverity \
 "
 
 PACKAGECONFIG[defaults] = ",--no-default-features"

-- 
2.47.3

