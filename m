Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11784.1796296475233575884
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dntEQbTj;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b402824d07so9025776a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296475; x=1796901275; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZAmoKjoznqK7rBU8yG0XB4sN6gZJH8wBNrcZLDIAM0=;
        b=dntEQbTjNG5GM7VPSQ0WaIX63xhYHlhJoZIOxEKmwEKJHTKhqrboKT2d/rSEVvYjgP
         HTw8cvYwzQFscgaqOxo9fBAlR/fRwn6uZ0pY9X0zub/xp+rAlO39Igpf/6i9StHJUxgx
         rvV/c4N/+PRpErPO8JL2+E/8I6sQRpSr/lM1HxQbiNs+/oT73afWlPNi4+WcC4RO1XjR
         Be/vy0nTNGV4iaMjT5ut6xLU/S+F/deJfiwCCFi2SwVFTj96EYyAaczDQgkMAsR62FtA
         KZIbaHYaj+CsBKrvySFeWuiAVZQI/zRH0qenUpSIpRl6B2xr0WpCk83mRCFO7Yk3+H1B
         VomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296475; x=1796901275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZAmoKjoznqK7rBU8yG0XB4sN6gZJH8wBNrcZLDIAM0=;
        b=g+Int9Ed5pUt+KazOIAYgoyUIqqxOCZp48tN6eQUKj35BpWJQZlvhyiHQ+kkbSYQHe
         Ymo+XVS7jzYxim9UYGTzQ2Zu381cS2h6bDYVZwzktPboqFHtGpIZ9Lqo1nnojo/UHy13
         puL9z7l8+xCHwaq7J/lCa55Eie/jc4gsfcXnwlWQV+nAW3QCZZ24yTQtAhQyRDiz6NF3
         q84NVX9sYzMgK/p+k4zANFdCHQ4KHZI38bAXom8luGwbPEYiOgUQzT72iUPTgeTu/wjQ
         P3CljSfUNr4rzvfuDkTY5rgMlfYD2aw2pXuVUjg75dK6CFymdZjlbiRF3EMs3Ppu9tWt
         +hwA==
X-Gm-Message-State: APuU4Z/0JP1gJYnlgbK2z+7b72cFgCWNikdArEZG0dCWEc75b+BvOMpn
	oQlHIgRCKcRdG5CHM9cNjJTcAcB3eC4a3Pi2TtvQVOos1Cr9ESo68dQ7imsjEEqe
X-Gm-Gg: AZFdTZcihOgX9eqRfWoBNJLTU/5xLvXyqwIO/QPAXRGH2117Bhw8ut3tsZhGs9Kkeg5
	gPn4/CaBZ9PBKi8law3c5tM1zxbIH6bbnvPdaJ7mLiKp/6HGr3YLDvQ0pjvF0z8vf7BJ9sm1xYj
	Zt51hFha8t9X6quQP+THKHtvGMzM8IO0g6yRqc+83PUVjV9qxHJWPDrt+GirF8jjSa5GD15SI+l
	JoL/ziJ76gwxpr0ze8mCCV/20PToePq3VtUeLsXeHvrN9OdAp4q5AI+JqIlQNA1ENwejwVQFnl4
	oWL9+QqiA0NJdqPeFUkiG31Rmre46MJG0ZE13hxqJRLxKU0xluCAbWo9zGFUtZGbjDC1cXh6oBo
	tKRhKDQe7w1Omy7bNIzEEJ9GEOUXXqHnwak27oJsEStGW3VpNAJx1mEV4n3QqBxSS9QEgRIsH2M
	nYIawyPOCtrk/2zJ9M1Vpq5fFLy6n/iaI0WKqfDT2P7kTKF7oxoLPbwAeS9Ico3N9SkaoC9sS6c
	vVAu4xycHNnBVBjP9ipohzgsIUtCg3M38ZTVHlc/eDZsx0zcGWUMtKSxFOI5kCyrQsmk6C4vKOB
	pYa5wCE0OYqhJ5plG0nC7jCqXKTX0cAjjMpEsJmgB35oanQIFkgVYTK+INol+LAt33tvpbwIssP
	oWNdGgWdMF+eMmysRqDB+5Q==
X-Received: by 2002:a17:90b:3c11:b0:3ac:8fff:5a1b with SMTP id 98e67ed59e1d1-3b41c905970mr44419828a91.34.1796296474542;
        Thu, 03 Dec 2026 03:14:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:34 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Markus Volk <f_l_k@t-online.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 5/95] gjs: upgrade 1.90.0 -> 1.90.1
Date: Fri,  4 Dec 2026 00:12:36 +1300
Message-ID: <20261203111406.4182597-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133895
Content-Type: text/plain; charset="utf-8"

From: Markus Volk <f_l_k@t-online.de>

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 60b1ea858d5df6e4a3e4ab46638a9c0d595cafae)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-gnome/recipes-gnome/gjs/{gjs_1.90.0.bb => gjs_1.90.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gjs/{gjs_1.90.0.bb => gjs_1.90.1.bb} (95%)

diff --git a/meta-gnome/recipes-gnome/gjs/gjs_1.90.0.bb b/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
similarity index 95%
rename from meta-gnome/recipes-gnome/gjs/gjs_1.90.0.bb
rename to meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
index 50bbc20e71..65f737f83e 100644
--- a/meta-gnome/recipes-gnome/gjs/gjs_1.90.0.bb
+++ b/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
@@ -10,7 +10,7 @@ inherit meson pkgconfig gettext gobject-introspection features_check
 SRC_URI = "${GNOME_MIRROR}/${BPN}/${@oe.utils.trim_version("${PV}", 2)}/${BP}.tar.xz;name=archive"
 SRC_URI += "file://0001-Support-cross-builds-a-bit-better.patch"
 SRC_URI += "file://0002-meson.build-Do-not-add-dir-installed-tests-when-inst.patch"
-SRC_URI[archive.sha256sum] = "47e9f22b1d4aca841c6c492b449b6de32ff680972183e26fe7b98a45c5c3fee1"
+SRC_URI[archive.sha256sum] = "05ceaa80f48e3782e5c44938572fad863e02b8c4a6c55657a99aa81db8ce9efa"
 
 # gobject-introspection is mandatory and cannot be configured
 REQUIRED_DISTRO_FEATURES = "gobject-introspection-data"
