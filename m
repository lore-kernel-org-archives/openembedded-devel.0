Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4177.1798774272988169344
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ibLhdMV0;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15953495eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774272; x=1799379072; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EjrInGET3z5OUbMxxpH2JcCB4Wp7pJGgGS/q/LGC7jQ=;
        b=ibLhdMV0hXsdIgvimXGhxJoZYyLOCXsk0VScV/GhiNe5NGJSSrw4c0+pL0IkGmRBZ4
         TA9pJvylA0uEjZf3PuQAcGmXOyKGlIix7rnaS/opzs+u2lUeXLrWMWcfopVv1LdsAW3o
         QX/mujgGfKiBM5i5PusbQ1jlbxilv6mVWI1okc8sxW3itzP5S2bjhu0FjqVES1GySK/9
         6vna1yshCamw/kTkIWV9mMt2dx3AdYevZTCPOTdwxpCYEee/Bgg/WmsZ7KbKP6GoKgBN
         mPk7ypxEJ2j6oK917g7jHJmDSdDwu/jSy+kr3Tw/oRfbT1MjQ1kg9cTvjqyq22WEgd/1
         Vqfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774272; x=1799379072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EjrInGET3z5OUbMxxpH2JcCB4Wp7pJGgGS/q/LGC7jQ=;
        b=0o15XIUhqpJnSGTzM9WtQqbIcddDNY02Pc2Dq2pv9z79GxKomB6uX8ZaezjYKGKJPH
         kangnFeKEzZea3+96hn8oR88fJBCWZZbgQZ96yxYq0nsNne+G5wSCQQV7oY3/U7ff2kP
         zfjrvoLFX/R/pIlLY0dOrlmV9MXEY72p+6Ii8aOwFbNUaN6nuDfV8l8EZclsmk/dbZSf
         H+z+70DsNnRQHjL4cv5BirnD2kJ+0XgUHmlp8+kZ6HqkxDtjAMAeNVL8BfKEbjag5CWX
         0Gly70aigw9UMreCZbySR+doRS2U0L4C8m82OcBNWNY/Zj3OJr1yU5F6BTpo68l+ofVe
         FdDw==
X-Gm-Message-State: AB4q+uFruX35odwxmededIEgK8ojDaAqNGKaYXfbKShA3tkOUKsQ7XUy
	yW78qvaQ5lWSx3Y4kGHhid4ui2axxpQ8JG/+YkgTUXJjk10S7OIH/gcRMyLFcggCVz8=
X-Gm-Gg: AZFdTZfSEh6cvq6z7kfiP1oV9t3KcOh9y8qn7P96rpqLLdLoR3E4xIgt73QK3HVQVTb
	O80nCFPHhRGjq6CSPIRq1L26kTe3DjGAp2pg+dKHBoc0CkmF17+apxGByzh8DtFXTUuvnrNU8xc
	QsJhePkLVGitSbuFJHYOy5TabF0ug9s7Cuyh7hxVqDGAxjkAzOkS8Wxfe1epMDhTPt3rZfKK6q/
	HtwPycO+ioKEuC50A1wuuGSKGHzg5s4JOVJs7h1Lbg5X9vb2TXYBVESTRdsCXt93UjiwWpgAELj
	SXG1FASY8zume6dec8fCjVwk5j+MphAlrwWYRddV8kvqwwmaTqguecP7d48rWicvHahwnnmksNh
	nPt8QSsAp0GPlRpPuGZTmrDfmlkJu7Lttr7KExqzzeu6vU6oWQXwSdez32TCU+iNlF3GQnYqtgA
	1ERN8b6UeUyoOqw4byAEI0k0rhNTNrDXOZ2+sYEyO5QOD+ZGPi1PZ/7SVVWjlhSH7m6j67lxyYE
	qK91e3+F8G2tjO+lk+p5k5q2gY+Kp6hIKUkbryAXR/EjXVaOaBtr64Y2YQYVhXrZ0pgc24B8EkF
	L5r6+r6DibnSiUj7lTInOCu6ML1FT19iQRsgeuJSRRxHVjLqlAMkwbiQFgKuT5QW7/snXYYw93u
	VYRetnMYz+9TtyFDviK042zRUgiMhhdYS7Qa0o8dgQuoAGn41n1iTUH6+7PJdITUUvpbjVSy5YI
	LwJijerZpdRozp0/yPAvry5fdcAdzMsPBLUlr7L2dhKkjcX1m3/A58XmMyTNMzxo85Zzwasu8/L
	wtcmqdZOaVqTKIGw8BFBXmHDZuLBLvZk8sIoR5GT9nBRhCHrdLRwgOuQlH0nvpOWH/3DVFPSSWA
	2c9ut4mfYipWdzpAclV78ShoNgDleBkbqBUmTDHohXJqVvM=
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr47129339eec.15.1798774272142;
        Thu, 31 Dec 2026 19:31:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm80242883eec.23.2026.12.31.19.31.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] mbpoll: Upgrade 1.5.9 -> 1.5.10
Date: Thu, 31 Dec 2026 19:31:10 -0800
Message-ID: <20270101033110.501280-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135241
Content-Type: text/plain; charset="utf-8"

The only change is for Windows: the reason is now shown when a serial
port cannot be opened.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
Goes on top of "mbpoll: upgrade 1.5.6 -> 1.5.9" from Ankur Tyagi, which is on
the list already.

 .../mbpoll/{mbpoll_1.5.9.bb => mbpoll_1.5.10.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mbpoll/{mbpoll_1.5.9.bb => mbpoll_1.5.10.bb} (93%)

diff --git a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.10.bb
similarity index 93%
rename from meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb
rename to meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.10.bb
index 2450994701..20bd15cfc2 100644
--- a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb
+++ b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.10.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=1ebbd3e34237af26da5dc08a4e440464"
 DEPENDS = "libmodbus (>=3.1.4)"
 
 SRC_URI = "git://github.com/epsilonrt/mbpoll;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "3e02539dc215fab9ead7067626659292c1a021ff"
+SRCREV = "01e0e2a78e426afc439509767355ec16fcd56635"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
