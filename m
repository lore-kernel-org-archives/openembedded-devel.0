Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7990.1797589680345546246
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=R/mOOgW/;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 244142017B1;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ukYr+TaSrRxvSQxynqGxqunTQxEb7N7qAtr72WCv9fg=;
	b=R/mOOgW/Hd1fjFJGBrBHKJFOh6KugwlcQrIcY5dIifgua3rl0ZAE6Fowmc+PMtTWXxG/XJ
	KN9jTG1pxMJdvC+SS1Fd3WV9Bo2/6qxqXUK05hVCxaS893Wt3v8Y0S6Kug446JDCEWaw+6
	RsvHgrkKqkiN62My7oFLbMo59lrPs0xd5TuwBkjCitzMNfdk5ZuK7P46H4Isw0SKpZhmiY
	nj/BhY3EUJCE++/pcCU/XQY6L/jOY9seqJroC0ETPdcZntVF1Dbnj//oEau6lZ1w4JgFT4
	hlyXkEawVctNqi2NiDjPs/z1Ty6BpZEJhTkX3xznLxe63qLSFmPQot39+zErUw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=KLogWMwBGUHlhx4sK11VR0Y/pfcBv/H/easgvzyViCCVEbqB3HQ0uNdI8Uh2wYgNp7/uut
	5c8amV68AlpR2/omrrdWEOK/AyZuRlkZIotnGLHL+JTOnCClWcXvgwVcneRa2f45aVlfzW
	D9r+tUzYEGtIlAf4SlbkR1t30xbe9CXFX7+TzXtKk4DnBWGpet11ScrBiQEiq+B/e5iWbY
	mwgnz4fD2Ud0WAThe5zyFJ3eUdSeBQRLdYgHeS4SuFjfmJ+eBL9Lx8SzATfoNYws2I/40G
	PpOCURcZSWDtMZIQnp+BWWlSQdN1MyPqxAOqPA6scElcu0Iyiw/UZdlOhzWYIw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ukYr+TaSrRxvSQxynqGxqunTQxEb7N7qAtr72WCv9fg=;
	b=J2Hu2Qs+KitUsfCXdkY+OHYXmL8ZpzoQLOvFeBMVPnAd1ySrHfq1VIXtg9Lz0bkZP5TU3U
	lnKZ/lOYakYTyFiia5ex7L0vWVDx72RnAD1WwaV5YSIGopvzJpo/TjXcuC7MHe5CZnb/dZ
	nnRjw2IAVAjUATLz7P1vJ95HvwHiZ33Du6A8IfQdSlvSRueQHSNrhX804SQ1+QQYPSHgZF
	23KeHTa6fRt3mhRshr+cLqnfGucM2rTBmR0i8Hxx7TdosU63ZTaojWiOo2y/MgG4KxHjSk
	p6ba8jJmCEJclMw0OUddxdLs89pAhjM0nBOhbOv+VgXhxQ+TaDoO7B4EU2JIOw==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 19AC76406FE;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Subject: [PATCH v2 0/5] rsinit updates
Date: Fri, 18 Dec 2026 11:27:54 +0100
Message-Id: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKoKJWsC/23MQQ6DIBCF4auYWZcGaKK0q97DuBAZdBYFM1BiY
 7x7qesu/5e8b4eETJjg0ezAWChRDDX0pYFpGcOMglxt0FK3SqtWvDwKThQoC6v85LubsWgc1MP
 K6Gk7sX6ovVDKkT+nXdRv/csUJaSQxt2tNs50Iz5XDPM7cwy0XR3CcBzHFw82n5GpAAAA
X-Change-ID: 20261216-mfe-rsinit-b1fcf738be8d
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134633

Hi,

by this series the rsinit package gets improved in several ways:

* better PACKAGECONFIG default
* different rsini-<flavor> packages for different binary sizes
* add ptest support which would be a requirement for OE-Core

---
Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de
- patch1-2: no changes
- split single rsinit into rsinit, rsinit-small and rsinit-tiny to make
  it easier to follow the recipe logic
- drop cargo-build-std.bbclass in favor of rsinit-sizeopt.inc

---
Marco Felsch (5):
      rsinit: add dmverity to the default PACKAGECONFIG
      rsinit: add ptest support
      rsinit: split recipe into recipe and include
      rsinit: add rsinit-small size optimized build version of rsinit
      rsinit: rsinit-tiny: add a tiny build configuration of rsinit

 .../recipes-core/rsinit/rsinit-sizeopt.inc         |  60 ++++++++++++
 meta-initramfs/recipes-core/rsinit/rsinit-small.bb |  11 +++
 meta-initramfs/recipes-core/rsinit/rsinit-tiny.bb  | 101 +++++++++++++++++++++
 meta-initramfs/recipes-core/rsinit/rsinit.bb       |   6 ++
 .../rsinit/{rsinit_0.1.0.bb => rsinit.inc}         |  11 ++-
 5 files changed, 187 insertions(+), 2 deletions(-)
---
base-commit: b64656860b2d0e822e751518d29f661aca911c0a
change-id: 20261216-mfe-rsinit-b1fcf738be8d

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>

