Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28716.1796028416797099981
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZsDwsqWN;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7404575b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028416; x=1796633216; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lS5csejuB9djv4dYzp2HYp++1Sm6HgCIMehliz4eiX8=;
        b=ZsDwsqWNXS8t9iOfppft+kC/rZVMXt8ABz8M6vOJmRffs5S8mB1BM7QuFMx7MwxHtK
         blwft9SCusMgunKTOc4E02QyOLReCW8K0mXCOmkrGtzyquBxSGDoUJXzsIpwwaqie0Jg
         7MVMrEDtsS4t9uPImKvvnbtGyc/YL5fhCGDmpMhJpMcCXzmO60h0m+FjtKVyQeJClIo/
         f8h2qj6sLvLAPihASNtMtBppniv37ND9PzfH/GIUJH2eQYPqY0E5akAOONXzQ6Y0BtH8
         ixvAj07ybAppZN4FpItcr/EuCDW6L5g+g5S8BvW8EfHX5I4pAJ6O8b+JyWm3N014xFkt
         P+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028416; x=1796633216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lS5csejuB9djv4dYzp2HYp++1Sm6HgCIMehliz4eiX8=;
        b=aXjy9WbgLlQxFtv8HXnR9ZeMAdaO9nJVY5+W/X3DwLC+BFQ6boLiz9l2PVlLr0slFI
         GXw3yAeX4vIwLJblulSpswbyi2v+t5kCoq14lF+hpaWBWWGTGO1r2SM2MStcu8crboPb
         0BfgjcP3FQ8GohlAYXdZ/4KwrQW2HxWK0FhZPug0E6o7wZQJBMWGIWWdtbSI2aaJbZv9
         zLVk03YTYaey1lJsNFwwN84+kL+oneZoe5g1XoAo6AeCQv1QuqLfVohTrfpzn0osX8ou
         maL4Ra5zuDcf8aVBQA7M6TNvanzogxFdz5TR9C5Ihff9HxOqCJOJ5xLThLWnfqX23uPw
         Nlzw==
X-Gm-Message-State: APuU4Z/As4cc374uF4qA1pPLBcpvoFM87xZxS5O8Z/KDqLPvCpgPt6Db
	oij2ZfvES1r6TJmRELfVGtMq3aAczr0CIHnpXwGx5GrA0R3EWgSSnKEWyoCPVhiM
X-Gm-Gg: AZFdTZe4X+1XC6JdXy2Yd9Jj90b45oz3EBPfC9VFLBQ+M5e0aAD9Sn2g36sz94UKYPh
	odOZG5XU3IX6U1fu258+vWnUJ0sIfCJSUnVOe7ryouGf/YUoehoqaqtJh+NYvs4ZusuofQjnMxS
	+dRYGSI7h0qd96oHmD4E5m8YrBEfpCuU6k90nDy7T9nrveGJYYXqHFNWn6UBPmqXYGvEoJolrmf
	adcETCCz/CiEFBXplcv3XmnaIyInakTHgPd1gT5bQFqDvf+dCjBuVLYceM1QwaYRaKLyDRwy5XK
	5NFdFhgnGRk6TKe1Q+TBnbXdtzzhBDvgUHTQuJSOzoOOVEjr69qIwP+E9UOKF5vaw1jhQ1Mbw21
	fg4AjI6MbLwktmG1CZiSE4LgLu7lntjb31lvLheNJmrPf7t/LhloRwlLhTeR9eNj0LN0UHXECPr
	fP0xMSQWDlY1oS+q+uhGawvollt+QyxSElRDrAZwENq161fJLFd6oPgN8JT3m13Tjc419rxfgA7
	P0rugZNQ8WlMoVdMbjr2K+7U7Sfy1nl/MnmlYCJPNXkxjiUjK4i8L2U3/1ykKL8T/0rob9AacOJ
	KA1uNP8vXLTsLoFYqcMvi+51b7w0CPJMqzSBgnfmDw3A+EwBylzflO2llG+3Im3QWt6lNzNj6h3
	yJ2u4MXdi2OSgf4sS2h1XuMUQ5MKn/Gwd9cfg5JKhf7ce5m88V62pQuntwqYiESjp7cWNbll+14
	f9L8gZtJh/cubequdezBxX2Nn8t5GIoJNh0/6dlgfhxPnFBxpXs2s2V6F3SWWgT/hCarU7m2un0
	7H6zELr7dkAm36usUr0JEOpKVvIzDVJkFMi37+zgFYiBuWaBx8InXYlvhaX77BPNa9JFrMlXmEU
	r7OW
X-Received: by 2002:a05:6a21:398c:b0:3fb:61ea:c2a0 with SMTP id adf61e73a8af0-4014b65cf50mr32334666637.19.1796028416164;
        Mon, 30 Nov 2026 00:46:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 09/72] libmikmod: upgrade 3.3.16 -> 3.3.17
Date: Mon, 30 Nov 2026 00:45:40 -0800
Message-ID: <20261130084643.1500716-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133446
Content-Type: text/plain; charset="utf-8"

Security fixes for crafted module files:
- mmcmp depacker: heap buffer overflow writes
- xpk depacker: out-of-bounds reads
- 669, asylum and mtm loaders: out-of-bounds reads
- unimod v5 loader: out-of-bounds writes and an uninitialized pointer
  free

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../mikmod/{libmikmod_3.3.16.bb =3D> libmikmod_3.3.17.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.16.bb =3D> libmikm=
od_3.3.17.bb} (90%)

diff --git a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb b/meta-o=
e/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
similarity index 90%
rename from meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb
rename to meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
index 54e92721a8..91e1c61434 100644
--- a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb
+++ b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
@@ -8,7 +8,7 @@ DEPENDS =3D "alsa-lib texinfo"
 SRC_URI =3D "\
     ${SOURCEFORGE_MIRROR}/project/mikmod/${BPN}/${PV}/${BPN}-${PV}.tar.gz \
 "
-SRC_URI[sha256sum] =3D "7b24e41468b0dfe7fae1104ae6a0d7c52e04a65e1851b268c7=
074e4d06685a53"
+SRC_URI[sha256sum] =3D "5bc13934eea726d6a8d6494ddce76b5a56a0388c1439bc48b8=
57e384b164726b"
 UPSTREAM_CHECK_URI =3D "https://sourceforge.net/projects/mikmod/files/libm=
ikmod/"
 UPSTREAM_CHECK_REGEX =3D "/(?P<pver>\d+(\.\d+)+)/"
=20
