Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47401.1797848291642907054
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=B/h5uvSL;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so754808a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848291; x=1798453091; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfkUskTIsz67sOiI+pURtY/NTlOu/JdhusaZdCxHO0w=;
        b=B/h5uvSLGsf1agHLPSFm2qczD+a/xGLflg02+ZKguGjV+RKPW76dHyzoe9FLE+918Q
         xJvyziA0JmGdQ3YNLVBar2pj14aLgch2b9AukNMismS0fYyoS/n2cnkrBhKw/ESfqYqa
         2wuBdXsy8xiu6ZfUQvXdIru0BKQ7VhxNG9D7YsMg/pJnzNS/NgEfdP7Yj984LcXinJQA
         rjyo41APbnaZFGZ78VXQkEy4EodhszxmbrVGHsCIGbS/RVlYK8KFVEYhtBB3k03/5aA+
         0sZNicau69rtE2l0N1TWw5O9XO8exqR2yay9JeIdBQtVwKyyzdeq48ToFbZwNPwkMQP7
         rXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848291; x=1798453091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfkUskTIsz67sOiI+pURtY/NTlOu/JdhusaZdCxHO0w=;
        b=qQiMlX3ericREFmmZnaKrwZo5sRYNPjrCCvgcN8/xzA4wOELNYEGFHSETHNVWmhKi3
         +Cpz3pijfWN2jDoDLwf7ShEXMd9y/dsWXaCksMAhMuseGlMIEmFEeHyPYuk6NM2iZRaT
         YINAD8as7yBWFABoJjsnbBWqEJ/wGHAkWz3fgQihdNZKUcrs82MwRZvglAkhB2w1puDD
         DNs0i9p4i4KV63fn9BS8/lGSZeWIsuy999I2XKf92J04iVmzvyiw5Zi0C8sQMHnKH9M8
         uQV4savjuQbCBSJzaXZRRsqjDcEqZm3pcZyfdm9qWXk2IZ75MwVQ5CrZDuWVA/9VHJNC
         uSpw==
X-Gm-Message-State: AB4q+uHHhUhvutJZPSKBfkMF6xNlHYBHVb0PJg7t4bkdbKmAEq2NPkuC
	67dr2lNbR8TPYvq3FF//7QK0UJxBhQD31b0Be9llzT0RYuOOLLDgN9Wl6P9Hyg==
X-Gm-Gg: AZFdTZeyi5LEUwYoBmUvyuKOWypBqcjm2I7z1+JUvBx51J6dbdh8MrpreeDSWDUc4CT
	ZszHX2M0hYGf+MZvVk/UNPZZFGA2Zn6TwC92bPLsVQ02TmpQvOh7W1YDib2h7CMakuF6+E/lSYU
	XQ5Ffqj9ZmuBGVyMg10NzsGWBKxFpHobAU7bpUBwo+9B8sC8cLekUxFAsyooY4QkuAQpM9uA3YB
	xVo1T6Cq38o6hyInAzU/U3y0YWOQ4bU7Nprmx5O24xZf+x0CX4YZu5nXvaIsj0XXE9YtwUkAT4w
	pDKBGg11p/1MOnQvhnw5gh5uc8eFpkB0WzezZ9p63nKtGoy5+EUV8vIR8kHqHXVPGnxQCAJo5je
	i29Cry1RsSGcCPAuHEstHwmrwHdULW8mZTR2DJGM+kLaj1Ufi1XkUfMItFJMXof9R+5DF9/LYbp
	6KNL6FRzAmWpG//Z+vgDKRRoa9glnou4jgsY7miRbdEpwRYpEmYwM2koft5xe9BAj4AzP9zHtu2
	BoBmutYPkvUzy/NAPcdHQAdFZxu9DvpgJHl8WEQcPoRix958WqzhuF7T+Wkh4+PCxZEaxHwTWdT
	tQX22pwccwq70mT+j8QvJRlKNNM6BpndDCfJvg1AMOK5jwRhI+xIzbprnFixo4Y4QwLjFu9bvvy
	CDL13en15CN6zRkiKfKaj4BCrbJPuFcoSieIjCKC746eD
X-Received: by 2002:a05:6a20:7f92:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-42c3d6a65d0mr4853436637.12.1797848290966;
        Mon, 21 Dec 2026 02:18:10 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:10 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 10/25] krb5: Fix package name in admin-server RDEPENDS
Date: Mon, 21 Dec 2026 23:17:20 +1300
Message-ID: <20261221101736.2032361-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134741
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The package is ${PN}-admin-server, ${PN}-kadmin-server does not exist,
so the dependency on ${PN}-kdc was never added.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit afd077975869f3335b47ed84038fb57e2f2d3837)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb b/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb
index 8fa9ac0859..1a13f1e85a 100644
--- a/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb
+++ b/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb
@@ -176,7 +176,7 @@ FILES:libkrb5 = "${libdir}/libkrb5${SOLIBS} \
 FILES:libkrb5support = "${libdir}/libkrb5support${SOLIBS}"
 FILES:libverto = "${libdir}/libverto${SOLIBS}"
 
-RDEPENDS:${PN}-kadmin-server = "${PN}-kdc"
+RDEPENDS:${PN}-admin-server = "${PN}-kdc"
 RDEPENDS:${PN}-kpropd = "${PN}-kdc"
 
 INITSCRIPT_PACKAGES = "${PN}-admin-server ${PN}-kdc"
