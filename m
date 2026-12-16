Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13569.1797436636699930852
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:57:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=Xj3SDBdd;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2FFAB200591;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4TIoYOtkapTLv+TLFkG5/vhs1ivabnC4cUmOn/Ar8AY=;
	b=Xj3SDBddAOuCZz1g3KHYPpbl9WUZM5a9iquCakIeDFbQ69TjOQ8pZSKI63qcTZa6199FDz
	4TbJlt4sqlu6ViuSCqf3uR6qkIT8DcwUU9cXwsQECxWw4KfhOKRimbbo7DjEHmTqfpeXnt
	A6t9TrUQjou1d82bKyfGHp6CzsUWKvrCr03BfwaaRo8GV1hYSUmV7n74XHMqOFGvCAsWtE
	VxqjNjhlPe7zXuQ9rEObuX4CxMG1yWN3QZGfKofAFcSzK5VZP48AcqjtCr4fI2jD/q/GZk
	c8elxvwKb1TyAkvv5pB9P54+XTZUTQpjUESbguxJNty5IVefzjd0lJJuY5PfHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4TIoYOtkapTLv+TLFkG5/vhs1ivabnC4cUmOn/Ar8AY=;
	b=DomOVKqSkYKFY4QHxAQuCuyKxm0MZeV3LetFcy4xDyhKKOYzfoUS8gus5Nyq9PrBvj5ra9
	+pzpdVRb9Y4tDwZRyHN121uwShkvonE/9ZEmBDpNH9CEyBbZNdrqX2BDOSOKeljpWUnaB0
	H5tv2DGDWqiiB14kU+eRWyVRn+qG3DLubAnAUryVy0rvozmi27tB1cHp6iVM7FDRaRKdXP
	bccN/ZVUuPkMrWrCVprRLONoimnJmVoO9J89SnPzNVArqf0FJNvjsqW6ElXATTbfhN9UkL
	KhqbY5Ofmoa1hcAYs6ZgzSo74/+bNhEek7sUkKa8wILGf0RyzmgeeVsilmmx+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797436630; a=rsa-sha256;
	cv=none;
	b=JOR4yVTttWqcEPH6JL/qqO8hbS6ElQus5v5KYGhv3G7aqnz9t00ZeKWsBKokz90JhZ72Uo
	oosb3fJkjxDJOL1LZ6PYUUUd2DCyyWwZhj7sdo05x7TyWhCcUOV0O2vHbgJEZT5nsDXf0j
	iVaWG2ufCuUzUu/vb4dcDVxeOWhHDBljhxE5M/ZjKCT/J75DT/bbZZq+tdUR0fnUpJwFBO
	NeNHmzZFj89WaDaRj+W+rznQ6FBtIQHsrR2ZIGxUQGLHi3PRpL2pAAtUCrN8TqOYc40lsF
	txF2S+O28252zUnvmZ9dML5W7VEbmgOJ5ovjoKBGwAljypy9td7ODOq57n8jAg==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 25DB56443D5;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Subject: [PATCH 0/4] rsinit updates
Date: Wed, 16 Dec 2026 16:57:00 +0100
Message-Id: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAM20ImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3dy0VN2i4sy8zBLdJMO05DRzY4ukVIsUJaCGgqLUtMwKsGHRsbW
 1AChFtMJcAAAA
X-Change-ID: 20261216-mfe-rsinit-b1fcf738be8d
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 15:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134514

Hi,

by this series the rsinit package gets improved in several ways:

* better PACKAGECONFIG default
* allow different build size configs
* add ptest support which would be a requirement for OE-Core

The different build types require the new cargo-build-std.bbclass. The
class pulls in all dependencies and options required to rebuild Rust std
crate with a size optimized version. This and the static link support
allows us to constuct really small binaries. In case of rsinit we're
able to build a standalone (static linked against musl) initramfs
application with a size of ~90KB.

---
Marco Felsch (4):
      rsinit: add dmverity to the default PACKAGECONFIG
      rsinit: add ptest support
      cargo-build-std: add dedicate class to support Cargo -Z build-std builds
      rsinit: add support for different build types

 meta-initramfs/classes/cargo-build-std.bbclass     |  55 ++++++++++
 meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb | 121 ++++++++++++++++++++-
 2 files changed, 175 insertions(+), 1 deletion(-)
---
base-commit: 7acb8a66112b0627b7f17a9a617c4df153253c48
change-id: 20261216-mfe-rsinit-b1fcf738be8d

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>

