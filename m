Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28712.1796028412668974410
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i0ru5TBL;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde1479f76fso5360427a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028412; x=1796633212; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFqjprp9JKrWABNjFn5TmwLYc9ROIslF4PAKHhuOfDk=;
        b=i0ru5TBLR362h1Fsh3F5l4nKhRqlYTPo48GyN+n2ZIbC7zFPI/LHnWC9N2b8QGm2iy
         54IQONDZQ2EYd61XHCe+mZvbv6ldlHpCBz0Wd9pAu4Huiea+hmJjJGVSGQC13Epr1Fwp
         Veflgxu/rnHINRmByPtmomrl91151aT4cjyf3zYdmeHVaUg2+6XjpKzi/zNIISQN5KXC
         ulSSwBhnHRHGK3DRFAZ/soFO+GZEU3JM0HPSim0OUllsgrLWfPYMYPe20xF/8xLSiscA
         fwVvLMbvfuMkMeY3/uFe2HkGj7UyfzMOMTMnOAihZouO34GEwtkFfCF1tnBlhId9rAQA
         J7Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028412; x=1796633212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GFqjprp9JKrWABNjFn5TmwLYc9ROIslF4PAKHhuOfDk=;
        b=c6kQpkXMxTfSimJEcElUyyMC/dZ6VToR7XOyW9NkzJbGD/ZO3TNfv//gB9OqbarwEr
         ZJmos/lGawNnPC8B8TGpeRvKkiCc29HnsZFjgfiFXM1WsSD4CFN06WqAWSoxqSfS2V00
         0kzWRBMnju5avnRB9kAPlFzij38euPP995dF4Qx0WCmThP0z78pkNyE332WxM73J99Xp
         s4drI1n1qi991xvO7BRRSS2Swogc60l65k9Jgg2McTzRdZyarqZgPN/SpTlFciP7R0lt
         DsxSv80D5htVCdgda2DY5eHH77diu5dBXrOeG2L12DJY+oNEC3Ll/edNeOa+QqySfKk8
         Vk7Q==
X-Gm-Message-State: APuU4Z99h2dhvkmu8laTDGB5LT1ECYs3JMScVl/s/OaP2QtZYE10hbY7
	ZqIiUGAMXoHu0oa8/qJR8SIwxo4sMHR94Bt1aP+wamyci9tswb2Z7mE4xFJcQTXj
X-Gm-Gg: AZFdTZcTqeKeroYeXTX+/mSVTGYkaIVFY9A+INHMbhwfadqCOCCmaXHMcpyI8WXu99X
	dE6Xbp59cEbARVRH5p5r2GU2QXOiEAVq3G0S6Npek0lBL/JthuJ2Srngbc5r855P3DfsNet29XT
	hSpp4QdTm1bPg2cdGEO9tUXI04lJxhvtvCGztekYtZy+vm37pR2YoAzKw/M1Z7UiMz0N5cw2MgL
	N8SjirCicfLBElEK461ZcQOJajgTJTnThhuKdqrRJIxG8GWee0Rp21Q3gHOXIfUNgiP2a+Xsh8i
	lkqjLX/+DrDK4JA/iCFP1/zsrOuM4UV+TEnbZNoXflnuO9bXdVlnICX36ziFXJ2gR5NuE0E3Chi
	WvqqfWgA0iK0fA1HfLjgXCjfgMqE5ACX/Md9EMSn6JGVC7NivaZAxr3cK5EkZA3JbD531W38t+1
	aaro6J+Ia54ziUia7UkTCiYeAcYXMpKlg2nYmcIW5o0It2B8EAX91h/isXZH7q7Io/CQqXnmFAJ
	d6PohYGvVJ7YTOAOdOb2yEPdtkdQvfYhVt3SqAx09OwXmGDUrV56ATghNp6VhWgjS3ElkkyEZKY
	C3AYiM8k5uoDf1hGkSHKBmb95A6XketIyDrB0rayQAhGcen0IHq/v/HAScXNGeRsZpJzkHMvKdb
	2J967pEvDHYvZQlzdfbSTgVrEaOqJ/eBtqZ2TXyamEWbHdbbD6y0FKcA4AcbXTufqDdl4hdQkSQ
	ZEMLkxj/axsbrQeCf8FtMYw71FUKk8/VIc8QsjNXLujqydXYssqCK/Q70BQIfjAUnbXeIl8y3Nm
	ah/iwVbXE3kyLrbTiGaSq1mGbyY+PgP05vERgCIeDuqhhuuwg69qNi/izDlMseTewo1YhBgoHtJ
	T2ak
X-Received: by 2002:a05:6a21:4eb2:b0:3e1:8563:2a2c with SMTP id adf61e73a8af0-4014ce5d948mr35710698637.40.1796028411912;
        Mon, 30 Nov 2026 00:46:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 05/72] ctapi-common: Remove the recipe
Date: Mon, 30 Nov 2026 00:45:36 -0800
Message-ID: <20261130084643.1500716-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133442
Content-Type: text/plain; charset="utf-8"

ctapi-common only creates an empty ${libdir}/ctapi directory and an
ld.so.conf.d entry for it, the Fedora packaging convention for CT-API
smart card reader drivers. Fedora retired the package in 2015 and the
recipe fetched the source RPM from the Fedora 23 archive. Nothing
depends on it; opensc's optional ctapi PACKAGECONFIG builds its own
CT-API module without it. Remove the recipe and its packagegroup-meta-oe
entry.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../packagegroups/packagegroup-meta-oe.bb     |  1 -
 .../ctapi-common/ctapi-common_1.1-14.bb       | 24 -------------------
 2 files changed, 25 deletions(-)
 delete mode 100644 meta-oe/recipes-support/ctapi-common/ctapi-common_1.1-1=
4.bb

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/m=
eta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index d2f7440a90..7efc1c3971 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -722,7 +722,6 @@ RDEPENDS:packagegroup-meta-oe-support =3D "\
     ${@bb.utils.contains("DISTRO_FEATURES", "polkit gobject-introspection-=
data", "colord", "", d)} \
     consolation \
     c-periphery \
-    ctapi-common \
     daemonize \
     daemontools \
     devmem2 \
diff --git a/meta-oe/recipes-support/ctapi-common/ctapi-common_1.1-14.bb b/=
meta-oe/recipes-support/ctapi-common/ctapi-common_1.1-14.bb
deleted file mode 100644
index 04362db7e5..0000000000
--- a/meta-oe/recipes-support/ctapi-common/ctapi-common_1.1-14.bb
+++ /dev/null
@@ -1,24 +0,0 @@
-SUMMARY =3D "Common files and packaging infrastructure for CT-API modules"
-HOMEPAGE =3D "http://fedoraproject.org/"
-SECTION =3D "System Environment/Libraries"
-LICENSE =3D "MIT"
-LIC_FILES_CHKSUM =3D "file://${UNPACKDIR}/ctapi-common.LICENSE;md5=3D8744c=
d52545ecb45befebd0da6f70f0a"
-
-SRC_URI =3D "https://archives.fedoraproject.org/pub/archive/fedora/linux/r=
eleases/23/Everything/source/SRPMS/c/${BPN}-${PV}.fc23.src.rpm;extract=3Dct=
api-common.LICENSE \
-           https://archives.fedoraproject.org/pub/archive/fedora/linux/rel=
eases/23/Everything/source/SRPMS/c/${BPN}-${PV}.fc23.src.rpm;extract=3Dctap=
i-common.README"
-SRC_URI[sha256sum] =3D "87a74eb0a66055c34ba2c5c919e74f3211c5950ae1c2cbab96=
7fdf4137f5de91"
-
-S =3D "${UNPACKDIR}"
-
-do_compile() {
-    install -pm 644 ${UNPACKDIR}/ctapi-common.LICENSE LICENSE
-    install -pm 644 ${UNPACKDIR}/ctapi-common.README README
-    echo ${libdir}/ctapi > ctapi.conf
-}
-
-do_install() {
-    install -Dpm 644 ctapi.conf ${D}${sysconfdir}/ld.so.conf.d/ctapi-${TAR=
GET_ARCH}.conf
-    install -dm 755 ${D}${libdir}/ctapi
-}
-
-FILES:${PN} +=3D "${libdir}/ctapi"
