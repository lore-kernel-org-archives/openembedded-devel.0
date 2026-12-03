Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11604.1796296495300687274
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ztnkv9dO;
 spf=pass (domain: gmail.com, ip: 209.85.216.47, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso6198850a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296495; x=1796901295; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLiLPXV+yWu9uLdNLwfle6E4HKwe0dgOj9aA355cTWU=;
        b=Ztnkv9dOZ4uqUW4LJ1GAnnyS96IQwKtwF/w4gVK99u8rYtZEysqn1mLMgKnOmn29y6
         orj1oW4au9m5CuersT6tmOkul8RG0qmQAjDy/qacee9wjDg657nFZkDOuslJoK/Q22yp
         bYa/qkgfxHg0RhwSeTCBgN+5Krj1YjXhyOkn8rQPya6T7WXyZYAZyCmTSWbHWXA5c3tF
         bfj0R2ZGc8W7rgDVQfuad3GRUldaic0SgqYWzQsDUQu4OYeIa5IWSnhnZqVOPb4pa2l7
         bRxSw8aXB5KBqWQ+Y7GOoHEfMZaq5LAQUTxQdDxNyCmmVT3CrjBn8bMDhixPqv5F5XZp
         6/CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296495; x=1796901295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eLiLPXV+yWu9uLdNLwfle6E4HKwe0dgOj9aA355cTWU=;
        b=CFTu1t06+WXpfpwWp+MdgtaI8MnCCIh8bSp7xapWM5BSqoXy759ORrLLyqYEleXYWB
         mAmuT+wv9w3vt3UZD8t5f5iLftpX3Jps+eN783Yj3sM3p9veCCovwBWOM6cbqdMKk46F
         0KJbzQd1P43RKF9P/Ys+E/xIFI7vfVPOF066zXHv0DCJxDvmLpbv4Hq8J1/hISTXLwkE
         CMxR6HY0Bcv9EEs6ITbJO7n1Sx+Hy+5MZoxQVjIgWBp4koh8ZpGz3AGSAapdv5UBsqvA
         WWsRx+4P9epsuqKXSTLOnzD4XlMIgn1dLlMofIbjft3K37pfN/xDfeF/QOtZXfTbhaYQ
         AwVQ==
X-Gm-Message-State: APuU4Z8virEu4HuRUm1A5CUDoIN3Irae2viBMvr5XGn16kDer18hi073
	SpB8pBoAiDYGSFPeb+qCBZbenvkUkTj+EejKlfDCVHZZOQ4rLoBefmJLqgwwD3gM
X-Gm-Gg: AZFdTZebjSrWoclCPiAFAJuH84nXHsA9AWk7NUgQSHdeBXcgwJDkxlILJ54wbFN58OX
	GM6nD9sOikzdjrTMa4lgitO9FdLNlkNbWwuY7Od6vXLWoNGE+L6QHo29tpt7Q3Ps6YtEFCFonBy
	il461/Nhcsz1SE+AA4s+MwXJD7dXpP30Ew/3EsntQUIGArkV3b19YYMOlJGQnerAurGdUX/RgJF
	6rqyYCqOW8tmjaZezn/ibVk1iNMLZ4TlK3D9uUj/nPup2xt5yh7HUnvWN5+rTSBIHCDfKqD2kRO
	F/bJk9BX9bRyen79VsLzEl0qScHKtC5gk1JWcDrUepUrtA/0Y6Ww9iCfgJz8GYmSZQemluFep5g
	K5M/TRSTvieKEtTyyPB2IDapnTzNj9SrYag4RTxFKg1bVXZAqC+FpjGn2TlUIky3UTZGdfMm06i
	9iaeZrumY7T2CHQzqxpAjov4/bhqLtX53SSnfCV1A2duwaZSN1lJ8xFNlHytDNceFjKoaDexi8E
	tmBT92JoGWbUBx6bTEQLSWtoLvLmDE2VCYKZAlNdkrfwqoFkOI5/wfo1vGfZB0wKG1uskQZOAkU
	P5IyFNdAFX1o2kZWWr7FZFv33eDOivFYZzyXozK9SKvdLuo3aj6HxlH1VELyElrmX3L2Q+jIW5Q
	yvu+naC34mRPV9AZNzzOStPNWABbfaNFYCkkQH6BO1ac=
X-Received: by 2002:a17:90b:5907:b0:3b5:29e:11b4 with SMTP id 98e67ed59e1d1-3b5029e1464mr25746731a91.44.1796296494585;
        Thu, 03 Dec 2026 03:14:54 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:54 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Markus Volk <f_l_k@t-online.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 12/95] papers: upgrade 51.0 -> 51.1
Date: Fri,  4 Dec 2026 00:12:43 +1300
Message-ID: <20261203111406.4182597-12-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133902
Content-Type: text/plain; charset="utf-8"

From: Markus Volk <f_l_k@t-online.de>

The 51.x releases are tagged on the gnome-51 branch, main has moved on
to the next series; fetch from the stable branch.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 612e063f205c8f391890e2fff52017e14e1d47bd)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-gnome/papers/{papers_51.0.bb => papers_51.1.bb}   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-gnome/recipes-gnome/papers/{papers_51.0.bb => papers_51.1.bb} (96%)

diff --git a/meta-gnome/recipes-gnome/papers/papers_51.0.bb b/meta-gnome/recipes-gnome/papers/papers_51.1.bb
similarity index 96%
rename from meta-gnome/recipes-gnome/papers/papers_51.0.bb
rename to meta-gnome/recipes-gnome/papers/papers_51.1.bb
index 124fd68d09..9065acafff 100644
--- a/meta-gnome/recipes-gnome/papers/papers_51.0.bb
+++ b/meta-gnome/recipes-gnome/papers/papers_51.1.bb
@@ -15,10 +15,10 @@ GTKIC_VERSION = "4"
 GIR_MESON_ENABLE_FLAG = "enabled"
 GIR_MESON_DISABLE_FLAG = "disabled"
 
-SRC_URI = "git://gitlab.gnome.org/GNOME/papers.git;protocol=https;branch=main;tag=${PV} \
+SRC_URI = "git://gitlab.gnome.org/GNOME/papers.git;protocol=https;branch=gnome-51;tag=${PV} \
            file://0001-meson-Support-cross-compilation-via-a-rust_target-cr.patch \
            "
-SRCREV = "6ca6e7ec685343cd4664f6253ab0f42d31e51bb3"
+SRCREV = "2c3976fb832605e2a6165dd6dacc4412cb5dfa3e"
 
 UPSTREAM_CHECK_URI = "https://gitlab.gnome.org/GNOME/papers/-/tags"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
