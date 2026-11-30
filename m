Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28542.1796028429825631405
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Oqkx9gEj;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b6b22be970so3759054b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028429; x=1796633229; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ws3eyPqI22KatthX9gsLgMU9wpHikfVjcmNt6GE+PqI=;
        b=Oqkx9gEjvE8LKjK9aKRmOpNB16F1K5O2sfUn3FO9Rw76fCF07YfSx46RRS82POmfhO
         wpOIG8MCU2JuWTKt3rKFQhYzAxjr0R6TaM5UuC0SwB2qi2l8aLL34Bp/xcDAZkErl9cn
         Fyk4LSGDGbvoBr3uyJzN3YDJR2KZpASXWIUTGzu4DfCb/vOttsTYcLyQMeESlcKb0u1n
         Aih6U2F1Qw3ktyExcyxsTbCvIGR+91VOmrLmi/Ie9Gf4OaVys9bAZCtRmLHvQIqC61Sa
         6iMxqw6mL03kzPV76MyZaN4QHfBTga5Uv6H57rPF+BDZA/aT6TT71bTjvdCN/RB33F66
         vINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028429; x=1796633229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ws3eyPqI22KatthX9gsLgMU9wpHikfVjcmNt6GE+PqI=;
        b=lOUfbraI0XQOlk83maNPGYkdv0lm1lKD0DNnTFcD1/IsrQiyYOBJDapQEG9rjQb4jJ
         vf71cTghyNYuu9Pt1pUxXBFuZ51R48lKclftF3fDrIIYvLiAGYuRm/MAJQfR+BUZ4KEy
         Jzu1oUvXYwebMpzuESjaZwVtYtBZAs952tywHudz1X5vUftcq91Pkc8BRdFCbbSQODUv
         VFU9bHbPjRjv56MaXTH9Ju1xWXEaF2UcEhN9RhGCr16zixDu6w7nzNBRSiq+JGKKaLxb
         A/hiWwyzVc/eza67ElEEWMHROq68slBmAXru7q5wO9b/C/k42q44gFNVW/IabnUmcYdT
         l8Yg==
X-Gm-Message-State: APuU4Z9enHsDjCjNrSYcwUVqhBqEJlyfwNYKZ2GGBkWvKvONQTrpc3/u
	9xPQDoUAI2qkc1yZdIWWL0UMgFtzrGTfoW8GVACM6m3mHjil/7EcD+Ffa0/3P7WE
X-Gm-Gg: AZFdTZdP/UO2mntCWSjIQVZ6+SRTTN7zfdOUkUM0UiT9Wmt/nMLmj/awnDaR3+6FlIe
	Ibb1N2vsggEmmYdN9utah3QpdaSHrbZiGAvPYPFZ433ndqwaSyzssQpeXkyNwmunQrl9+HD/PS6
	JedEObuVhTGdnhzV/sMzTLobxE8z1aG1vbMeyHEynvAxK5dQnjV2UTotOO7Ks0UVEU99QqqTUoC
	91W5Yl+pRTmjXbDPpuQDHeMiZNTQiVafc2hG0eAo7PwIHi6t6hZDEb9UHE4jc5fIODYfu+IVKPb
	RCe/4dFlVhwFsyaDw8SNTWEEfG4ne0BOcOfn6Owmq76I4z6JUviUVFq672fNNlq1/Ayiqd2R2WN
	JMnfXm/GskHYYCIASwuGSPXrPigeQfe/vqlKLESIoUiUFg7o8J0nUspJGHcCjk4llxmY8td/zdS
	r3zHQjyL+Lza/6DYqFrrVI3Axe46YLNK2D32rlGRp30FKPM22r7V0QsyKgENWBVLRvgY97itZ+x
	8QdSXzpXVIcZA6IBXylFdcNUpUl+YNvceoEJcfhP+25liwnOOHZD9gcg4XvPHxQcumMPYmY2HyM
	Km3xt0x9UeUro4heyH7/8IYxe7g0UlxnhY0xBtRUdk8t73upDvUseeJ+nesVx4IGeVSfMDZkRTn
	TKX/jVcswS6BcKqgi3FoMMkOVp4Davc6TVY5oi+qrdBMmhN+veHt33zYKlr7CYqLNaBXnsEG/gz
	tTFjgaM6FBiYyReh07leeLc/xyDWZI/tXmUmLPqGTrUjSLQU0a0LzpZbLoMPBfquE9SaKKeDtX2
	Nst8IdzaOnIeZMKJCjpG7kzKDtKykFLwgKY5s3Yv4WJcp5UMBjP04OOqTuT2hqHjUNs9gtA+wuQ
	qtkh
X-Received: by 2002:a05:6a00:3687:b0:8ba:f51a:1bc1 with SMTP id d2e1a72fcca58-8c87c38be55mr29051962b3a.24.1796028429236;
        Mon, 30 Nov 2026 00:47:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 23/72] ace-cloud-editor: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:54 -0800
Message-ID: <20261130084643.1500716-24-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133460
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 812e2c56aed2 (2017-07-02) to c9ea63c0a0a4 (2026-10-21), 16=
8 commits.

Picks up the ace 1.45.2 package builds (the old SRCREV was the 2017 build),
with all the editor modes, themes and fixes released since.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.=
bb b/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
index aeef828136..81d690e289 100644
--- a/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
+++ b/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D794d11c5219c59c9=
efa2487c2b4066b2"
 SRC_URI =3D "git://github.com/ajaxorg/ace-builds.git;protocol=3Dhttps;bran=
ch=3Dmaster"
=20
 PV =3D "02.07.17+git"
-SRCREV =3D "812e2c56aed246931a667f16c28b096e34597016"
+SRCREV =3D "c9ea63c0a0a436fbb477c918d6736644f77cab9f"
=20
 # Upstream tags are v<major>.<minor>.<micro> (currently v1.44.0), which ca=
nnot be
 # compared with this recipe's zero-padded date-like PV, so track commits i=
nstead.
