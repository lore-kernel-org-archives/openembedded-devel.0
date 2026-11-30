Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36143.1796056347470836388
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MkUCmYbf;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso17447586c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056347; x=1796661147; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MI50EUSjy2d9FJWgEzZsvKfv0WwD0IgwtDamgq2Qdo=;
        b=MkUCmYbfnoBdDjRm49b+DCn1g4TP3FUw/BDp7Evj3HxAuecEqiWWGk0RTcM5/0Az29
         NpkHKKHeSg1IpU6wkIV2TvkGtG78llUw42tmB7ph3CR7kEh+Kxxlw7DngZUMXOEGI6YW
         cdcgENoR73hIlA7GDpSySn2183k6EAX8gmVpS6ENvw0kWyS/1RIgPb2xjI37OEVeRKp/
         rDbIZyU+rVltdFvv/SJ1lTY8stnNzqKmY3UZ76/j++7JNhAgbPimCQ/sWVV/pHrezVtM
         7HSlPTKys+EwrtiUc563ydwiWkpA1yQF+UekO+ayJ0EfZn9zmi7XpyJjFtynIbkTsP8j
         OuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056347; x=1796661147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MI50EUSjy2d9FJWgEzZsvKfv0WwD0IgwtDamgq2Qdo=;
        b=cgujpH5FD4FHB5LbJmgHZgAHvMNISwGtqEMzciEyZp1Q7TzmyPaj9TOW1XjJftDppc
         zL0gl6/Ao2Z0PNB+7C+Knd2AdKtzE9RF3AUi+6ybTKdni4IHu8TIIRwPkB/LyJeFt5/+
         q/9+A6y/susugjmKwyBmDwmHmleUk4zgZOhsRSMSBIy6qZEgDDYNrPufImYbr9goQYVn
         ZY/IkJPpCYHeWl7hw7PCbO3ZSptH7iYs6yFupExmBx/Hdz9TTnsY++zRw9lQtzOyeHsL
         wMIn4RC3ObKxd4DLiVmOgTHlFpzQnMrHa8eJax6dtudiTfDjxtS4UVnBI3x5seDIOqpJ
         B5Lg==
X-Gm-Message-State: APuU4Z+0JscYFlrGOCDYNdu73OcmXXW7owjU6Xy9X8FEe+oYq7A8Q/3e
	usx130TnXNYu+kIk0sY08KoT24uiuawlj+XPHuj3C8E3dp2bmcCFpDHGZdISXG9L
X-Gm-Gg: AZFdTZdjKMhBGAo3Zud05UjSJWLPuss88lO8oXaEHOnM3acZ9yc8QLf/m094LDUn9oS
	Mxi2DB71rRgMJRTuk/nR4/VclfdgA5hBMUd5aGWTOWFFt1VubAdOZTB4eq2FP+1sQKLXkynVwA4
	5Yzue+AyaGIYwP3clbSEnfRyVd98i+1VKRB6y9Al1/3ZC/NkRE9dbOlVJHGnqnMUivLp+JK5Vik
	tHyP/UsJEdMj0Uv0SFTqeoU9k4BU0EfVoibojfY3HwPCTgyxSmbrRnv7/FqVP9fKLb1yb+YbXTY
	9Xm7pq+IF8ejNMctu4EnrffEfEcf4D12CTVyVlQmFTPAXVONbxBx4YjS2NKrhv2Rec+PnYIuPsQ
	BhpMmohCaKlkcL13hQZBDzwjLgsR/3baHlqvQlYbCjJKSCPrJcRMkhlZEKHzEVl2ivb3McbJHtV
	G08VgG1jJlJK4CA0t1ZOIuPIZa//FN3cgfLcYaoLgYOGX0+6mbzykQGBDE6KTk+oovDbzh0WYLp
	sM/fDDD/IGU3LputoHpuXBfVFn0jhCgYhE5TefFqd++C+IBiHxRYvcgNdCfFynFI1Tsrt1/hf2y
	skyEdqae70NBUdQ4TRLny0YDcZrFoevJAFqJZVNUHTQNdZw/G1UEUm1f/Gh/u6TFNMyqCokjehj
	7kuSVX+7nr00HRPBozHw5uogyzO3qwRt4I3Xd9ifxW/p2iCzTn9LKhT25VBF/4qhQW22vwWmhUJ
	AMT5FKebDLn5r9JpoUbheSS4MnMyhbAxUbRB+hHFjk2ASDum8FIN1X4jKGatnwvMTJxg/G8sVpv
	tH8ws1Y9zx4KkslV+6YGRaKqrg2xjimZVzOXxtbbp9+R8WfRslaGXhmj0DBKp/LBxofa1T9j/hb
	LrhTe4h34ZTLlPw2zAPIX01fxw==
X-Received: by 2002:a05:701b:2087:20b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5568e76a5mr33082297c88.20.1796056346755;
        Mon, 30 Nov 2026 08:32:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 4/6] tremor: Update to latest tip on master
Date: Mon, 30 Nov 2026 08:32:16 -0800
Message-ID: <20261130163218.1629289-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133560
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 7c30a6634619 (2018-03-19) to 820fb3237ea8 (2025-04-03), 6 =
commits.

Fixes signed overflow in _book_maptype1_quantvals() and an undefined
shift in sharedbook, and modernizes the autotools setup. Drop
obsolete_automake_macros.patch, now upstream (AC_CONFIG_HEADERS).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tremor/tremor/obsolete_automake_macros.patch  | 15 ---------------
 .../recipes-multimedia/tremor/tremor_20180319.bb  |  3 +--
 2 files changed, 1 insertion(+), 17 deletions(-)
 delete mode 100644 meta-multimedia/recipes-multimedia/tremor/tremor/obsole=
te_automake_macros.patch

diff --git a/meta-multimedia/recipes-multimedia/tremor/tremor/obsolete_auto=
make_macros.patch b/meta-multimedia/recipes-multimedia/tremor/tremor/obsole=
te_automake_macros.patch
deleted file mode 100644
index 7e5102903b..0000000000
--- a/meta-multimedia/recipes-multimedia/tremor/tremor/obsolete_automake_ma=
cros.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Upstream-Status: Submitted [https://trac.xiph.org/ticket/1922]
-
-Signed-off-by: Marko Lindqvist <cazfi74@gmail.com>
-Index: configure.in
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- configure.in	(revision 18764)
-+++ configure.in	(working copy)
-@@ -9,7 +9,7 @@
- AC_CANONICAL_HOST
- AC_CANONICAL_TARGET
-
--AM_CONFIG_HEADER([config.h])
-+AC_CONFIG_HEADERS([config.h])
-
- AM_INIT_AUTOMAKE(libvorbisidec,1.2.1)
diff --git a/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb b=
/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
index b521d5fb37..f6c9ebccc8 100644
--- a/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
+++ b/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
@@ -7,10 +7,9 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Ddb1b7a668b2a6f4=
7b2af88fb008ad555 \
 DEPENDS =3D "libogg"
=20
 SRC_URI =3D "git://gitlab.xiph.org/xiph/tremor.git;protocol=3Dhttps;branch=
=3Dmaster \
-           file://obsolete_automake_macros.patch;striplevel=3D0 \
            file://tremor-arm-thumb2.patch \
 "
-SRCREV =3D "7c30a66346199f3f09017a09567c6c8a3a0eedc8"
+SRCREV =3D "820fb3237ea81af44c9cc468c8b4e20128e3e5ad"
=20
 UPSTREAM_CHECK_COMMITS =3D "1"
=20
