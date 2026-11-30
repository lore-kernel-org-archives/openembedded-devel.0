Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28758.1796028515053171835
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SnMIwcAt;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so16707217c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028514; x=1796633314; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIikvaIBM+NNj2j4PqhbLdkILNgOn4S7hm6J2s0xUmI=;
        b=SnMIwcAt4RkczM+CBsx9tCXBjkBuf8vS7h6mZ+ttn6qadJ/bJ6v3QXp9fdlXSvRroK
         RBoOuU98JvH1orFj3DznMkFR3uDLvuVY3wJUI2G5/OmqRhmPHzY8Ayn8DNluYv1aExDf
         BGEt1xkEy1AJCJMDJdXJesUPoFgSUFcwra4qFXhFmshbq/yFEXS3dVpCFe64E7H25/x9
         gDSHSf9pNKzUTOVuWU3k17q+6AJA63AgPJzdN8NtxEPk5MeAImrUELVlm3/fGtleUFU8
         ZBD6YchWirfevs6aesO1Wyer5nYp3SoxOsW+bdOXwmJufuzPyBVn6fK8PP64tTGgG1Fl
         13+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028514; x=1796633314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vIikvaIBM+NNj2j4PqhbLdkILNgOn4S7hm6J2s0xUmI=;
        b=VNSFJd6COpOTbynctOtyeZyfwVxodf1hgTaQODkROBPp2Kad928OKL8d2TY2F3F1Qg
         Qdv7nehelumOoJMLLyMLZBmUgVI8uIRMJUd1ShsugjWAXEpjYPKQPvhpZ+pFnM5Wa8BD
         OWZru+Nz8kmWquZK1QouGL8u49f0J48Mj9kE97uU4r4Zqc+bZcRA3QkIE4YJbemOnG1B
         n+Xzf+ZXW2xW+744t3T1CuA5j7QWCHiq7VemYdemsJYX1wymhDmEcOXavEfmCpeRE5L5
         xXPLYkhKk7L+TuzeoBLCgVHil/sV+0C1vMmaqQ+zcPxT5gfGdLTeAcmg4B0o/+hPcsPr
         KfLg==
X-Gm-Message-State: APuU4Z/hL48ck9BFMeliCXJ+xKkm2GBQeAciYMr4t0Ic+m/fveR6Gtt7
	y7/omuVRzJqt6pt8ahO2TqlU6GUOj38AfyujWtengDHOJPep1QU4vS/wxv42Qau6
X-Gm-Gg: AZFdTZcdOnLJr89JuYKXrGMbv7ov29xFJ8kKfDQ6diIJHM+qEQSTrmaixKHJCIh+wWJ
	/mkOYmvHGDc6mJByNeG6TwKdQ+FWQSDzjt1iUT1FdLvRzcFFrVE6ySneePtIi7hmcNsTcovB5c1
	h31XIR5LlOys6oiNboHQxWPeXRjXEqGskUAH4j+wPQEieq3Q3EnsEWPJPLAzPmfCKHTd4a8+/uT
	eD3ZjzfXSXUa8QpA+YZe79GNKyq3mgByeV9DW37iGhF4SnVQ0vVYUb6x6EdFoHS2BYWHv2/pOSi
	E8QAmW3zWR0Kg5nxpkcoF9+D4Gnmn0CA8r0vn8F9moVFDC2SSoy87Cw1qkld234IsnMLydDtJHj
	5wMSg6fgDD7Um+9lW/73WjPg4CSv51EsihAhM+dbVIw8hqsE8L8wsvSCvXB7tBTIN3t3XkgX52x
	wuh4U1dP5KktX/hp11WrcvrmfVoUH106wijFsL90+R8L/xO7QKIUhVU9xmWVREcEdNl95Pv7Bef
	5kOWzDIS7IQfw+BbTnekXT1JWamjA8UHno86s4P9bYrUs/BeYdt1zipOd6bnnTkXWWkS95Ma70N
	KMyMSzNDCD2C71Qd6/e6UBzkKVzKw/m9EyqbAbR1hHdYVzcf27XjDzIewEcC2etCNJ48y9ZULf2
	IfdPILz4XdwosL2IQOJpPXZhgCqdf9fmUf7z75EKjwmu4b1V1a30dWABkseftiUtx/UVp5vA4VI
	OnUKeN1HGMjYiI/3z2EI1TlxHdCaVHyS15BR76jEVw56kLpjH0zHYU9VEDzMfVMmyCzkPEJX7pi
	o3hfeCJpseWTK494bcCEhBVBrPc6f8raqBhu+kAsy37FQRT3Hw8Hn7zUEJfkF3KvShEiNn3LBu8
	bmaF
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr30500144eec.29.1796028514188;
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/22] python3-virtualenv: upgrade 21.15.13 -> 21.15.14
Date: Mon, 30 Nov 2026 00:48:07 -0800
Message-ID: <20261130084821.1501209-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133518
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- An explicit --app-data path that exists but is not a directory is a
  usage error.
- --upgrade-embed-wheels with read-only or temporary app-data exits with
  status 1 and asks for a writable --app-data folder.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n3-virtualenv_21.15.13.bb =3D> python3-virtualenv_21.15.14.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.15.13.bb=
 =3D> python3-virtualenv_21.15.14.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.15.1=
3.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.15.13=
.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb
index 8414f67235..1fcd5ac806 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.15.13.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb
@@ -4,7 +4,7 @@ HOMEPAGE =3D "https://github.com/pypa/virtualenv"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D36ef9437b761b314fa717c786c5ca46=
0"
=20
-SRC_URI[sha256sum] =3D "f3ad23551343034e613f9c4d8279f282958a19729f5fc2bcb7=
58afcf95fe3a01"
+SRC_URI[sha256sum] =3D "6c6e7aaf88064767c75c32a9df92eaa425cee5db4cc21caf03=
1a78d89375d57f"
=20
 BBCLASSEXTEND =3D "native nativesdk"
 inherit pypi python_hatchling
