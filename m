Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28735.1796028446393742312
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=grNwSyUm;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4843643b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028446; x=1796633246; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8lO5BDStzz/ZMcPLWcHnIIYsk5PXpPb+ZVX5qRzpLQI=;
        b=grNwSyUm7oMwnJqF2z9sqwk9jFYpZqOjzv3qaPgO1vBX6fxjWGBmNilnTVawrY18kV
         U0hLXP6b67rd0/N673kJWk7R9MvRwqB0yrJrM9NtIngp7XVZIf2Fuuv9WfQMKp5s3KiQ
         XSTG1pQxlwS/j3gtoLsXh0oBFUpt7jz8yOBlN6xtfLcSJGpsoWwiSX0vZlTPIl84YwCJ
         KvotHIROIugyJ6h8s7N5jKLiW00YuWJF/WY9FJ8RlcuMs6/s0bUA9s0nnFM8K16k8RK1
         H97ADztf1SFyoBfe3tg2WmQv7g1v6KPYgZBr5gVEpjhm+RBktvVDVdBcK6kPl8q/ReKb
         1ixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028446; x=1796633246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8lO5BDStzz/ZMcPLWcHnIIYsk5PXpPb+ZVX5qRzpLQI=;
        b=gxiMEcpJxhJUhqy0fBZEi2tUp1S04hK0VE//lRtOyRXmHo9ofLMs4UDNp1vONFACTn
         NVqhY4sKPEvxXAfnT9MeNHDyHqZt6E4QVVbKYjtucNF8fzDrpu9nmTYjNot0paxVkKJb
         4pUjLPYYWd3VM40+2gszmKJ9FAwmMz8xaU3rueRPia7KsRaCDLjQLTgdTjJb22vG0Cne
         Fl8OCYpUZtNViM6sFBdWmfMtey0A9ARKkx27BB1ewsoxPprYeOgF2YsaNl7Tc6BFYvuk
         hWBUMLdwZOG3hfEdDNL3YRRXJ0/ACB8iwvtV05dx7nO4r/RpdLffCpKtjmRc+F0uewNC
         FuZA==
X-Gm-Message-State: APuU4Z9AZBhLsOdjKp4IikBe+QOJcYtEvfBXEWOrLcnaOy1x40/jCLLB
	Q8pvbxfzObrHQF+PHL8TedZgqEmADxNtyOl7xIxtbK6yhquGsrkyfgBPnRiIaUX0
X-Gm-Gg: AZFdTZd65WFU3WD2DpoeXgi8QD5u4VkYzBkxJrAUz6gATUm4/haU6GAoTMW8IRp7f9Z
	FmutgpyP/IXAzt+VSryB+0kuNHSDCEPlzU5xY6nwQK/5ZOdxC5OMI8hOFmyDSavSotCKpfF/U0u
	6sqVH+DCMw7V9ULTrY7YuHB5/mNHoE76eHl0NaHhiLgIuOxClrqkXOwJYvNVJrbl1Pt0Bztfva/
	OQk5hTrgRAmDPVezESRBYNmbeJg8gw/PQ55eWEovNmEk6oH2U17a6HZREr6pUUzlTYGMgDvsjZl
	JPzetBQ1Tt6lMwLXWDvq0cnWUzXfiz5nMKHy4i8VEPAvqXxipR+T1fHdnGwbe1YL4oP57UBoF7m
	sv5oHfLo35QbOHxF3gf2hZs+aK/nMGEo8LiPePX+qJNEWH4CgWAcTOqkedW3aUetJlui3TEiwLw
	qZppKpPYhGRhL2px9CZd5vCvHJUt9QfEMq9cgjOJuBeW1rIgZHnWtzKhHQiAm/EcNufwChj9xlH
	JByP18hG899+ddLFh5auivxyamEnUnk6kIY8glqb8dDLa28rhaTy7vazEPRsQ/5VOkJgBRrHDMQ
	tj/TBqaZOX7z9fWzHdyeGknab9NcR7ysPcbynNLVPmKDudv/0MIW+/bbfArO8I5ncjSoYBx7W5o
	moNw9oxlVGBy1FsTGeEWLsiynJ3sz29oo/1g1b9jYqKn1OnDBA4b1NRECa3BJvps00RiQDPnzN3
	jrwW1ar0qv/kcHa776829BB3PFjIlTg0iZxcFrj4Nmx8tX0yyWKaCi32xgnZQ6ECSPephrEBjwe
	KKuLS7HFb1b2ovBjajBybI2hvDAiOWYtLeJ+TbP9rydaUFbPtTGp/F314NvTLXSMiGZO0FfUbOe
	Y13Z
X-Received: by 2002:a05:6a21:4cc1:b0:3e0:dbf5:59f1 with SMTP id adf61e73a8af0-4014e6565eemr31746662637.91.1796028445738;
        Mon, 30 Nov 2026 00:47:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 38/72] socketcand: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:09 -0800
Message-ID: <20261130084643.1500716-39-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133475
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 998b0394d028 (2025-05-21) to 343fad6ff62f (2026-11-20), 7 =
commits.

Adds CAN FD support in raw mode (fdframe and fdsend commands) and
reduces global state.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/socketcan/socketcand_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-extended/socketcan/socketcand_git.bb b/meta-oe=
/recipes-extended/socketcan/socketcand_git.bb
index 892f460dc1..87deffa9e9 100644
--- a/meta-oe/recipes-extended/socketcan/socketcand_git.bb
+++ b/meta-oe/recipes-extended/socketcan/socketcand_git.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D " \
 "
=20
 SRC_URI =3D "git://github.com/linux-can/socketcand;branch=3Dmaster;protoco=
l=3Dhttps"
-SRCREV =3D "998b0394d028e791aa97d549bfc686b4fbadf5ee"
+SRCREV =3D "343fad6ff62fb3dd1275c4e33a08dc382c987020"
 UPSTREAM_CHECK_COMMITS =3D "1"
=20
 inherit meson pkgconfig
