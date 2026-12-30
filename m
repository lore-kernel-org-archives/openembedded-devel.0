Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8697.1798599033810754092
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gWqG2HJe;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so6577714eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599033; x=1799203833; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4y2U1sG/Q1kQBYcO+JwG3UFPhQxGnSTQcQ50fbuWLuM=;
        b=gWqG2HJeYzJEHX69BVKlP9mnvdUNA/Pnh5TLS9sASHtNhXE0/AxlbK7tFz7ouoVl39
         yiLOz9i2RJ9kkPoaOO0wqHpmCJe7paiN0Ek3SfcSpopOSICA7wuM6vxDOGmJ9nI4YPuk
         tAhYoUQ0PXvftyXf4jtdGvpM3dkfr6nuoFh0I9t6Gim03CsnGI5rxQZ+nhVdkWMJnFX7
         sjBsHA1a1X8KeKhjpnyRGDcX17iysmhtzWmdsNJ1XsYoCOZzAbfXBPoaFj9sUp8kk8Lp
         BwOSE8MrIj2cocvL3jMoI0GlNZzrIwj0b/5kc28GLyXGVQRA/GiWQlW7zBYBDE1bXWa2
         nBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599033; x=1799203833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4y2U1sG/Q1kQBYcO+JwG3UFPhQxGnSTQcQ50fbuWLuM=;
        b=U0A6tIBt1PqyuDfbOrmt5+0tS7nTwkm4b/oEu2TkWZK9tjC6fN/5kibzqPJIrjUqo7
         5eHXLJXTOgyyo44Rtw7xVNY5dIKZ79kLrPbSGX2pyG6k4uZ6vixE2i6QaBvQ4D/WwHDl
         q7nze9taeAa7xLP3GUzoe7eIBtr058APhafPaEXCRAvEaRGm0Lhy4QigJQFVNQ3mJj5C
         F0/miK2hon2m8ChgEwvA9COJhRyxtIGHPrr3b6/BpzxnTvIRxtYeHQKRLyFD2p+O6gKJ
         jg8L/Ej6JsIG3A2bdoun847lsEB0zheGnZsgJIH+GQr46+BEDB60C/HY6NZttQPdNUda
         VxFg==
X-Gm-Message-State: AB4q+uEasizl/XXry+cQREQBhTQ6ceyKpLI8dMLzhbSIPr83+4b6GElO
	9fMcKCnV+J//bhZhcGWmMJeldCSGg0c4J2glKQwqi3EKUaGGpy8Xf+NV6K08/UVLHXo=
X-Gm-Gg: AZFdTZfiM+4ylcKGbAVmqgCbJ6yHOmIEM+lDIMW539ECnV2dl5FMK9Sx0b5GBhH16je
	rvMOlKpBSUac/JYqpC6rjvxgAtdXh5+Q9Z24bLBYCFi4c/APgipVQraj3IdKxo2P5xhjE0my9NS
	FWrIkEk3wuOJrTQFkk90fOvvlecOjAWgDH5L0FhedmVd0QJC8rxM+/j/vUak6FuI4OUuEezRGc/
	PStqKWA+Q+MNzL2WRJloQg2ROP7P/QQNa/GWByvTByI5bJ5HT5GnBPuIGzzI7t2pNLGJRSEg+o9
	rnXUyGW8t10az4FTGEvQqp5YNOKSXrg/zTeJQzs+Jcfhkv1wGIjwx39+7vSvd8ibyvrOgZFTJHm
	9tv9HYzgpzQlc+fxpXXEUeTPPwQXhTQB2fy6xZAzUL1OCYXnVOCj9sUNBVhyf61DlODIimz33GY
	Jvc6vZGNU/pLVkSIZNiq3k8JvUlZ3JeBBxVEv5Xc3pZqROe8fWQwou94/bkv5BIPanqR4xCwFXd
	TiYBMqbQ+VryOmw25P5PvOJGn4wDdsBgQpqPdHdYYGqWjxJk5pi2DVA/19SFtdyh5e9y+XTkaM5
	QtiURj9CuIrGSB3Bw0lAuOx6KVNoeQbBhJCPZ0V+O0KAUJUV+3yH5gMPVKIfza/BYucMdbpR31f
	VOVmHVv8HfbTTQUIM/76cwzREsfWIbTS7kwYdl4yLMsG6NhtW5xcLifUfNWf/+YPWLX3WVxLP1R
	AlKaBhFG2MzPV/L/EiicdsbzGXT+S7P4F+6jVKM1t1kKlD5q3DYVzf0cc12ZYwW1K3mHrHsGjLm
	pepQAe29SRuzY8JD/ntYvsLNSx6TvaoeeAq1vjTeOTQmyCTaLws8IUIcXe+2zO02f52rIP1Gz13
	MD3dv4i8bk/JCi6gAzu8/PxwE5pzrO4559tJd/Q=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr40620233eec.6.1798599033064;
        Tue, 29 Dec 2026 18:50:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.32
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/6] rtorrent: Upgrade 0.16.32 -> 0.16.33
Date: Tue, 29 Dec 2026 18:50:25 -0800
Message-ID: <20261230025027.67153-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135158
Content-Type: text/plain; charset="utf-8"

Restores large sessions faster, because views are no longer sorted and
scanned for each torrent. Needs libtorrent 0.16.33.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rtorrent/{rtorrent_0.16.32.bb => rtorrent_0.16.33.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.32.bb => rtorrent_0.16.33.bb} (90%)

diff --git a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.32.bb b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.33.bb
similarity index 90%
rename from meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.32.bb
rename to meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.33.bb
index bfa8b5f5e7..e7649d7587 100644
--- a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.32.bb
+++ b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.33.bb
@@ -8,7 +8,7 @@ DEPENDS = "autoconf-archive libsigc++-2.0 curl cppunit libtool libtorrent ncurse
 SRC_URI = "git://github.com/rakshasa/rtorrent;branch=master;protocol=https;tag=v${PV} \
            "
 
-SRCREV = "e622107c094cc00a77f3910a92b40fa72dfe5a5a"
+SRCREV = "adcc91711545bcdabb8a38663fecfe4ded05426e"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
