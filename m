Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25844.1798440306236142436
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uouzITFt;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8814480eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440306; x=1799045106; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D5SqluhDbg933NPxrDPWPKPVyYaQTZGNrLCR9pw97No=;
        b=uouzITFt2WEBTlsVYH4pdcCJfXF4OINhKBp4ckmfI0jRuAuTLJwuLSxDPVUkPyXoUA
         hl8E6lJqrkycyP69eT7qcDT86xl+QVdB8oXqP2G7TwZhN8wUf9NH8TtAeAWB15VuxEp9
         G/W99U/yGE1QVajoD85y1UQVpU25DJj1iq+tKrSFqnyRRT/hehs3sfHEgN21BojdkeNp
         19sP9g8lMAMAiOh34frgLJngF4Laaa2S2ey1vFGVv/jsyCRlS2pq9GkSYD/wronHfzp3
         J1UsfiApBr6MH5vi1vd4q1HesR3ACt3daMyW6cjpkiqLWiso6qd0RNjqJWzn1GsBhSQN
         wdHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440306; x=1799045106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D5SqluhDbg933NPxrDPWPKPVyYaQTZGNrLCR9pw97No=;
        b=FtpoSV4JXXY5P+EEeSGbVupbATzSJJZpLNpB5T+rpn8S2By6x3rYb5d6zM6Z5fLN2r
         mlvNnWOkEoZnJsYsVJ77ZXKDHA5XtQ16GHq5b/qAE7/LfjSHJyUnRI3z8OdL4Ga7RS2d
         zVC9Rg84oIB/Xux6a0YmAxjsbERrupWNvgNO/wCTOLdpZesQJDuoV+J3lbU7wxpZv/N5
         ZUr1ksfhIayJHpzAEq2EZu+wSrP7ytVjHIZTdBQhUWZoH1rYIM0hOKcF8Fub7s8x7ICc
         kaaHl3NX9q3d5HwKZCFjtu18u+atyInnE9a0liNUA1olAwm02ViqgJA93xPw1f8npuy+
         jlKQ==
X-Gm-Message-State: AB4q+uF+YNPL/KZoiVb4iQdpW68b9R+yDXTih5HPxbno56fZVYuNAed+
	DI2ibsA2qipel5Pfnzji/IMeiL2gTxsipPuPBXgd21x8wNP0fYfxkYYXnuuVlNcJTRo=
X-Gm-Gg: AZFdTZfWrOV8xNmtUGt4EVXE66WvZbADsxQtFiVwT0J5WsGNNL8zpiUsn4WcRz/xueo
	Buipa59/T19lgBuGpWrR2o1s+DsEM/NPlTlAz0ZHhtZoAbL0sPeNz5dEGq9NTXz56T9ZahiuuBK
	WG90rMAkTLGJpY+wLK//Fijv8/QJupEStApWO8vCKTMI6Cp+ormTjL80D8kUYu4I1rBR6EP9Brf
	sZ3102ApHWNMPtazEfVgfL7sJXQ1AD0Pm3igkP9A6WzRYNkbQby4KTrgW3rOOkoMVY2y2whgC8h
	B+FzXABgMF9yGa0x53Nqa6aKyz0NzOMI/1w4J/TAm6QLCgas9Ms+K+lMaZb+m3//HKJsgN8tvH+
	mthe51Lqr1fkcMrAo87PkuCiIALB2oy1kOlNhT/MNTkj5YvkRkoKimV45V6TZ2joKdFZ/Bh2rkt
	wR3PyjlUtY+v9+Dp1MKpOLwi+pPSkVFgz++bqM6lkNb0weFMwfGPve6uO1lsw0YcIOiSaP/sQaH
	QGnwvr0uJknkO4BI22gSqpCgWVTGyffBYJvDCnSSXSu7zym3N7FcPxRWq+bPJZ9cKQPfbOyV9Xo
	xQIdWlERl6ssQO7AyahwtUJUMZ+yYoDAhD3yOCByTf5mFVVIisousemFjsMHuSc97pl2SBrNBJy
	P0Ka+C2QZhQZDcWb/8sQgnnjURUWYt/2YOaLgslAnodJGIPvczHKMFAGZFf1tvIeb73iHTkTl+7
	jOVa0AmtzqI9SO/MT4nNU/hovAeubARTMM6vL0Nlz2ZLJ43V4feWuOgWWw0KVxtJ76z4oz7UW6V
	4LYYUUl3uufCMu8uyT6e48BhPgQpN7B9uuzrJ5lCM39HBDSTro3bmhbCcA0fTcULgMTppq6ecMd
	nIzXjxkoLVpaSGDfyRr5dG8Y1A+fJW0KpwKnACt/4FRqb8U=
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr29494020eec.13.1798440305499;
        Sun, 27 Dec 2026 22:45:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 16/19] ctags: Upgrade 6.2.20261220.0 -> 6.2.20261227.0
Date: Sun, 27 Dec 2026 22:44:45 -0800
Message-ID: <20261228064448.1120267-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135107
Content-Type: text/plain; charset="utf-8"

The Go parser now extracts type parameters and handles more generic
code, the GDScript parser records inheritance from script paths, and the
JavaScript parser skips default values in destructuring patterns. A new
guard limits the stack usage of the parsers.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ctags/{ctags_6.2.20261220.0.bb => ctags_6.2.20261227.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261220.0.bb => ctags_6.2.20261227.0.bb} (96%)

diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261227.0.bb
similarity index 96%
rename from meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb
rename to meta-oe/recipes-devtools/ctags/ctags_6.2.20261227.0.bb
index 599a5f149a..50429cbb3f 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261227.0.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
 inherit autotools-brokensep pkgconfig manpages
 
-SRCREV = "dafd23fc6c602f938b8981d1581b5fa51215435b"
+SRCREV = "7bf152efcd0cdee952d5b9dba0a2d6929dee7fb6"
 SRC_URI = "git://github.com/universal-ctags/ctags;branch=master;protocol=https;tag=p${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^p(?P<pver>\d+(\.\d+)+)$"
 
