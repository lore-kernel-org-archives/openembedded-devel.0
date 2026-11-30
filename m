Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28563.1796028460442974147
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZLS21kAx;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6368897a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028460; x=1796633260; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t9Qhw42PegprpOX/EqMYfKXK6WJtre5Op8Xhmwe84zQ=;
        b=ZLS21kAxVR/Ynp6f6K1+BncyFccaJ2eib+MgQ/A1eKEuvkspAKpcCbdkeupq1vzggc
         XxDjSwPb2Y5kXMI/tWvXYZ4p9PxBMAc0+4y+6dXWEcU/HoAVrf7CjJ5CKZTdF06rYf1G
         sPprLqYyH0yvFWZnOluxpOqW/UG7476MGw1DQoZMvVitG0/SKt1zKUvP5OA0DpZr36bW
         fUIs99fU4QRMfvZzJ9Mk5rI5aLPOhzwUhFF4CkmBkfItX3FFnWpRMlp1wG11VH4brbnf
         dY/RWRiMFEIBJAam6TL1WC+F1YgQs4Jb4YibJ7GTHStpkXV62dKdJ/zQK5e0eEUqoLy+
         5k/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028460; x=1796633260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9Qhw42PegprpOX/EqMYfKXK6WJtre5Op8Xhmwe84zQ=;
        b=NpatHqC8ihiWxeCADRrMVDEd4fofmYf/NpFqwXc8eSve4hfnD9KQa/hnl57N/gqESH
         M4Bx/mjpZcNf1Bs86ZGqKY67bC5zjbtKju4T/D/h98VuHuXumbdDE7goC+lOJqzPz0ry
         1a5DP9d2HEpthbg8XHKFKi93BXi7CdEEiQRE8epDM2aCUdcXOQIsjral5AWb9EOEc3Bb
         Y8qscgy1lYeFZ7pLbPAZRsuQ7ReNiDgNzSzCkQ7LfmwTjmryncNzyAQQ8pSh2XqGL6zU
         a3cn/8qVx6fDT56JE2/h6ThJeLn8N/cCUQi4SMZbCM99AoIu7TCW6yK/YLgkCq2+J0Wu
         07fA==
X-Gm-Message-State: APuU4Z+RCkCcQNin26OO57XvJJC/cebqvScl9fv1QGH1bhhwSHo+PoLO
	W7wdqVhHVt36I0MhWfb01pAL4bFtlieuqoqmW5imhN37VwjQZ1P38u7VvG/RkQVz
X-Gm-Gg: AZFdTZegh2Q6u4K4DT9q06IEJ0SABXPxyqGX/49BwBh+ikdCze8o+0SZrm5sugVQMzZ
	iTWJjW1DjHARtWXvF3cE/gdxFiBKbPtdRK4wwzqAxFtvl4KuuwXr9ozJM+8S2tRQXXiRHkIYA9g
	1wFKQlyG3j5K6kdqO2fYanQxSP+cfFZOQCUne9b3debHru3YrN5cd2Sf1aqBF3wwbgNLscCi9wx
	HLiqv8m1sZq0U5MuLT27IcfWAMBsqJ4YHSIutubU/FuKiE5Rl7gAgifiOR7J+A4/TiMt7yjZxYJ
	5mNGLzw6GBWM++rKCXsAlDIGxzP31F+lqUg6rNYxSNt4ZBMeHjMM0GqasuTU24o1y3CJfNkAMwl
	3OUW5Mg3ZVmnTroOH4GW4CDZBA81KsKqLO5z65PuqnAKCSyTAesQXFaH7vSxiiWSO1+1PR+fZzZ
	exVUpu5Z3ivVeA5uUW2v+V8u0w+Vm00HZ5dpn7IE2V6gIswAp7V6yOM7gBt6FeSAdePK63TYCt+
	+/qlFm9KNIQS3UPCDf6SS4xjz+c1c0NNQm/ncVzvoHjv966ytGcCorhJy2Nf7vj9BZTa6u4tf1z
	CdZp85cUbranLtK1DsYeDk/efW1O3k62htW/+PfaVOyPlTpXXXANThWu6kM2rkbAaxZhfUmus6Z
	6dutPVt+QHOD8sc/uCZckWpDFfP6mVSAfjaLCoMyYSTgzN9S3DT0h2Exuv2EHKf14fmx/vkQk4T
	4yoEE/lzhQ2WW/E/lV6nSOegyoOqjz4dUEqTV7vAtyHX806y2qLZsD48KwTHEuN4JaRUrM2Y6mC
	Zb8GA7lEQEUC20VpK/JOdIg33qRYZJjgiMq0yFa5dEHCYHnIY9GeKxUUTbkVzxNBlgNB/ul5TFy
	MpuL
X-Received: by 2002:a05:6a20:244c:b0:3e2:acd2:b94 with SMTP id adf61e73a8af0-4014b564579mr38769905637.35.1796028459822;
        Mon, 30 Nov 2026 00:47:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 53/72] libbacktrace: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:24 -0800
Message-ID: <20261130084643.1500716-54-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133490
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 9ae4f4ae4481 (2023-08-03) to 0b9b49cf4a2c (2026-09-03), 59=
 commits.

Syncs with GCC's libbacktrace: zstd decompression fixes (multiple
frames, window size, blocks without sequences), discriminator and
decl_lineno support with MOREDATA, new Mach-O DWARF sections, overlapping
address range handling and undefined-shift fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb b/me=
ta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
index 6ca8569bc5..be351f474d 100644
--- a/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
+++ b/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
@@ -11,7 +11,7 @@ DEPENDS +=3D "libunwind"
 SRC_URI =3D "git://github.com/ianlancetaylor/libbacktrace;protocol=3Dhttps=
;branch=3Dmaster"
=20
 PV =3D "1.0+git"
-SRCREV =3D "9ae4f4ae4481b1e69d38ed810980d33103544613"
+SRCREV =3D "0b9b49cf4a2c9229fc052d6716e1528b2f23e91a"
=20
 # The current PV is not a git tag but a README content
 UPSTREAM_CHECK_COMMITS =3D "1"
