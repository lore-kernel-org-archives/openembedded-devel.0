Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39008.1798270088895536072
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=byF4YY9W;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so3421081c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270088; x=1798874888; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gTFLRC8RMU0OYQ9OXj3uWdlgAKYq+U8ugYByhrA90EI=;
        b=byF4YY9WO6WzOVzeZlxtl1Hh93Bi8LqsDfue3R/e3F73INvgYPjRwqhUhz1Sv9fhff
         KIwIZOHsOsQ0EQVD+vKc75O+iRLUq1zEdHpAiH/dK6EnvK++Cl1NYgSxuUg/3qkSssYx
         orK54ms0A/isL+MTdesT7mUpUt1NCYMbzC8uZ1/ssLAeU7d9bByCIE8UsreaOzWhRmsa
         Vw6pRYWFnfVtXinpjtd0l48hh3q80KTZ67AJZKBkDUtCSCfhUuGH8j+FVwgKAYOVUFRT
         mpPvZWnC1hFpPJ2IQzcN4fNqlFviJyfZcdFJuHN9fBdQpwUTdAR8V2AJPda7n92oREOn
         MlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270088; x=1798874888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gTFLRC8RMU0OYQ9OXj3uWdlgAKYq+U8ugYByhrA90EI=;
        b=NIIGYwRkYpp5szWLEBPUfepl5JV2lq2QG6CWTx7jgJlV+6o3OvBJiscDzOSw50zBPB
         xfjRJ77TyG2uG/msS+uwYZSoSalBWDcQFfYHitpLtzIYPJmrpfaLERekwzNYOcQGSdna
         wqcYRe48Tm0idSIxy6yC6HNi+BJXonIccZuqBdjRZK4NwahJtKxTKa3QxWh4kVyJ8d/B
         L/fajljFVpFQnq9i6odRNSop48NpwDBbbUUyrat8k5J8g8UjqppENdAb9FbnXp1Qj2PI
         1eIjnlvewWlOXzSmNAPmYVDq4h4uVCXhj8EVAxdDRo9bdK5bsnDZnHso5JiSPNP1mhP/
         Lw6Q==
X-Gm-Message-State: AB4q+uHSYieHZE41OpRP9UN3ztg1lrZKYeX6TVhRp1CXRX//tauAkgOP
	nfu4qoiJsB0mKgD1CBzUwH/mkUK9npjCQ3rz43FZJ0c5aa8lljkqh2FbzFlBX6jIT44=
X-Gm-Gg: AZFdTZe5kgNPJ2Dh2oU1RHjnV3raLd3kxJ93eNk8Ru+cy8ba1dK7psMqT0umkmnwtAL
	J0+t8O/ruknAJwSARJPddC1gZXTrfzWgq6l6c6ycYBjooafgw4xNfW5/UuzFbVG4bQwegxudoAY
	VPV33eUrpZxLnf/vvrC8MjbdbdMoS2YK4B40XMli6HoLN1CeYLGgfjORcao+BlJ0EAjgbFcfw+k
	5rMcjbuvdgMsg3976nv030D1OxX/WenOZdVKxcU6DyERNEEtWM7IQeoK38P0+DQEci6CccUCaHm
	QUUXYgU3ek5TFdrEzG4fpCnA+oZkm3leKfr46gKOMin+TokO4U5R5eYLbSjw5UpCP5mxQqsMxd8
	IBkGxHdWDidi4UgJYIV2i5GQ3HzU+IC+AeCXGBKlnwBrBnyUyXL0q3GbIGrvl1OAP/Lgo8DbiQB
	1QxT+/yqxsPZqR2snxcHdN4AetdCcyJa1/MI2Qro6eruKBVBml9L9PlCwmoFkR6WooNmRgqGlwK
	GBa9g/cQVNoL3Tyamm84uWdK1IkCctwK1XA6gHbpuyXa8qKo89mXyfJNuAL2J8s1ZValjE6w/nb
	WqlucRIsD1MeSLxdPieEUqpXskT7zmCrsvnvXp8mt/VTgDS9uYUCigFwKpjlktk3vCi2mZfaKZF
	AHfJPpdTL3B+rO/q+qrjL5/CJaLx6V/RAd/UhHpzHPRARzUFPFEIHavYYMg+sqncl/HEU3ct9zS
	Qm9GwKfuaRVZFzTZGcYtiODwhEJXTmw2RsqbBMTF6OleWqhN2N0+06uUJe3f6Rc/TpnEU5O/npe
	3pblIWR8J1J87tbIIznq0l7KlmVrtiYLhsQ0AXnCQ/xFsYpVFEGVuxQrYa1JKKQco6YFmWBUjJy
	tubHspwPUEM/W+MDfN4kb6DjRg==
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr20306604eec.8.1798270088243;
        Fri, 25 Dec 2026 23:28:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 07/22] python3-jdatetime: Add the fa_IR locale for the ptests
Date: Fri, 25 Dec 2026 23:27:44 -0800
Message-ID: <20261226072759.648047-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135064
Content-Type: text/plain; charset="utf-8"

The locale tests need fa_IR, which is a separate package on glibc.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
index 844af5225c..ac2abf0f15 100644
--- a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
@@ -34,3 +34,5 @@ do_install_ptest() {
     install -d ${D}${PTEST_PATH}/tests
     cp -rf ${S}/tests/* ${D}${PTEST_PATH}/tests/
 }
+
+RDEPENDS:${PN}-ptest:append:libc-glibc = " locale-base-fa-ir"
