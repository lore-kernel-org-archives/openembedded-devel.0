Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28565.1796028462361009549
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hkJkzLdN;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso3791710b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028462; x=1796633262; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0LzSAdpdbpp7ZYYdn/QPLXAbq8gTi+FlHBV+bE3UmM=;
        b=hkJkzLdN209RFyjvvFoQc2Zx7HSBW5b39V1uthETRudugrS3gxCOUYW3hEfjuVnZEt
         YdW9EWEd00yt4fFWFWj830MC9vl7mAUwkyWMhmilLFHIkADmbBlt9C/+n5xIM7pD1T0y
         p9VR/vbdy8LjtiiNA9pbJEV4+Bh+Bcb0ksLscz/j44DieNExFaoQgHFnQi9OGNG8/Fmh
         4VoeEPIqAUjhG0KC+5LktC3wnHaTiU8dRtUvE0vnrlWN46Qy+FfI+a0AZiDgrbQ8E9nr
         DcVmP7KvSEDqYHpheXYMVOrEChbaZayhGThJGVvANFAc7uY1UPLoDYhHGATq5aqBCXUJ
         itIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028462; x=1796633262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0LzSAdpdbpp7ZYYdn/QPLXAbq8gTi+FlHBV+bE3UmM=;
        b=Pgms0ZST/OckbJK/2xTcbvL8JgEsSK7zTshGBwcnZ5S5HZggEc+xSTpmjLjGYMmzlT
         v5hymg/xDRsYO55vTc+GFnGNIw7qAmRIbP9qyIcxW0JxNpyq5O4oyalIjGuqWgoyvMHd
         4lswOVZtipz20gyK3WiJc9c07e+0jDvmIUPw0VYMtDIT/syPg8TTreidfNLpKiQKB2wm
         YKrpkuy0fTEc9bv2gl7txALELkwb4/phsCZ/hNPkn5MmK6lPINClXdGrGwJiszQPsBtw
         iIyYtfQl82aKTzn/t7zz85aIvhwBpMMmeJTbWUBxQxyo/fjjE+mTWeU7qG6L0ZtWHwed
         3tSA==
X-Gm-Message-State: APuU4Z/r3GpzbvUCfsvlfpsnyk+PEVqDm0bTVHfpOJ1WMy0kcQJ8OocA
	DVzim/rfjK6bnIXHe7rNcHQce4YoekmLpgFM3ccJysyutjbjtzvXWCwYLW8PP2O1
X-Gm-Gg: AZFdTZcQwUQGYp99TcC25h7zo062U9JnqM6oIHk08o/prcnwuXnM1qdQMt4Dt3TjNbU
	FT+tJNGn9m3unE+WHgxA99rtBMqGMFYrAo23EvvuiHVuyOKd1ujNY8qKMthy9acSZ65e1SiZbp4
	iCrg/OM7ZxBs/s+o+qkOFnYpDMpqHfrRJT03+5u+n58SJgeAkDiiDJVMubnnarx+kl6Hq77/QQf
	FXkJtwI1iU3Hy1D723SYwDyy5hYOnIHLhAwV+DVooKuN5u4ZN3FZ0YzoSHVMqroOE+Y1LFLc9fk
	mUNLmr5868FKppaArzMKrUQXJ776xg4J90ExnOV84wniAs5uEUifAE5twVrNYCmrLFWHKsmHMK+
	09Ndltc6e5H+rKFTdEo1Vq+xq5FfJnKcfNSROO8lJZtLe33DrOH0da/p57jsY3YWjKn1EgE9YXB
	hW4aDo3f+sL04L472k8l3TvOnycZVNSidxwO3l9jLfLGE9bxfG1ySFKc15kJc9zz/K925/8M70K
	YLeaP4hk0NWbpzVEHMJCCZJZDGS6Pd+kYmULoetIx7fEuyz0MTqWDMvifrBG1s9KL6TmO2wnV9f
	8iGKypWU14ES7P6ahT/lGIlTPEL5/YgFzFCY5cdizasn5ekE2y68NPCSBaaTHXjv2cLMVJ4IZXS
	gpJ6M6BNrCldITXSmmSWal1kmdbeV8Q69J0qTLJn5X9V/rDyIPRQLyUxIPN2YzeCd7I3x0sVkm+
	0qMxKzhQvMUc02PlHpijqIFYP7mpY9+H71fIBvUUyE8sRdmOJJyznWv/8RKy4IwOmAJSIDj8dyG
	EB7QLYSfmxf/ScciVjAfz+DlFlIZ3ILRawzjofXlNUxdeinuVQErFZpmnO8gT0wETBmKZECNmUE
	grH3
X-Received: by 2002:a05:6a00:1f05:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8c87c485923mr31519183b3a.32.1796028461723;
        Mon, 30 Nov 2026 00:47:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 55/72] luajit: Update to latest tip on v2.1
Date: Mon, 30 Nov 2026 00:46:26 -0800
Message-ID: <20261130084643.1500716-56-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133492
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 659a61693aa3 (2026-03-04) to b82d612fe6d4 (2026-11-28), 98=
 commits.

Bug fixes from the v2.1 branch: string.format %f precision, decimal
exponent parsing, FFI conversion, VLA unsinking and array initializer
overflow checks, safe-navigation parsing, x86/x64 and ARM64 code
generation fixes, and DynASM additions (x86 JECXZ/LOOP, ARM64 SIMD
LDR/STR).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/luajit/luajit_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/luajit/luajit_git.bb b/meta-oe/recipe=
s-devtools/luajit/luajit_git.bb
index 5a4bffb108..8c23b9b911 100644
--- a/meta-oe/recipes-devtools/luajit/luajit_git.bb
+++ b/meta-oe/recipes-devtools/luajit/luajit_git.bb
@@ -11,7 +11,7 @@ SRC_URI =3D "${FORK} \
            "
=20
 PV =3D "2.1"
-SRCREV =3D "659a61693aa3b87661864ad0f12eee14c865cd7f"
+SRCREV =3D "b82d612fe6d4d9901e63cb9fb9d7ddd201b03180"
 SRCREV:riscv64 =3D "2c509ee67e20772bce3a11ce8f53b6b14b4980bb"
=20
 # The v2.1 branch is rolling with no tags; track commits.
