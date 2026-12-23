Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4067.1797999974782542256
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F1jrefkU;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7470ce351so14112255ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999974; x=1798604774; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YG8/kym/O4BaeWmv21bcpIlSCzs+isaXiPXouLawPA=;
        b=F1jrefkUKkWfW54F4q5lu0BIA51Sk2QtnV8cSe/gV5SI67ZLKpnIHoPVD2JV/JLoRA
         WKGNBUjZ9epEK3BUeyZ6MKegspNhZTMT9VYyi5UyzwYVnu8CzyLaAsHv6vhsBzx+JLnX
         DyI/l4n/SEBGLARj8M/DKrFpCqk+D4IsBZQTar/xen4CayWqp0eiTuiZ2UgPvdM7I5/6
         rXewxheVWzUwI9mq5qYiMlUKbPKZE/c1ZY1YRuqQc5dfpw++2iYGZ4j4LHSI35660eJp
         tTCNaSAHjFpMDcEPf6HssEQIHAlvFG4gC3Qx/N5H+956dnqXuujnlg6J/JytNh99aL4Y
         1c6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999974; x=1798604774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YG8/kym/O4BaeWmv21bcpIlSCzs+isaXiPXouLawPA=;
        b=2A/vB7C0duMY48ewZDFuoz8/bTHvc45nCP/RIQa4K+hA/6uBx8Jnf3zi8wfOhx3cnZ
         8paUQsCu5rHQB7BNelyM0ZEvzjXVR9aDso3xCKyLlyeqhZfMf8/NR0mM47RD3lKveaJ8
         cckT5z6mIj4dsUUNEVecHs1ngEsZC+Ntu9nJBtpZAlAhHhtY7bRMETvbbJqleIVYZI45
         7m/oxZSmWEx/4Nm+jiMTBDThykCRP43Ss9dTWj2Lg7mMSy5rR94zfx7i61cDMiLSWI4F
         CE7Atp55DpPEF6j6EgOMZFyUqiwgRb65tnKf7viS221gnEF/wya91z576+gt8L4FKB8W
         1rZg==
X-Gm-Message-State: AB4q+uFJybP3TiqHzhg3OWdLClsl4NeSzkNu4Z/zk6oOxCbbohzfkNXF
	3Dz8Wjc2NEuSHkVm1y/7V9uvMzrWnSfK0vppjYnBJn08s33Qh/+HWhUcVYme1w==
X-Gm-Gg: AZFdTZdWRjj0XwfrMtdzu6KIExd/Vsbtk2qDKJgB74GgznZ/VVI5Z2MkoU5tUgUOABw
	v2FfJxgiZvNLIAgqTXugtfvZuU+GILGSQM/YYThhIdgJIRHoSGE9YvDkb1nqetO6hpuMGzC9xEX
	p/HECbnpY0TAeg33g0vo74CRDS/SpDOzWoeizwQMrtupxgFD49LQGAf0O9dOwZqoOfWFpnuoC6n
	P3wx6xoReU2Em0HNIUrcepd5EZlvnlbVftq8pp6AynTHl3aZ6smrCdBenjIVL86n02fQ+X/BMzj
	3eanQbe4SVg76UWJbd2J/cUIut7n5CG2EMDyg9gQ8Um6Xp6AlP5PlodaWf1uWM+pKqO+A8LtQB2
	nTFt2C2fERAtnbqCzYVq7mN7vw15V3VpxDCtqkIY+npfuuQHO/gnlgCaWMV6aGBrM4RJsTbO7P3
	VrEiH57iQhvoex3WXKpOAqR6+mWH6UF9d9Twfhom4h/goU7mgd4eJPSsiBkWV5UfZfsfOoW4anW
	yQscKigdk0YEfD1rPGhaoX1wTBugrMm459OO6J3ck2B+XftBUo3DehIHDOputXldHUeCLIDALCK
	JzZKkL2NLbMi81RIMwGpRH0VONfuKEcc5Gxon+qaj9CKzU5hgoB5XfDk3KygNAIZKHsxbP/5ES/
	VA+JzgMxoafPrE6aw3Gp0KCN8DdGZeLRE2KkhYhoXlMLxBw==
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr45387655ad.50.1797999974133;
        Tue, 22 Dec 2026 20:26:14 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:13 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 9/10] libid3tag: ignore CVE-2026-145361
Date: Wed, 23 Dec 2026 17:25:43 +1300
Message-ID: <20261223042544.906635-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134941
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-145361

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb b/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
index 23487329fb..79d4cf3fe5 100644
--- a/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
+++ b/meta-oe/recipes-multimedia/libid3tag/libid3tag_0.15.1b.bb
@@ -24,3 +24,5 @@ SRC_URI[sha256sum] = "63da4f6e7997278f8a3fef4c6a372d342f705051d1eeb6a46a86b03610
 S = "${UNPACKDIR}/libid3tag-${PV}"
 
 inherit autotools pkgconfig
+
+CVE_STATUS[CVE-2026-145361] = "not-applicable-platform: Issue only applied on Windows"
