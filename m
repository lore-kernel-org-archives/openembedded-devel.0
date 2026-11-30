Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28552.1796028443723637877
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CXgWqaf7;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so6485694b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028443; x=1796633243; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ8Xa+rczd1bZT2PalVWXyF6f1LGvXGLstV+DedgDMo=;
        b=CXgWqaf79AJtg3Q8hcZRgHYS3GxlRy7X9V20pgKa2+kK3p6NBVDc8TH3SnFyPY/AAA
         sF6ICVwXs497zD1nyhWqpfXXq62/EqRkdbBkiXnvv7SHsApC6gTQnKBOKgM0y8VUATLH
         4nEDr7HERzGMEp4sPc2LDqd/DsBIWKL8xlSILv+1oHj8koAgQJR76jt6SnxfE0ebMpKd
         g+xuFEuxVEDvSD9zH2difYK+8oaqqBDFE0hgXR0wwfisRLT5sUawnerqnOLzzwMn8z7+
         oKuFGUwNMdPRgwPPY5RTp+NfSFMGERlU9X9vm/eqhpMDRTsJU3xBbDFWd2xO8r+rsjer
         q4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028443; x=1796633243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ8Xa+rczd1bZT2PalVWXyF6f1LGvXGLstV+DedgDMo=;
        b=bdQ3DlS134lLz2va0oAGeEHlh/WGkWJ57sEWFT2omVimxSeo+et1gzsVk0QkMQrrU8
         KjFmxW7vpcPHvbWhCfymkDAeooIu4Uw2bXT6izhfSqNZ0eIphUFZkET/JP/xXtSeW7Xz
         kJhWf5x3v7VV8IX2igjl/u+LvrD5HuhGBX+JcVWQCPRq+m5oyZeHtJ6l2reG3yugF0NC
         aVT0QaJ44NhQe+XmZY085H0uN4DkoZjl0qmd8N17EIicadvXxMTr22J9cHW48KsiLJcR
         2+7myOp1j95x7y8eq8sU+W9gThGrAfdH5rEO/3HcY8ipeG4krfIW0x+K3NZzEyBrqQdy
         gmAg==
X-Gm-Message-State: APuU4Z+iWpDtvjMZ7sagTq+JJzpNhGKfoccfgGwvUnLAggdK6Nu/62xi
	CROnibabbZ3Nq7ijmLnIS65f/gsT8vlQMY+LnDP3NQh14QAJ1Zm7XXqgCoqFHwNI
X-Gm-Gg: AZFdTZdhqiHeh6ivs8EBOxRJeD+g83VZ0iLVKVNn4CVDYoOjFS2DPTDw7CHYIvmBVj0
	rZtEAxLIkKM/gRCxT/82iOj/bt93GQS4vHp8ao80wTI6d9uFQNzSVTfdgZ+yua8Z+NeHSL9QHYk
	j/zzqAhjP4tXHYuhCbDxSyB9eZCB4/gfIBB3+Hy16sedCaj/Bx48r0YB6vUnXZGn0lnNIr+1WqK
	fjH4EUzwxMse5O/aVQ+7wvTPOviBqeN47Yp9u7uRNET2hIneZjROt9ouqnAMi2RIeqLJyvAmUAG
	kX4GuF63O04m7JadqrRt+QmQMMMGrmbZtIvBnDCL9vLpm2GHAbWB6js7DmblytFtsjKxoIqKYDz
	rgxZfM2ABwW7BwxSZ/KtEUzbGqrpI+6XiowZOXGyKTD6IxwlmthFmxaHuvBIkWnYJDZ2JcVVuf0
	66W6Z8FwtFbc/E/FRuuYGNNffFRMVX1xWf2LNENB5wCw2QcSnAVi6Tvw6iILTEP1BYEqcROxsQe
	XQNCEudwKgkeQ2enVhd4/4Y04MnV6dKpA6LzwxfV3XUCrwmiUO+oW5dqF7Ic1XgATScVRh2jNl9
	INuB1T8y/N2qLTIMFMKlUJjBivJjbZaK0KKCbTqs7IcWzLqdzC8zursPMqL04ZQ5TcAk4KGzbzp
	as4v3DXd0WAkd+lCJNSC4WUzc9sE5490BTyp0mpYO8AkR6O6jPYk9+F4VktxsbKokJSYYWDgFya
	UhnJL+KyIHbLjUZXoJy6DrfP2ORGH0vzyis0YmT3Q4LaSLQUc19Hvs7mul29/fYyjz7FgGoanyS
	F2lCjp631RsZ3GoZ2VRG0Y2MODnh8N50VtV6CRT8O5SN4AKDz6T8jcVUUX3Qx+aVjvyCXtRm5RN
	u4FI
X-Received: by 2002:a05:6a00:4f11:b0:8cf:8a58:c596 with SMTP id d2e1a72fcca58-8cf8a58dacdmr14215807b3a.24.1796028442983;
        Mon, 30 Nov 2026 00:47:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 35/72] pty-forward-native: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:06 -0800
Message-ID: <20261130084643.1500716-36-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133472
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 00dbec2636ae (2010-12-18) to 07c6fdede087 (2015-03-31), 19=
19 commits.

Use the same revision as serial-forward. For tools/serial_forward this
brings configure.ac and forward.c changes; forward.c now calls strncmp(),
so also apply serial-forward's string.h include fix.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/serial-utils/pty-forward-native.bb | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-support/serial-utils/pty-forward-native.bb b/m=
eta-oe/recipes-support/serial-utils/pty-forward-native.bb
index 430b690084..6f1695dd0d 100644
--- a/meta-oe/recipes-support/serial-utils/pty-forward-native.bb
+++ b/meta-oe/recipes-support/serial-utils/pty-forward-native.bb
@@ -2,10 +2,13 @@ SUMMARY =3D "Receive a forwarded serial from serial-forwa=
rd and provide a PTY"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Debb5c50ab7cab4baeffba14977030c0=
7"
 SECTION =3D "console/network"
-SRCREV =3D "00dbec2636ae0385ad028587e20e446272ff97ec"
+SRCREV =3D "07c6fdede0870edc37a8d51d033b6e7e29aa7c91"
 PV =3D "1.1+git"
=20
-SRC_URI =3D "git://github.com/freesmartphone/cornucopia.git;protocol=3Dhtt=
ps;branch=3Dmaster"
+FILESEXTRAPATHS:prepend :=3D "${THISDIR}/serial-forward:"
+SRC_URI =3D "git://github.com/freesmartphone/cornucopia.git;protocol=3Dhtt=
ps;branch=3Dmaster \
+           file://0001-correct-the-typo-in-include-file-name-string.h.patc=
h;striplevel=3D3 \
+          "
 UPSTREAM_CHECK_COMMITS =3D "1"
 S =3D "${UNPACKDIR}/${BP}/tools/serial_forward"
=20
