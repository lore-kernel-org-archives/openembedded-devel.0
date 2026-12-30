Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8699.1798599035772720640
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WO7LyZjU;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so8057702c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599035; x=1799203835; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=70tP49HVhvpDuUpuoQjPMnfEPsRy4X/Cxwsex+D95Ao=;
        b=WO7LyZjUoVmI44cfyBtX5RE7TvcZKPZlLbE8JlpK7glc6OQrYfKXXfGSOmRwMipy8o
         ncbf3nDp32eYtZUsoJ3dn+sZ3zLFyPJ5KowQX91ZkM8q/LAD1Ql/b8b9h3UKJDc0afk5
         8dJtjoJe7BJySQN+0xIJ14pboKtu4LCXOOgqYLbHshzcPTHJirCcHAVQXxOW2UL1F/fK
         BCgl44RyMSs7mAO6bGNwI7Yt3lmQJhEIRCyCvhnjn+mjCImgSjTmsQI+JuPPnuq/5cf7
         A/WC3PtW2t9BjuTQX2mqlveffk5AqBkR/So93Q70QA06GbJZ8qDyBzpC7NWgShdEzqrm
         CmFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599035; x=1799203835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=70tP49HVhvpDuUpuoQjPMnfEPsRy4X/Cxwsex+D95Ao=;
        b=qC1UelrJpEW0WXROPfnXYqLZ5mpqHRLi6n/7AYIsNSo9EvFwwY/1U84V2qHGmsNSGL
         chQqsxHFZFT53vmIXKg6DBecgD1TYZMOePQZx5zvLAztJJeOUDxr/lRs6K92jaDJVylY
         EvJ4dk6IHa12TPE7oYczFUm1WknLKjg4WRfUIZGPpzxGzzbF3qXakjdlCzd+puirJkN8
         Nr1Vs16u/isuxl0FWfCFZ55j6e2XFF5IPl9zS8qfZMxz/k34z8kPPl66uNQAH4uEBHDn
         EMv7KHUHzT5cfd5HUSqSDe5hM4QLlAawhYO010yecvehECVEM60vI/UF5V1xxzGJbC+e
         Xghg==
X-Gm-Message-State: AB4q+uEOywgNYVO9soKdcJ+Qrc+nTU9kQ6b/qF6BCXDpj8icwLn2AmwA
	HzjiM/XekBceJPrkkERoFoDjGzJzAiSjhLeIZ5BbEWcknhzn/oQWDAnpvAHNjiGNkxs=
X-Gm-Gg: AZFdTZfNugwiamF743AOmOeX5JkPzQjqhZ+/WAVwq3vyabKi9qy5eWuxDvWlEqm2Tw/
	rR5gGVY59rWXRjcobMMYWnm511U+tC/+z5I1fT5nxo6nQtl8OjrXDwNTk8arKgrxOHlbT7Idlxe
	v12uSdQmjpLRV0XOIQ33Kvos0ohwE/4+kRCE2nAcnaovDoQEIHe+9XWRfysNPAoGKXeULrrom5I
	e6+8lbOeAdjfh6qfUKV68FR7YC86bgY4iPJHEi5RHIaYub1DZdCaQicksARFuKJralszuZ7IvhY
	gk2TYCLiD8WUVsmj1rcTBoKxtjgEtgRkzpnSeoK+lgJJn0Q+zRrht6a/Ccw7hPOYZ1Voqx+RUxM
	PIXQYH9vmEou4iEvfEwCkP1rRWUdYl3husJ+07H/GLdoLr/s2JWmjZCnObz72aVSLKEx1/FSVRt
	XxMpE7PA1MxtllhQ853vhH4704LQfqt9gru60bnOM+PMS56yCJdcmWexL1O8p6NQI8BZALpMLwD
	l9Zz6HBLdd8SNR56UsCwnQAngmNj1j4iRwjtIVGWJdM/lvYmNZE1sJpBfPkMZxmA353flgUnu36
	6RivmGmanfeSAF/6LQd2IvTc11BHUjYxuy9vJWRphAx0a3o7uwV4fQMTuhmOlK1EAs+s0856Dod
	YcExN6WFMNvUroBzV35k7IssYj7ILJMAZYJEJxRLS/hG9122DOhjOiR1mSZfn5KrPNLZWc0hfKo
	cln47WvseS/31PxR1TQIU21rgv7/UgslMuh5aEILuGKd6L3TFBdE8YCO/K3RLBraQeJY/yG5qhp
	vtfA+5qorX3xpFqYoS1FfHPpcMkglzWqA7nH/lNujO1O317CpnoMuKRc2YZ8PTEa3oGboU8t4U4
	pcimQkrGBjC9lIZGKcUwEbyAmzGEW+h25PQlwXA=
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id 5a478bee46e88-38d5ce804cemr10055826eec.1.1798599034892;
        Tue, 29 Dec 2026 18:50:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.34
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 6/6] inotify-tools: Upgrade 4.26.330 -> 4.26.334
Date: Tue, 29 Dec 2026 18:50:27 -0800
Message-ID: <20261230025027.67153-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135160
Content-Type: text/plain; charset="utf-8"

Keeps scanning when a file disappears in a subdirectory or in a new
directory, too, and prints the [fid=...] lines to stderr instead of
between the events on stdout.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.330.bb => inotify-tools_4.26.334.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.330.bb => inotify-tools_4.26.334.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb
index 478542354b..5c7a5f52c0 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "fb5b2b6d50c8753be107b0b37fbb4a4a428af33491fbc6e740feea0e01a53afa"
+SRC_URI[sha256sum] = "3dcf6b99f0e182351d5de47bbbac389fe6d9d3a7af42b7f3c8c9e450336a3f26"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
