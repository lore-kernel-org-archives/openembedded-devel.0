Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28548.1796028436081502662
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=W/3zNsZw;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7217434b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028435; x=1796633235; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW0sNvd9s2je7m4Sevt5kbF48zS/KGsDejem9I/3Myk=;
        b=W/3zNsZwgp6EMb+474BULFZSR3yLwRXnXtJWiDQBpIL1ng9jNNJ3+tElLNlAFrnZPh
         4PQUzI/mKF7I2QuM3ekazuROBgb4Der2dfaGT4h1DWLYzPaVH3iuaPlilICWDIxp0hRN
         Oi6UkChYEvBOkeai5YyPkz7TReSlhs51NQJIu8ZA+JDKA1Ex5XcChWR9n64IE5tWeRlX
         F53WGz7s4aHTscG8SY/OfMif34p0BXJw33m2+mDs6Fe2JG6nyPVsCa8GTAfWhABkPsBn
         BWxDW8r2Uw/fWI3jdLrvT++Yqma1quRwm982nXcrXuiKKO1L0k4NGcDNckjOecQSwRI0
         XspQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028435; x=1796633235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jW0sNvd9s2je7m4Sevt5kbF48zS/KGsDejem9I/3Myk=;
        b=iDxdX9eBch14L7/bkD5YfHgq0GqOuOKXvitpeQTdYc5alaibGS/cgHJ7bD6fww4icP
         Xz0FVu9WM1BECinwx9JozuqXOYCY6t0Gu2jTodhXyl6drxnRnufVtqVsoO+Up3qDsVrj
         xg/gAXUMapH7cLgHRtxsqQaidvibpNsE7I3YncKSqCaO2Kq3bX9tHccwSBm4yWTlLsD2
         qJoDm4oejIe9EInulRhwORmos+Kq7qyqiwcJuwmHFEXDFGMMzRqJW7kJOUaSbuE7V8gi
         Xzdt1cwHlAh4/6qdgBYbZJD6/ISIYQPfDG1EQRgIBTbqFPg9xc0k0/flbkbEb78N4Z0+
         aVvg==
X-Gm-Message-State: APuU4Z8F/zbanSDkQalqOY3Rs/M1U84O4a3eFiN7sAjYhq+hE7dIDFT1
	MBoeSHWSK2N4epMVELzJKAKzmQbRpGffioNQbFU9CV+7Ks9tdYX2YCG8WuTrWePW
X-Gm-Gg: AZFdTZea86f1tghCi2mIDlnoYe7/6H+otas8bYqfH1qO/4NKFEESAqcQU6HcZ7MtOiN
	OMCZqekhK1cxomZ7H1D/BKpTDrlyWvPy/mZNEgro1eq+kpTpEyzJ28BdbK+UQ2vBxT/kIJOd7Ab
	UXPAKq2GLak50aOlA+i25e6hy46PUPW7W7sMENWu0mnci554iYUhPEB/kFzWwzQnf8aJMFreu4U
	yQmZEl8043J8LaH8MGKa0AZnkVmraQ0hh0FsZvK5PSgcXKMHiyRNq2PfMp8tBIoRL6zR1WyEmTm
	LAwFwvbr4GHLpi4wePuPpX+GjJ4KpAqe4SNnRrWRJ/HQu4hSK5kNZN9gBvnUvR7pxJwwmhVwIgY
	dmGBdug4QqyFPrR8fD6AE4RjHto4yUbPxJoiBKfjZJm6W5T1Oxi3b0z3sS4bp/PuFTxTnqJQd44
	THurjEhWOQsnwrKiVf6l0d2gmHSR8tmfxD5iP/5+W5DPBSXXwS0xC+3ka75HuihgBQfhsFev4PP
	zrdZBDypvPXLbrv7oZQ6stgBocVnyJeUVFPjKvHvZa/NwWvMY4OuZIPp3v4+fJU4Y93hEI8Z4jn
	DWluYbR28OkCSSWSvHf5e4JG5u2IEWxSQFZPzA8NkAZIEDBIOsivS+Cu2L4RGXpLsZAySX4p+pK
	zVUmBBVbUFhymdlXUUlkvdzLQ8yEjcem4MbU9ZgLzRogpIBT+tKJiNqXBleamLVCHZZafvHx9lY
	unnycDztl5ROnmR6kOjEFewSQ7XjZPCOiotOkH+EXLjTF7RxaSEJXJtXBJ/GM5D5b+KnwGBm767
	BjGyl+jX8o4IBq3sJTql04fvJOYheLu2Stu+6EMgqVNCrE7XKS8aDgZcU5DHE265+5FhJZQ/ejd
	BkU7UA==
X-Received: by 2002:a05:6a00:238b:b0:89f:5ac6:32f6 with SMTP id d2e1a72fcca58-8c87c387eccmr32328133b3a.24.1796028435374;
        Mon, 30 Nov 2026 00:47:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 29/72] kconfig-frontends: Update to latest tip on 4.11.x
Date: Mon, 30 Nov 2026 00:46:00 -0800
Message-ID: <20261130084643.1500716-30-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133466
Content-Type: text/plain; charset="utf-8"

Move SRCREV from f22fce3a308b (2017-05-09) to cc2bad430e27 (2017-05-27), 3 =
commits.

Creates the frontends/, parser and image directories before writing
into them. Drop
0001-Makefile-ensure-frontends-exits-before-writing-into-.patch, which
is now upstream.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...frontends-exits-before-writing-into-.patch | 32 -------------------
 .../kconfig-frontends_4.11.0.1.bb             |  3 +-
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 meta-oe/recipes-devtools/kconfig-frontends/files/0001-M=
akefile-ensure-frontends-exits-before-writing-into-.patch

diff --git a/meta-oe/recipes-devtools/kconfig-frontends/files/0001-Makefile=
-ensure-frontends-exits-before-writing-into-.patch b/meta-oe/recipes-devtoo=
ls/kconfig-frontends/files/0001-Makefile-ensure-frontends-exits-before-writ=
ing-into-.patch
deleted file mode 100644
index 5a8948cf24..0000000000
--- a/meta-oe/recipes-devtools/kconfig-frontends/files/0001-Makefile-ensure=
-frontends-exits-before-writing-into-.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 780b0b8e48551ba49b011caeeb09101a09c14a61 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@intel.com>
-Date: Fri, 26 May 2017 17:11:32 +0100
-Subject: [PATCH] Makefile: ensure frontends/ exits before writing into it
-
-As previously, if GCC dependencies are not being written and the build is =
out of
-tree then frontends/ won't exist so we need to create it.
-
-Upstream-Status: Backport [https://gitlab.com/ymorin/kconfig-frontends/-/c=
ommit/780b0b8e48551ba49b011caeeb09101a09c14a61]
-Signed-off-by: Ross Burton <ross.burton@intel.com>
-Signed-off-by: Yann E. MORIN <yann.morin.1998@free.fr>
-(cherry picked from commit f7986375129d1ada7dc6abeeec5b9d00ef6f7149)
-Signed-off-by: Yann E. MORIN <yann.morin.1998@free.fr>
----
- Makefile.am | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index 1baa110..434db5d 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -171,6 +171,7 @@ if COND_kconfig
- bin_SCRIPTS +=3D frontends/kconfig
-=20
- frontends/kconfig: frontends/kconfig.in
-+	$(MKDIR_P) $(@D)
- 	$(AM_V_GEN)$(SED) -e 's/@KCFG_LIST@/$(kcfg_list)/g' \
- 		$< >$@
- 	@chmod +x $@
---=20
-2.12.0
-
diff --git a/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4=
.11.0.1.bb b/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4=
.11.0.1.bb
index 43a61908f5..a42a31d42f 100644
--- a/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1=
.bb
+++ b/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1=
.bb
@@ -14,11 +14,10 @@ SECTION =3D "devel"
 DEPENDS +=3D "ncurses flex-native gperf-native bison-native"
 RDEPENDS:${PN} +=3D "python3 bash"
 SRC_URI =3D "git://gitlab.com/ymorin/kconfig-frontends.git;protocol=3Dhttp=
s;branch=3D4.11.x \
-	   file://0001-Makefile-ensure-frontends-exits-before-writing-into-.patch=
 \
            file://0001-Switch-utils-kconfig-diff-to-use-Python-3.patch \
            file://0001-Avoid-using-hard-coded-usr-include-paths.patch"
=20
-SRCREV =3D "f22fce3a308be1c7790ebefc6bbedb33c5f7c86a"
+SRCREV =3D "cc2bad430e271f036afb0c13d68190cf9b96ac54"
=20
 # Upstream repo does not tag
 UPSTREAM_CHECK_COMMITS =3D "1"
