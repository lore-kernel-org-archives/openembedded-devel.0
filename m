Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28566.1796028465158232163
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xd/paUQC;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5288046b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028464; x=1796633264; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YMeiV1+gp3G0h0nznExSRHmTgNzVlN7DCZA/pamDWQ=;
        b=xd/paUQCKcOz9y/aLUmNdBpgxQ6pAOE8S0x5PszWjG5ty4wPoVoTP9wMBdfgPVqQRc
         UEAjezXAh0Ro6UzMEwtYV9nyRfBEKtQ+p7eKpiwcyGdZXZTQ1nz+5vdw0/FPCiEZ8GHI
         V+W/hmTRzX1k99737nze9gJ+yOgP788ROd7lnrVPeEOdp4TWBocneu/KmmvlI9mFvJtM
         GxAVBv2dOr/k8W1ZlFsBkSUaR00SImyJ4kPw0DcT5DlIvZ8mcGLn2zGlUWaOAna+Xnm1
         q6FlNgzusoIyyf7LaH6j0ikUvAC+h8C6oIVeOqHb2ZE5nxsnDWOhbNytuWuVB/4yUZCC
         0fBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028464; x=1796633264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YMeiV1+gp3G0h0nznExSRHmTgNzVlN7DCZA/pamDWQ=;
        b=o06i6qEA2D6OZ/BFYxEOb6yo9yIsTBxrEsPCoGwlXEnXLct/lyGbsZA11RiNMp2qq0
         ox0Cd/f+t3spuIVOjI15WJAkuvbVJJzmEw+5ZrcaObloQRTp1gMGLl4DYmCHxtU9nZ/C
         XySyLDi4HEejPMftkKTzhCPup2aU7UihG5wm8OHaEusfAfgY4D2V6/VsTe6Q4UhICTS2
         tgmctyPNN0y8L6xOei5CLBLufwImUfBj6S20sI7vdLHkQNLfyFCM1njpcRfvwfFqkUJ+
         XJesxHqtDQFyB5l7goA2DHa2XMbgjk9EJuMVEps2MHeUFhNIECC4vBIFWTlPdxIsWuwZ
         /dhg==
X-Gm-Message-State: APuU4Z8NXz0cBw+2AHYR7iHHqCKYyjFRLSfqJrKH3dZyYuh0m6B4Jmd+
	zUutweUgqpJL/Ensh8QZ5BNIM+QhgDYDgxxKs55oOSHmKsMVOZzIACk0wajZpebl
X-Gm-Gg: AZFdTZds9jimSA6TmFkxZ5hWdnlHbyWAPYK3uMz5QpPorzdiyJuN4nMKLUpxsQlNdXK
	7zkayQ+SLIGPW0a+nEdQprrYxlKYB5AKFz39T6qO/AzFv6JI3V0OvB+kpOGaTnfieS5E1/jwYlm
	CCodBtGmBtr0dGcd1YjPtuhdEerXUkwjfIVZNLYshyL4y6ZdBW8T6zUrv9tOsPWEaxTo/2BL2ey
	t69w6n/skc5VCNhmxG5GDaouQ1zoFHnqw3VJFQNx+PmSutwlLFrjDkcFOPnM065aEyUpqYiIouz
	yTbsV7C+K+6sMnpiGA4YqpT1xHACml1w8R1GePb36SHIIJRSrG6ZNuYIJ6fFxVu0NUoaUEKWYJw
	q8lMrQCOdMhj+WgafUw7YJMoH9+tEq6o6YK07+jxBbRy4hRJMCCQtlatJjLWkNlJZ0twraFR7t0
	JMFVBr1x21udwVN/PDbIfhcYF+ddaOD2Hm2UZxKHQRvF/8fCgZOb8HgUkJDkeGIRCj+GPVp9yIM
	fIWGDvbNBsVXYUprUIT4SWG5Sst9Uly+h6+zSEodUlpr0N/RZE/+vHlmFKIIMR/XQJe5cDXbqgL
	RxGB6ixBFA0jRlgTMErW7kx+jpKEmZP8lTGlcNEGhT0zLUIbHFWxtI240bC09/TXZH2WyXP+pNK
	iqu13UGpJVMCYE4MAzKF+FmsY1/C3Jip+EVAMsTvLMnj96WEOzfqXDlaWvmyAlb+hloXiobYnFs
	5+Ury57qkcVW/lcip4j6TSYXNpH1BmioWdIfwRkc4H/lqKla3Huuje9GTb1AmZoMwNCi+LJkHDW
	qGBEcf7nmhS5qKtdyVbbONH4MwG6mjHkjUwItceMaLPqOKi1oztxD5jTRiDTeUBV5Y1PjfZXxwt
	Uiu6
X-Received: by 2002:a05:6a00:3c92:b0:88b:7712:6e21 with SMTP id d2e1a72fcca58-8c87c48411fmr31842517b3a.33.1796028464475;
        Mon, 30 Nov 2026 00:47:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 58/72] ttf-mplus: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:29 -0800
Message-ID: <20261130084643.1500716-59-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133495
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 80ac404d0c80 (2025-09-12) to 5642d9fba3ef (2026-11-28), 45=
6 commits.

Upstream reorganized the repository: fonts are now built per family
into fonts/<family>/{ttf,otf,variable}, the files use the MPLUS prefix
instead of Mplus, and new families were added: M PLUS 3 (Japanese),
M PLUS U, M PLUS 1 Code LIG and M PLUS Code LIG Latin (with ligatures).
The set grows from 43 to 86 TTF files.

Install the static and variable TTF files from every family directory.
The split package names are lowercased, so the existing ones keep their
names (for example ttf-mplus1-regular).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb b/meta-oe/=
recipes-graphics/ttf-fonts/ttf-mplus_git.bb
index 9d2c802ac8..8ef3469c37 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
@@ -6,7 +6,7 @@ LICENSE =3D "OFL-1.1"
 LIC_FILES_CHKSUM =3D "file://OFL.txt;md5=3Dee870a4a7cee012360178b2f8bccb72=
5"
=20
 SRC_URI =3D "git://github.com/coz-m/MPLUS_FONTS.git;protocol=3Dhttps;branc=
h=3Dmaster"
-SRCREV =3D "80ac404d0c80442781b6f4c6119a8c9e71770806"
+SRCREV =3D "5642d9fba3ef130fae48bd6e979985af725f1d2f"
=20
 # Upstream publishes no tags or GitHub releases, so track new commits inst=
ead.
 UPSTREAM_CHECK_COMMITS =3D "1"
@@ -21,8 +21,7 @@ python split_ttf_mplus_packages() {
=20
 do_install() {
     install -d ${D}${datadir}/fonts/ttf-mplus
-    cd fonts/ttf
-    for f in *.ttf; do
-        install -m 0644 $f ${D}${datadir}/fonts/ttf-mplus/"$(echo "$f" | t=
r '[]' '_')"
+    for f in fonts/*/ttf/*.ttf fonts/*/variable/*.ttf; do
+        install -m 0644 $f ${D}${datadir}/fonts/ttf-mplus/"$(basename "$f"=
 | tr '[]' '_')"
     done
 }
