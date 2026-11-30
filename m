Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36363.1796056384566986616
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:33:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PmZuEKTH;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so16149681c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056384; x=1796661184; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOI8kmt467ypySNSoTVqMiX8xof4vaTqDPubqZrsHe8=;
        b=PmZuEKTHJCLj0U3fC3MFQU0KJ+IAs+xXwJhrdr+clhHVN6JLgFWCUAbqi9qFVPPLNT
         2mwMrunv65q6yGH9ly0ojhG41/QxcRWKmwN2qjj7G0G5QnasGLN+gVC9D3cVzopxO2LK
         cDtL99/nFcVIrN5+iIhdOXOCLgTYTZnMBYdLOkyWp1+51JarYVzp5X/E96IdyPf5vz2g
         SUNd+gjfrfh3OxxWs5wO9PAwsxmJa4mZ0DOLckWL5s/qCTqiLjOxQCStNCtOPQ1ftJ/M
         LpuWpfSrxDuGiRnpLMK/txfRwXqhEToXEKmo8e732r9b+Iuw5AglvzU9uTKG5cUfQQ4/
         pK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056384; x=1796661184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOI8kmt467ypySNSoTVqMiX8xof4vaTqDPubqZrsHe8=;
        b=dbfSPId7M/KOWqsfAuABz2f6qBRzzJYuo/qX3jiDIls6CJ25T1ivfuImZ0SZN5trul
         ekXaJ6FV89WYl2GvlReENQhKUBw7MlAbG8d7BrzeeWz2lZPrADtkFVRFnwDXUKK/lrpi
         Gur82BVeR22aMmaCkCEqvCofouseq8j+vwGd8K6S8qoV4H7rSH0NMauASujRHbHAGgei
         McIkq/Th+PfoQ3l3N29o4k8LzHYtQPqr/FLrupvRoAHXNpTGfsFb0T9HdXp1jU0xnp9S
         gqoZK3/M7y5Fe14SFwb+EuMm8IvdU6zINzm9WJy3UU5O8Nab33fX0mjQERpEPoSgKn9J
         xV6g==
X-Gm-Message-State: APuU4Z8ZvQUeDM1e6yCmO+EuwBW7XN/U4T+GihrH0x3JcVci1D15JC8e
	lB2WrlrTSx3SZC+SbhWG6T5Yz8zVX2Xqy+86RqJNgEsFxks/VLP2K6ISsFlUZbDn
X-Gm-Gg: AZFdTZd+N+0aoIsSfgbj5E5dqAHneezjsQqBNy00mn+9cMwt3xWLJsamDONGY4FDHWG
	sErFWfdD1CvQMqDj513Ehdf0MsL3Lyq4CDbrGdoC3Cg8TEPIokKVljxaejJ/Qx1sWVfQy8Zm4U8
	vuUE3JjXZwuSrAPH76YalhoVghLK8t9iche69mZpOO7ROb1jk4i6IOgnpeZHfmqQk+mzhN1EjRN
	Qhs7OnOb3+hSkQatmRleOCy+ODs/yAvVDo0SXXogJ+0wulMIT3UzPFiYjQrhPixMEa5p7UWLWTj
	hlgR0vb/FdRm8r3iw1X4mSrbAecplocaco+jB4bJ7CYF/RQ05xWL8TLC3GK08p+n0mTwrW/yKXT
	9f/KwhO5kszeu7YNhd9WcsnY7jrtgIDXcBR5eNcUlnDK9vWEYRxVo1yrPPlWV91XiUD+uSFylY9
	bjKm63D52h0levF20bx7WJSn6MpJ+9/va81LtGoIu2GqbqrnIJ/pPU9bu71hk+Z/XeAlSdKsrcX
	VPyaxNPsHc79rRn+wO1PYlcV3gP+glF5oxSKKZfLuPOZGILi6dN8TzQrpXAF41qtlI3G6sf60s4
	0RdjdEwDgDhbM/5SO+N9UbhcZxqDO4eOSKzAvJtvIHCdrUaGyw27bJHGfKDhwtuS3tvARUDyLKk
	I0npPe+0Fbfhm1YwKqj7eJIk3deOIurClP1JHQwEFOULhrJu7c2dxiYmeGglDe2UIW8TIr3R3u/
	JReYRfJxPNzwfkW6lI1vSpC1tUJLIkvjWnhQvw6UHcTi9IhDZazLcn7w1pbN56PYOCSQHnho0ya
	711kMx2BfwsZ2UZYhJX8wUxV1xTYC6sQm3U9Uq1Teo69sI7MxIxidiHROSqmjsLTf19tr3LF2oB
	5oUL
X-Received: by 2002:a05:7023:a5b:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1b5568b9f5dmr30236353c88.28.1796056383752;
        Mon, 30 Nov 2026 08:33:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm73850769c88.0.2026.11.30.08.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 0/4] Upgrades and a version check fix
Date: Mon, 30 Nov 2026 08:32:57 -0800
Message-ID: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133570
Content-Type: text/plain; charset="utf-8"

Mark the xdebug upstream version as unknown until 3.6.0 is released,
and upgrade cockpit to 373, monkey to 1.8.10 and webmin to 2.680.

Khem Raj (4):
  xdebug: Mark the upstream version as unknown until 3.6.0 is released
  cockpit: upgrade 372 -> 373
  monkey: Upgrade 1.8.7 -> 1.8.10
  webmin: Upgrade 2.670 -> 2.680

 ...e-runtime-directories-inside-the-bui.patch |  41 +++++
 ...tp-fix-malformed-request-crash-paths.patch | 160 ------------------
 ...eduler-guard-protocol-close-callback.patch |  51 ------
 ...server-parser-harden-boundary-checks.patch | 108 ------------
 .../{monkey_1.8.7.bb =3D> monkey_1.8.10.bb}     |  19 ++-
 .../recipes-php/xdebug/xdebug_3.6.0alpha1.bb  |   2 +
 .../{cockpit_372.bb =3D> cockpit_373.bb}        |   2 +-
 .../webmin/files/disable-version-check.patch  |  19 ++-
 .../{webmin_2.670.bb =3D> webmin_2.680.bb}      |   2 +-
 9 files changed, 69 insertions(+), 335 deletions(-)
 create mode 100644 meta-webserver/recipes-httpd/monkey/files/0001-build-On=
ly-create-runtime-directories-inside-the-bui.patch
 delete mode 100644 meta-webserver/recipes-httpd/monkey/files/0001-server-h=
ttp-fix-malformed-request-crash-paths.patch
 delete mode 100644 meta-webserver/recipes-httpd/monkey/files/0002-server-s=
cheduler-guard-protocol-close-callback.patch
 delete mode 100644 meta-webserver/recipes-httpd/monkey/files/0003-server-p=
arser-harden-boundary-checks.patch
 rename meta-webserver/recipes-httpd/monkey/{monkey_1.8.7.bb =3D> monkey_1.=
8.10.bb} (85%)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_372.bb =3D> cockpi=
t_373.bb} (98%)
 rename meta-webserver/recipes-webadmin/webmin/{webmin_2.670.bb =3D> webmin=
_2.680.bb} (98%)

