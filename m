Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25850.1798440311400227815
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eeBruhku;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9497941eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440311; x=1799045111; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hghk8l1LYnPB1Kp1KlQe1IYLOGe3LJZDm/oBPEqCIi0=;
        b=eeBruhkuHafuBpVj4U4OoONhcLvDDS7wiclkbuzzatYAFuh7B3L/XYUzYSX4kRCekT
         UGXPXnqDHWFXSWyDjgiy/sqzVT0IBF9hQ7JiGSL+Rv4QHfMLQhmSQWYnw7l5are+J2Jo
         gK1Z+EgrHJjzxUYeio8Y+atFu0k4zp3QPe5UKQlNp2jhWTro5PywjnYNSZjGkjkc8TZL
         K3njiYHmzeIk4XKEqnvhelpJASUR1I3EnAJB5LrkZw2ovvyDd2WgnImVJshBLxkerG6Q
         pS9c34ZiH48+8KkucOAP6bfXW7Q1SDsUMZyYsMTOnulzErKN8dzO1E9L53ubEG1VvR4u
         7OLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440311; x=1799045111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hghk8l1LYnPB1Kp1KlQe1IYLOGe3LJZDm/oBPEqCIi0=;
        b=RFDV9tM43f19TNo3ybsWzGr5fQQoJcM2Om6bNbi0q7ptd4Mj/ZMFo5+jowzaeL5v4n
         tvrExUvYKKK9bhp8hgMqYDBauZ33M0ftszPUyxW5kewXup7lIbKG62EpeUTEaGJe307H
         U7poapR9f7g/1YBtEgv4RUDSxLMMKRjx9fKsBez19TGeB01sq4Vf6KzbdaOU0NmUkP0u
         2ZOc0CE0H4FL2sEFvW5Q/qmg5YmJjd+LgYIPCtTVJ4QtNXOVYmZq0/ebhTRrHfy+mzFk
         NaDbvtczh7BeSU0X3zTdQaB44LPfZC6ftD0cBcWRpmbsclab+KD+1qZfBht+9KgPpkto
         uvuQ==
X-Gm-Message-State: AB4q+uEU1eYvCre7jUrw1EhWB/6YlGdOXuxFrP5zNRpHNG5Mf0sn31UV
	wPKsE0FguOrjLV1FjoOMT22UsHI/lQzeMRwmSBccnkTIBPAL9bBjiwBLSZZts9gY8+w=
X-Gm-Gg: AZFdTZcMeSDVvIhIbyXyhSJagqbmJN+A76TcvaInYz6cKnJ53uwLRVUVLbGGaVCLce2
	DmjDJM0N8VV/+G5HcfKwixRWOyW2soHvOdNBHsxOHihcQWefgpMWAjwvMmnh2824pNBfI6Glwep
	4MSn2VDvxvndNaCR2ZKi43fLNUdQhN/C+hEdsJslMDctuYyWla6wNneiuRaNo83Tu08qY0Xd8h5
	d4r1aZOxS745Ap14aTyZ4+25/jdPghJ9GTnf/NsJAVZ7YXoqCk/AJte9Ur5bGI0uEbLsBh1LXnO
	THlN42jQ8lCN/HBjsnbHpsfE7srRdTqSrYxglGplPKzOPC3PCyHNqibQxiVI5m1dLz02ln+jx42
	ijj3RSwnMrWbob1ZDQ3r76fZlyey+TyrafJ7+GdOnYvA3OnjNQbLvH8DViFE+6J6LF6G8Rx4HW2
	rlkbXqbsWOEBafgqUZqgt6aSiRWUz57Xs6uEpWwMfwJ0F5mLrGw8yU6qSawo2Bp+uV7Fe6HLVHy
	Y5njLIq6ZmmDypt/UsP3W/xBKz2P8HJ0erq0YDKjib/k1+jfY0kCbnayW3Zu94vWT9xmL3nMHsc
	08aAEGEc4vpkh/XsB34n8OJ2yrjblbLmwwaWNuno2hsUmd1vro5cjOX1+6383+0Yj9IlJHI4UDV
	uIAq2HeX8ioZti83puWPgMhSnQO6NG7S3/Hm8e7OHBshS8FX6PfJ6/+r6zi67C2PeBktSOraqk7
	wcA0PyQQfrpM8qErAkJCjP5vYA3FWZN+74RcLTV64rZ2ESZBKgQfIdmYuYN+A5NDU5j5Rj78vTZ
	1i4ZaqLMrr0IOLqTYUV9QEKj+Ei9E6uUDmdHWkSAdYk1PNwPEP2LIzKCJKiARRYQyw5ehrNqelV
	u012hok4Fx/uNDyOI1JYH6prkA==
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr28634475eec.28.1798440310779;
        Sun, 27 Dec 2026 22:45:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27868825eec.26.2026.12.27.22.45.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH] libmime-base32-perl: extend to native
Date: Sun, 27 Dec 2026 22:45:09 -0800
Message-ID: <20261228064509.1121057-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135111
Content-Type: text/plain; charset="utf-8"

liburi-perl-native depends on it at runtime:

  Nothing RPROVIDES 'libmime-base32-perl-native'

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb b/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
index 905909afa3..cd1d78de8e 100644
--- a/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
+++ b/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
@@ -14,3 +14,5 @@ S = "${UNPACKDIR}/MIME-Base32-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN}-ptest += "perl-module-test-more"
+
+BBCLASSEXTEND = "native"
