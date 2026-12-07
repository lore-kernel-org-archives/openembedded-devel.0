Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4253.1796675047980548315
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 12:24:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LI9RpZGY;
 spf=pass (domain: gmail.com, ip: 209.85.217.41, mailfrom: radian.dc@gmail.com)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso2007655137.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 12:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675047; x=1797279847; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CUjIq6QOcZgLjwIfTXIRmA0BzdXL8aqDm0ISXzFFxf4=;
        b=LI9RpZGYvQBUwfenPJsaIe3wu3mwT1Z93ConU2VUMpBAuBsGYzMNtRi8sFyt1pILtU
         Sp1IEv8jkfnnxgiZ5iMZZQAiKKZWUXqIEQ+r+iZGVx8j3SJTwryttikkrlZmOr03aBz8
         cmMsBppBhGXUS7pq0d1V2z0l/bjq2w+YLTqBsTfxyARr8GBMhCP+zIixPznbLXPrz+c7
         GdRL+AQaJYUOeRGWHuv+48Llb1BDeAgspewZgaVon8SJE1obWsbr2Pd+v89TDTyLzVj/
         i93kc0NApEENzjvjtdgq1/FHVi84yx6E+xKbEUs6hHf/VMTokPDn0KvFgCcEdq7kD62z
         nngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675047; x=1797279847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUjIq6QOcZgLjwIfTXIRmA0BzdXL8aqDm0ISXzFFxf4=;
        b=S7JDmtudmA2mFYUxCgJ7y/Ob9aE8/ewQb5jeAwv+ttQrTU6FDsibS7Nqj912aSu5AH
         xsbiTm2MhZnrb8L7BW4if7eYPPbQpmrWkC2vN8hUFT7eufWxPmBD2IwYAlWRT9rkfHB2
         etmDXmfMiiIdVzRf8W/zOB86LY3IvFAGkfZTKlEJ8V44eVidiKlR2STOFnoPu1mKSVm1
         6ClLfLUhqCH5FULJjKUs58IBXYgij9+R939UcTMpzRI5Jhsmyr5qIBaL9x48mFgpzmTf
         JCJDEdd1QZueP9vwiwLIxbLGDUlD/nbW+W4O82iQUAmwB2nqSVNuBLB/1aQ3L81sq2FZ
         8m+w==
X-Gm-Message-State: AB4q+uHW4ZoYPNyY0trwNkUsbT6FSfh3qoJ/fw987REnrmQJpHdXAa0r
	VxTMXAvMA2CaFI9gqSZXekPRO6zU0Un3tQbFtnUbEMPL2zKrKN87xlGAghbSt8Sk
X-Gm-Gg: AZFdTZeu1PzfasySfUm1x5hIehWDZDzDIIfzzCApc+sB5VTsEgJQlKgrt4NOGAt19gr
	5zlMpbPt6HXOuE4TCofN/HoOvS/T5Eq4WNON5roFfEW7ZC7z008tXK1IYhPIRwSAWy8KJ38HvDo
	sWJvk7cgh/ufspuoR6dcF3O6ohf19cM6LIaLsRinhEkpkBdfB+lr0gZnKXJpOFRXnGDoQfd+wuR
	eDEWfo0cg5Tc8qaaJjxIGik1KddhqKuodkSIsAnXJ6LA1CLAdLuwGQoC269cCThihfH1cKfQXGT
	ZSNlsfZGgs3lXmdqb1SopHLJBeiryecFamb/s7dUHM7qcWPfP1KaRomNvhQWZnYF7EWdRaHIz3A
	bX3+gIfoyHjAB0jnIB8RVGd0hqKSPGAMB2/8cHyY2iaKPoTFEfRYX5GvsHqKxjJ19Qzkg/R3HeM
	G2IEe1W6TMPAK1RG3RXI31okF8LU04qGRAfjgAJ7d7ADWNHeH+B5e755dYTbDHuH1Ao0RQmSvg6
	CVLlzEeRmiSI3nHkYGvX7cG8v4CRabxMKmiSMN2UdvONOti8n+2mbcUR1e9EPKBrozQ5e5Ws6Ln
	UzM9Snc3ufPOkCO2H8Z+SOk9CYg1tE2oJsNpQtR7H+MxJhaWFoE=
X-Received: by 2002:a17:903:41ca:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f1ba1d1e34mr103575135ad.72.1796674571345;
        Mon, 07 Dec 2026 12:16:11 -0800 (PST)
Return-Path: <radian.dc@gmail.com>
Received: from dell-f2yjyx3.netbird.cluster ([217.182.84.211])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm44781435ad.41.2026.12.07.12.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:16:10 -0800 (PST)
From: Adrian DC <radian.dc@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Adrian DC <radian.dc@gmail.com>
Subject: [meta-oe][PATCH][master+wrynose] libgpiod: move ptest runtime dependencies to the ptest package
Date: Mon,  7 Dec 2026 21:15:46 +0100
Message-ID: <20261207201546.3555937-1-radian.dc@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 20:47:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134204
Content-Type: text/plain; charset="utf-8"

The runtime dependencies of the 'tests' PACKAGECONFIG (bash, dbus,
glib-2.0-utils, libgpiod-manager-cfg and shunit2) are added to
RDEPENDS:${PN}. As 'tests' is enabled with the 'ptest' distro feature,
every image installing the libgpiod library also pulls them in, along
with glib-2.0 and libsystemd, even without libgpiod-ptest.

These packages are only needed to run the test suite, so move them to
RDEPENDS:${PN}-ptest.

Signed-off-by: Adrian DC <radian.dc@gmail.com>
---
 meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index 244e6ff7dc..915221bbcc 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -39,7 +39,6 @@ PACKAGECONFIG[tests] = " \
     -Dtests=enabled -Dtools=enabled -Dbindings-cxx=enabled -Dbindings-glib=enabled -Dgpioset-interactive=enabled -Ddbus=enabled, \
     -Dtests=disabled, \
     kmod util-linux glib-2.0 catch2 libedit glib-2.0-native libgudev, \
-    bash ${VIRTUAL-RUNTIME_dbus} glib-2.0-utils libgpiod-manager-cfg shunit2 \
 "
 PACKAGECONFIG[cxx] = "-Dbindings-cxx=enabled,-Dbindings-cxx=disabled"
 PACKAGECONFIG[gpioset-interactive] = "-D=gpioset-interactive=enabled,-Dgpioset-interactive=disabled,libedit"
@@ -115,7 +114,7 @@ GROUPADD_PARAM:${PN}-manager = "--system gpio"
 USERADD_PARAM:${PN}-manager = "--system -M -s /bin/nologin -g gpio gpio-manager"
 
 RDEPENDS:${PN}-ptest += " \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'shunit2 bash', '', d)} \
+    ${@bb.utils.contains('PTEST_ENABLED', '1', 'bash ${VIRTUAL-RUNTIME_dbus} glib-2.0-utils libgpiod-manager-cfg shunit2', '', d)} \
 "
 RRECOMMENDS:${PN}-gpiosim += "kernel-module-gpio-sim kernel-module-configfs"
 INSANE_SKIP:${PN}-ptest += "buildpaths"
-- 
2.47.3

