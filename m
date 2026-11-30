Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28586.1796028513980250384
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ga3cyIwZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so17548179eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028513; x=1796633313; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6aEAiLaty6nehDBC8a4uRm7J3YaBgr2/w6hHkobw5A=;
        b=ga3cyIwZveXan8FZCoXQ1/tFW2DxShkM5KhXtBcaKXVyBgfRWStw//PZdpzv6ghcj9
         JoKrhh1Y/WXLmHdCrBo3WvEhvW8jQQ7XmAU116sgC2+/SzPGJW9HJg1gZLX4FUul4RGI
         W5tji1hnmiUGd8QAd2h2FOkPq2SwcMRpEEb6aydzE9rp+bt4pS/f6ab9gvJ+vqgix9LI
         PgMM9zATJKagEJ/ZAobN90zSLaty30NLGL0jdo4BJo3E6UceA0AIaQXAlOXQVdo7mquE
         r+GbR1eLTgS0E74Ud83WgRFqZ5f/g3hLPlNrif5PvJrN8FqhKEWVN6ZRwYSDhVBWOqsQ
         SHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028513; x=1796633313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6aEAiLaty6nehDBC8a4uRm7J3YaBgr2/w6hHkobw5A=;
        b=VMxkbLzXI3TZPH+8XGEfB5YLBB6gT9U5z9Rb9FAkKVT/xTz6ATmS+ePeKUvAQG0IZ8
         W6CMJpLUS6lbRsoW83Nv6cWEiwJCTtgHXoNpqYZLzmO64stGnocWx2sWOMlccWMeEGWh
         LWil6V4t1ROmOvZqaOD5/fu/bdmiNBjE+gpBYbvrM2VFXniVN04GeFXlgubkDyreeCMP
         OYruSueXy9grnEm/g3d5mR0+hZFISk3jb4LBnLQqwGj2iUK9dttGlLoGzujQQBeeuAox
         iMfRFwpwVkspH94fHtC0/1t2h63kDJ4rDPUYrd+d93sr29U/W9YSgx8PghRPzsS5bC2j
         VNqA==
X-Gm-Message-State: APuU4Z9Hw90Pyf+gs3hNM9K6tFFtPCOEi4RhiJqOtQ+uCcVaiPNsu4/w
	1gOFXRDgO8tovLs19lsuHSOUEyX1jAgF/JJub27Yk9wNOBdKaKYs1YHV/brm3jAi
X-Gm-Gg: AZFdTZcivn01kg6OeezpTcDgVcFekdVvo4kH32GIH/3wosCEgI8UrPO+YnnAt/TOC9Q
	iqvwW5b/TuJ4H6FmadcKZRqUGgZ75DaY/E3qtxSHZefjyPLPCk2DU12O0l7QUnPY1zBEhArgohL
	GlijITid06tt5WDZmEcSF0ur+9sE420dhucMS4hgArtvw9Y+rQU9d6x1wA0g72iJRfa9Hg6OLmX
	/AZXQXnE5IdbEjDv7ihS2SfKiAlpj1ooYrAUDYn47enSglqx3uW64IGg4pbbd5UV2JQRRus+0mD
	efCBxTPjXwD6OhcDpcPclTBkaUXEfl3WgEBX44MifsRm0vhvPzo0mR3ttTz8eXykh7/j1yz+cg7
	nfOp735cKQz5bsg5LKeoM/igtAryXJ8JtVBK6X+ro5i+wkGy4d0AtdTp+y5blZm114o+jDQaZpA
	XgD+hAJaJaXYCYc2wM3R+MPTbIx8ccE02CmtKDWip8Mjz45aU9uCYlF5la3z1A2PvCwkOy/Kwy0
	UNvyg82pdNWHWC8doWtYvO5OQ+UvZaPJ/d+bZac6lyKq7OFEI1KMS2lhThgJyI3NKwSvJfrXVDV
	kLbo3gk24mcV6QENO5lz6AlzzIbeH8unYhthidZNE8xRmuvyT1XSLllTx5jBOuijt2CSiwWWxAy
	fSYGOinXa3abb9N8xdmHawWkpatvBwSZUvTC7N5aaOfE2dqwDHQ8+uRbjmo5Q8HZs+VOpzIwCKC
	iQ+k6fm6tgxvgkNac9UNqOpNUffxLtv70FAx/Gxk6lp9wSZSNpjc0iRg7NhGx7IVePYvtsIOmaF
	VF4zpS16xlLFRuvK3MpBxhrHmegPn5zJwogqAsYxRbV6t369yExn90Vji45HtF+UhXFa0CbMMak
	8DSG
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr36295091eec.22.1796028513283;
        Mon, 30 Nov 2026 00:48:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/22] python3-tox: upgrade 4.67.16 -> 4.67.17
Date: Mon, 30 Nov 2026 00:48:06 -0800
Message-ID: <20261130084821.1501209-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133517
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Reject environment names with a stray dash, such as py310-, and
  suggest the name without it.
- Report a requirements file whose PEP 263 coding cookie cannot decode
  it, naming the file and encoding.
- Accept a --root directory that does not exist again.
- Reject overrides without a key, such as -x =3D1.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.67.16.bb =3D> python3-tox_4.67.17.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.16.bb =3D> py=
thon3-tox_4.67.17.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.67.16.bb b/m=
eta-python/recipes-devtools/python/python3-tox_4.67.17.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.67.16.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.67.17.bb
index 57d5bbc8a0..1fddb29e80 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.67.16.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.67.17.bb
@@ -6,7 +6,7 @@ HOMEPAGE =3D "https://tox.readthedocs.org/"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D11610a9d8fd95649cf8159be12b98cb=
7"
=20
-SRC_URI[sha256sum] =3D "5aebaa21a648bb4c129724a2e7aeb4ce951f0d93a37f8709b6=
30719fd5b78ab5"
+SRC_URI[sha256sum] =3D "8b170aa8d97cd3020f221fb876902aa70878b9fcbdbd1440ab=
3a33502b6c4d4e"
=20
 BBCLASSEXTEND =3D "native nativesdk"
 inherit pypi python_hatchling
