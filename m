Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34382.1798721604582803624
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=unNt93FK;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adaf3b69aso8789782eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721604; x=1799326404; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfCf/juBrnmAkMxFszSuge16NeDRufrR6SOc1ghtPw8=;
        b=unNt93FKVEy8zrdewKUewrVzKsv+Is0QnPo/kQRVQzPHQ1f4jZQdI0W9rbODdJzlyi
         ojmFNjHQyBeX+dnEfN7lhzdvAsLuFKearjParXnT12hIcHYuWyYzsgtfkZ4OemBS2K8/
         Lg8mtOhdcfQiqAlstY8Ah2yPMtJECzM17iZQvkbgSWA8MLVDPsA/JxtptOkDX4vkDDhN
         0v08Qk9iQP+VO2QAh0BSh/+LscR1I+RmNp/V7Jmy8wBODMuWwv3O4tCvx00bLZPNxFhp
         oGICCu+kQ5AOGfeWicVgwR84eauVSNftNhdCWCkL+ItcUUDH2vT9fdE9J5jiuaeuz1iL
         gd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721604; x=1799326404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nfCf/juBrnmAkMxFszSuge16NeDRufrR6SOc1ghtPw8=;
        b=Tyy9JVb9I6uRbBcnfoX7JAxRcqSQh4LIDgI0Xn1VioBYGfKwLdAslP4lLbGDhb3Qtf
         56iLXVGzAatLpfPxT2feHWT+MPlUDAWA7c/qQUcfwiimfggcBwc93kt1ZVKeOHBrTg+o
         8brh25YjAlwjgjsoBM4PU7i+h0ctFrrA6YYMHCbl3/y1VZk4ldWIzxms22o4KjpB3Gg7
         4XBpDoeKpm0u5gi8KgvLBUawE+kcP/q/vCKpBs0wIDSlo3IMgUON6lyAalg13D8kCylr
         WBQnRIQI/CogBJl/QTNJ1Wo37VYUUdjCafPD2tKslWFCe0BZWwVm/aChwYz/9BmcKyiZ
         ggnw==
X-Gm-Message-State: AB4q+uGcpL8jW6HdyU01hjqzo1jYPipHvGvFfZDi8q/xKcRxGmkb+4mb
	cKep++eHy8yUmCt/+YqB0GiG5AhPu+XRAE5Bt5/MKP/E3jqULUdqVeUcaIxOnu3QFIo=
X-Gm-Gg: AZFdTZetzsZUvSqfiKTjEmjSWHAACA1AHtCev7LKrQQiyep6ysxCO3b1Thjdbb7HDnV
	LCxplcchHaHVpafratGGvJR93ZflN+M7r2HaxIiAdaGLcOD1iADt4uJ+y/gAizWxkZ/58cwCwv9
	z7DSFv3rJ7t61ruI2LMMLQG8dN9AxbDZWSmWvFMn4CQiXQKVWIyWJ2TTwLYW3Z/kVFyVz2IRKXY
	5KB3CEoxst0EGkRCRQ5vcdkJFjXEw0+7EtaZGlS1XEmutgw/MUf5NGQPH9rD8ViBlAxlhA7oLWB
	Uz+9tXZTY5s6jf9ogTos6nA4cbFLudl1Ib9002TqVUEYNjxdl/SSxJWiDRTvjngxo4569rxYujc
	/FGSUumdv57azkXkZUwdB5LY4lQykh1kiaezeGccsA8FMXOsWh7KShbPZEIj5b9FPrIdjjiHYEM
	EqOHSeluwHK95ToRj8b4/uewW2vSiqUmn6ioXFIwb22W3DTqtfAug645u5/E8dadHK+lEZjHBW3
	zDupeLkgvE2zeEGCkFvXfDmSdCR0wMVGUQvuBAn46GrywzsBEedihP1ZGYbl55RhaRNXxJXggr0
	Yoo8VkNGDkytQ9fkpkWOMVYxF+FYho0yft6HJhQK/a2A17MgDX4wKSw/8mGKd41TyKyVzhsIxgc
	dmzekcIF3/8xC8vbPoAS5JrhPcJMxpWokrTlzyHf+zt2ttjzOPtK1w53vEAErHp+K7yFRc9MS1m
	3lEHafkmQ+BEzSJwk5zBZ2JojX4aqYh+P+LBBONdBn/2mB7ihKbmKXSlVNZ7OIPN9drhNke4IKm
	pemPAnGpGD+G9lzj462r8Q0NKuA8tkDOm7VTW7AKIro3Dh0zbe6ic974QM4YGoG749kYuXGl+Wi
	Tl6WYpIxKltc8qmP+Hoz82qUnHVSxRkI8t/SMkOTgOxcLIo=
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr44287702eec.20.1798721603724;
        Thu, 31 Dec 2026 04:53:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm97406942eec.15.2026.12.31.04.53.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH] wavemon: Upgrade 0.9.7 -> 0.9.8
Date: Thu, 31 Dec 2026 04:53:22 -0800
Message-ID: <20261231125322.167814-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135208
Content-Type: text/plain; charset="utf-8"

Shows the network security (protocol, cipher and AKM suites) on the info
and scan screens, and the rx/tx speed on the info screen. nl80211.h is
updated from upstream, and the sources are reformatted.

v0.9.8 was tagged on a commit that is not on master, so fetch with
nobranch=1. Limit the upstream version check to release tags.

License-Update: the ISC license of nl80211.h, taken from iw, is now
documented in LICENSE.iw

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../wavemon/{wavemon_0.9.7.bb => wavemon_0.9.8.bb}     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
 rename meta-networking/recipes-support/wavemon/{wavemon_0.9.7.bb => wavemon_0.9.8.bb} (71%)

diff --git a/meta-networking/recipes-support/wavemon/wavemon_0.9.7.bb b/meta-networking/recipes-support/wavemon/wavemon_0.9.8.bb
similarity index 71%
rename from meta-networking/recipes-support/wavemon/wavemon_0.9.7.bb
rename to meta-networking/recipes-support/wavemon/wavemon_0.9.8.bb
index e9786207f5..8774d165a6 100644
--- a/meta-networking/recipes-support/wavemon/wavemon_0.9.7.bb
+++ b/meta-networking/recipes-support/wavemon/wavemon_0.9.8.bb
@@ -5,16 +5,18 @@ DESCRIPTION = "wavemon is a wireless device monitoring application that \
 	statistics, device configuration and network parameters of \
 	your wireless network hardware."
 
-LICENSE = "GPL-3.0-or-later"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=1ebbd3e34237af26da5dc08a4e440464"
+LICENSE = "GPL-3.0-or-later AND ISC"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=1ebbd3e34237af26da5dc08a4e440464 \
+                    file://LICENSE.iw;md5=878618a5c4af25e9b93ef0be1a93f774"
 
 PACKAGECONFIG ??= "cap"
 PACKAGECONFIG[cap] = "--with-libcap,--without-libcap,libcap"
 
 DEPENDS = "libnl ncurses"
 
-SRC_URI = "git://github.com/uoaerg/wavemon;branch=master;protocol=https;tag=v${PV}"
-SRCREV = "fb158b047c39af62b6627fc7e6c16e5017681d8f"
+SRC_URI = "git://github.com/uoaerg/wavemon;nobranch=1;protocol=https;tag=v${PV}"
+SRCREV = "b4850ab601f694ea12b875e55a576720e7e2f0c8"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 # Needs some help to find libnl3 headers.
 # Reorder -pthread flag on the command line.
