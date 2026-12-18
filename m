Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7852.1797589680221428003
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=VG+gWtkd;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 49167205BD0;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zc2ZhiWqycX2CIMWXrQPTg/JPzkPQD3+9Q9I1oSW53g=;
	b=VG+gWtkdkLJIcilekH4ZlrOyyeFM+KfeEijg9dXYmPR8wpmhG3gQrCpxzmgJbcRzP1gIJl
	6sH5eT90Vs7x2tCysFpdKWn9pRqAt+IaEngPL/UO1EAvJd3zC0wL2GrSKR3f1U29KIDMDS
	w3LgBaNXd9FRWVvBvJ9PcY/enUpxVcV456sjM1xy/HNDuWpTIAniuq+A/lEtmK26ZiNEUY
	En9P3lpQ7PnpKZLoqPf/of891FX+Ef4opkigeGL9OWdxxPb1fLKEbxBqbCTwYL/DpU2Q3c
	3XE6pJDzXGRQIow80/TH6xz+t4epuCksQl1JkSi5f/7/tBTLK2vZrh/LEljGjg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=Ii9BTZAXYvZRpB2AVnuMup/Pu1cHl29j/M0jFfKxGwohRcrrybjxeoPNvrN4RfhrDpN5gm
	6NWuvcZHZYL9jujcH4BHEK7o2p7XlYvqu+GmMxFv+5cYAxUgq6wArEtiLBkA3d7MgFLK+h
	M7tp3IFwoTs/sWFBfUerWmtFiVcI/cyrrDTnx8bfYwCne5knp1H7j70451LeOX/OsMT9k4
	OSfofbpfHEmAEbZVvUViryPy5VUW8lq7yGNi0PnmUrVAG5bXh83Q8ZSnOHeKno8OR4i4/S
	YyznV49pGXDLaQdID0BYnjs2L4y57Wa+z5S/CtpDcAzRV4g4DtRGKCJT9LAHzg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zc2ZhiWqycX2CIMWXrQPTg/JPzkPQD3+9Q9I1oSW53g=;
	b=A6BtpPswZARyvZDCvA4XEQTmFPmuFnLdyFhOBTyCMv2X8+FpDvrYUyAkq8JpHapbQcLufs
	xgR/yBjBOEhvxog/YzXKlWOIFeyhbc9tKCA5O641N4Ou47RIUdWEUDnSmjtFZbjmiHa7ZC
	hzmoD2yWE7Cw8qcOHGSzKORppDj90QJ97Y7x3NnuP3EDDh5z4+KNawNHMdtV8S4r0A9wMF
	6MqoctDKzv+oKD/YWWkL8g8CY3GzOpgSCJlOqmvxCxE9EVVZbfZkzs3jkKyGW/+/2fbHCs
	x0RiPzi1hBLhFBf/fvrsbW8q82FM828jY7tRbqh8zdfZMm1CpVrYvLTVpq8xzA==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 1A2AD64399C;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Fri, 18 Dec 2026 11:27:55 +0100
Subject: [PATCH v2 1/5] rsinit: add dmverity to the default PACKAGECONFIG
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mfe-rsinit-v2-1-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134636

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

