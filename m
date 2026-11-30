Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28728.1796028433169714398
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o00UFk/T;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4632417b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028432; x=1796633232; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXwGeivoo5mDZiAqR2LLJZ8rlhMC0kidG0FJ2MBKeIw=;
        b=o00UFk/TW5BPGPRkPpUsmqilm6CXx2pLA69trc/KnfpWGVt5bxG/edDq8L5lseUvSC
         m+DDb6R+6blVKGlKDVx2NRsOm/UzwkzxXUSNHrafEKW2o2PqyvmeXT3jJc8ADymYF1j4
         31WuGbI046aGEsyhwEQPVhyW84bHKgqIvZnwwZUHzkgN5TLEXMoqJztNyhl02ZFHC2Ph
         Wk15brCEc76d3PUJJ3AUGv4bYozV9iDzykqLWz7TUdJo4RTHkWJgI9GZmjAKoxHQcTw9
         U1szlLWc+yDVI8ceK10biu2cbEb5R+u9pU241oHIuc5BAUeqnPS8glM4HbUH3YTc8xB8
         gINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028432; x=1796633232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXwGeivoo5mDZiAqR2LLJZ8rlhMC0kidG0FJ2MBKeIw=;
        b=PkAwV0JTjg1kErvp/piofl+qpa+thfZlt9YZghc6QKGKsHGoxgee04GUQfemwhX2Vf
         sObVYmX0sANpHCAQgIDjTzEaWyRXfeDYp/EAkycK07+b48BwdjUnfpeK/IVw7HBbEvtZ
         sgQ7yZOiNFILpguSAb11UHQ3PVGOL7RntcLra+/kCcRc3ZLCUcU6MCChEvH3rTWZfarL
         QYbpLYKs8IZ+1E9wm8dYhGkN4G3fz7SMyPvY9TSsoC0C15QJthZeTo7esFB3l8YMg2Wv
         r2GAoUrBXaCXL3rVZ9W9fb+PW0B2nK3SIKJl6Hr9g8zkA36PiWSEIRsJ9PagmdxUr2ii
         TgUw==
X-Gm-Message-State: APuU4Z9AdcSOeGMZ5X9sFeyTfgzhAZoqOwd5i+DnerSI1J6wdWqylnT7
	kGNm4NF7iyzwsSl8jNyIvPkUU1VF5T1x3t26tZECvuB5nNCzCVMnYYWhuAeYzrn+
X-Gm-Gg: AZFdTZffJ6U9Fwfem1KqF3+uFKjX0wrhJJ5jFov1fOgxH368dHs1fi8k70gqs3fvCWF
	p5I7354palHf+jhR6VAGJPJHkpJcCgZ6HX+jBMZVdPQaIyXDjY+VekjybpJXgtq+yaGfOODlhRy
	cBxbfNLdDpdIbhgefxojT3oaj6D/Dtzow47SjCn+PZkgdWoEZq9WH7oe8ooF7ghC4h/vjDOuCei
	5Hmq5sq5vkO/LfV7XPEYEB70gBEM678pBuX0fF4NeoBVjv11FMNgKLL32kMIeV2/7aNwlxDy0Kv
	FtDPeMG6TThM2Ey651lOeC0aTDSCmcyOcLGiq8dSxe35zOXyT/rB2qpD+xzgr7cb4vVBcPj81cr
	C4O2a9GQRdKChiOK+pt5EbZj8c6K9RhimUDbH98ollir4V8muFZtfcb/hRKq7AwXqJkV6b0cVrW
	6zNYK02FjNbrRPCi1oA/iU3l/902EAelOK3AtZrNuNkRWWxLWTtW6ARAGNEDr24EO4ISfNRfA/R
	wfwTJhKlOVuhnIhcHvfZh4JxochQOG9JLzk4L3grLM+fq5L+KZTPN6TEjKMnSKwONNPbe2ft0wj
	8dFEeGc/MxDwxwz1jRuTcJLR9hy7SybTEhEna96ZVxxv//sikc6aosjPB/b7heQUdxi2K5Kio6c
	QbfvIh5iIit90URErzrYK6XyYd7LN9hgzl6xWmAfkQW9VY0JcIjn2mYPZmchRBuRi2TZgiCsPac
	/TQ8vhCr0k5jyiZU1BdSN/mga0m6QGNVoxeDIMFLrSQz5DifmSRMFdBcqdTojvTUCPhV1qd44Ss
	dCJDyDSBnzIg/jeai5gohNJt9At9e3F1SZBEGED5PWIwz3ZK8bUI+leC8FpQULE72UucZD4Jjvh
	48nN
X-Received: by 2002:a05:6a00:2d0c:b0:89e:7bfa:f86d with SMTP id d2e1a72fcca58-8c87bcb7904mr23911896b3a.9.1796028432445;
        Mon, 30 Nov 2026 00:47:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 26/72] firmwared: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:57 -0800
Message-ID: <20261130084643.1500716-27-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133463
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 2e6b5db43d63 (2016-12-23) to 9ce5eaa216ad (2026-10-01), 1 =
commits.

Replaces obsolete autoconf macros in configure.ac.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-bsp/firmwared/firmwared_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-bsp/firmwared/firmwared_git.bb b/meta-oe/recip=
es-bsp/firmwared/firmwared_git.bb
index 1542ee73d1..7eb0c82be7 100644
--- a/meta-oe/recipes-bsp/firmwared/firmwared_git.bb
+++ b/meta-oe/recipes-bsp/firmwared/firmwared_git.bb
@@ -11,7 +11,7 @@ SRC_URI =3D "git://github.com/teg/firmwared.git;branch=3D=
master;protocol=3Dhttps \
            file://firmwared.service"
=20
 PV =3D "0+git"
-SRCREV =3D "2e6b5db43d63a5c0283a4cae9a6a20b7ad107a04"
+SRCREV =3D "9ce5eaa216ad1fe9fab3af7c3b51fd48f4e33c6b"
=20
 # Upstream repo does not tag
 UPSTREAM_CHECK_COMMITS =3D "1"
