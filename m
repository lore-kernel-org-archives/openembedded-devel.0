Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28744.1796028464299613527
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=z+UAYG9h;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5796405b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028464; x=1796633264; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lfvDNtZlGSVc5el9yjehRkrtG/5MvOVpUyTVPVh1YA=;
        b=z+UAYG9hAgC1gYmpzPOITxtad2DSTZm2iffJD7sUrEOR1VH04h2w+n0+n0TkASRcIE
         gVMWhFpxQvOHeIrSYbCGnBJq1YRWhPSLheVSlScOJ73NEJt7Vz2Dd8lXFSODxsD6rUGP
         aol8tChfkAB2nxyeMUH1Vp4d0pBsDgaTQ9CYOPZaggs3qyZ3PXr3YpyyHzXXcKGgR2Mz
         f3X8frngKuCLKiyOXwo2bIl5IRph4AKMg3DHmC4qM822Vz0fe73tOxQaCkoPWijAvChS
         s6mRQNbxi07xt2FUbCcjkSDpk+Dck8m+2Wmr5p473Vxb8Xniv4Bgf85/p8/g2aiWepQh
         uUJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028464; x=1796633264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lfvDNtZlGSVc5el9yjehRkrtG/5MvOVpUyTVPVh1YA=;
        b=ZAg2wc6cGsUkEg8f2WKDIwientAuLIxe5XFVTdmoaXMdzOc1EzQTVRnrzhN05W4oEk
         FvM4Zd4UnL28t0/HNCEzYfzGBUsHMcz49e9rm+1hxQn4AQPh3sHrZfOIuV+8dQNz1pT9
         pecNlU0y8WrndnTlu83sLK5y9ylEJjZ4gAc+BtC78SIonhJhvicIRtujGp/ezXIeZzOR
         puUFcNWcCcNyRTEa5L1XSlMp2QfIlhY2rGP5JMhs2mTvLTyjAq+1nStiXtS6NOGIK9x0
         tt0qt7/d8pSYJfS52OqcPFvUdCTgiJZVsmQya42Aso+lAlFAw2W8TzgFHBw+EOLwDj6i
         Lprg==
X-Gm-Message-State: APuU4Z/NTLOpBhy5MuDh3ahV6HlyeA4QXWTg9ORhIP+aL8my5z2CzSB9
	NROWQ+zIxRhE7KAFCWOjfZG8wm8mkV+4xgQaH4SMqgcacMSeCh9abdmdNJ+Gb7k5
X-Gm-Gg: AZFdTZcu28RkYeY+TAe48T44ynMBw3MX33/GQJ5qM6zE+ZsZF+0nqeNMUDE+ya5WNTO
	CPJH3acPT/foTSPWvEpzKxhTP8CyMzcRSukFoQEnDvHDbgzXUPmTjKmxbe3sCd9/qv1UEZvx1dK
	Mk7pJ4e4b3uXvVWFKU0lzQVpzRhKPObEoNNFeBMH3icDC5CMNT1Mg/yfgIA0a8BdJAMNfTepEuU
	RH+DxkzesyPZq1Bv166MEBXIJ9yxhIz8Wko+UN809xizjvi0DBslpsFkJcpR2ymolanTDCbd3Ej
	nt1xsVbsEBSMBVKoyiC9tlApYIVxfwzYpRCpUc+PaZOv3feZzK8xolj/gpMSjJWXf4Z2qVucCdn
	ZkvxlJWYyNhbUwnR0Od2FuxK780FxIByRvim1SYfrxnqkGbdaVUn9PXKAdQX86IBQ17q4hqfPqk
	RdnPk6FQql4nbp8izEoNvpX6XK+WuULCuKl6HEFttX8Sc8/sCvVi/fTGgmADoQoThUwiouv4iIT
	sjODQWv5550nmGLuzy6Agj6TA0JC22TNP088wKNqYVZb5qWx5hEeCnciLdXZ0iT355spAdBduSU
	3KCjFzbMmgaywRkSyl7oiY6RTQqEnB1ey8GCwZ7JrsuW16gM3so1zjRthLSnfNgjbJaHzsb9LJW
	cb6YezpozwY5gVZqqO8+5SwvWWmL6Fwp8b79y4vfnc6f8x5/QnHQDdF380q2iI5WS7XfQQvmsc/
	/eH847jdtgPYb3Tt55HDAKbNgi7Op4zfdcCdH35wsTg4vgchXp7oBj1HJkVMQvk9FkPiwecmhVb
	pfwUu02hRhTajgeF7n6vLInuLu05sL63yERMtwwNtRVUXS9GvM0dud1vqf4usLkWLAJQRHwHGzZ
	8CNf
X-Received: by 2002:a05:6a00:391c:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8c87bcb79bcmr23372796b3a.6.1796028463576;
        Mon, 30 Nov 2026 00:47:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 57/72] usbmuxd: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:28 -0800
Message-ID: <20261130084643.1500716-58-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133494
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 01c94c77f594 (2023-05-05) to 78a75a31a6c0 (2026-11-25), 41=
 commits.

- Supports Apple Vision Pro and USB modes 4 and 5, and reports 10 Gbps
  USB 3.x correctly.
- --background replaces --foreground (the old option is accepted with
  a warning).
- Sanitizes SavePairRecord input, fixes transfer buffer leaks and
  allocation failure handling, and no longer forces a configuration on
  the T2 bridge.
- Requires libplist 2.6.0 (oe-core has 2.8.1); auto-detects udev and
  systemd paths.

Source files now carry SPDX identifiers: the daemon is GPL-2.0-only OR
GPL-3.0-only and src/utils.[ch] are LGPL-2.1-or-later. Update LICENSE to
match, and package the new AppStream metainfo file.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb b/meta-oe/=
recipes-connectivity/usbmuxd/usbmuxd_git.bb
index f45c68949f..5c05ff679d 100644
--- a/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb
+++ b/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb
@@ -1,6 +1,6 @@
 DESCRIPTION =3D "This daemon is in charge of multiplexing connections over=
 USB to an iPhone or iPod touch."
 HOMEPAGE =3D "https://github.com/libimobiledevice/usbmuxd"
-LICENSE =3D "GPL-2.0-only AND GPL-3.0-only AND LGPL-2.1-only"
+LICENSE =3D "LGPL-2.1-or-later AND (GPL-2.0-only OR GPL-3.0-only)"
 LIC_FILES_CHKSUM =3D "file://COPYING.GPLv2;md5=3Debb5c50ab7cab4baeffba1497=
7030c07 \
                     file://COPYING.GPLv3;md5=3Dd32239bcb673463ab874e80d47f=
ae504"
=20
@@ -10,7 +10,7 @@ inherit autotools pkgconfig systemd useradd
=20
 PV =3D "1.1.2+git"
=20
-SRCREV =3D "01c94c77f59404924f1c46d99c4e5e0c7817281b"
+SRCREV =3D "78a75a31a6c016782a7aeb82cc14b331a7adbc83"
 SRC_URI =3D "git://github.com/libimobiledevice/usbmuxd;protocol=3Dhttps;br=
anch=3Dmaster"
=20
 # The recipe deliberately tracks master ahead of the last release (1.1.1),=
 so
@@ -22,6 +22,7 @@ EXTRA_OECONF +=3D "--without-preflight"
=20
 FILES:${PN} +=3D "${base_libdir}/udev/rules.d/"
 FILES:${PN} +=3D "${nonarch_libdir}/sysusers.d"
+FILES:${PN} +=3D "${datadir}/metainfo"
=20
 SYSTEMD_SERVICE:${PN} =3D "usbmuxd.service"
=20
