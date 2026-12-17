Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17941.1797503738886575103
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kLyKigd8;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso757177eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503738; x=1798108538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeNKs9XBzpRB8PecL8TFS8Y0viBtxXi4C4oKniKB+Nw=;
        b=kLyKigd8Irhb+AqGYMGLV+GZQKocVpJgwuNZoCo8RWQTrVnJTsqyr/74fldXEwRJvK
         xRbkX7WgsX6HBvD5bLJn1mD7+I7Ip6IiKS/lLjOJwhDColHi/rsJpjJP2Tf3XECPZ8FB
         rFJqHu8rkavvpItq4pmzWGLG20Kr3/+RJlg2vSOoXjmFtSwWQSE5SOrZe5ODNWnmIlZm
         ZCtxN4yWea0UvnVn3Jd6WXY8CQ9f+NVJcplFY33K+8pJF8U4WWR1kdFccqI3ymzqGqVE
         10YUDtMtsIU6oZr2ITWECXao3tkWszHBqMAzXt1/P0Fpd1GwtCLg1Ya7QkA8/gaxCmmL
         gZYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503738; x=1798108538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeNKs9XBzpRB8PecL8TFS8Y0viBtxXi4C4oKniKB+Nw=;
        b=b6WfQ4xG6amH9ZudS7yjhUQED0DgBmb5/USsWuFC9GI5yQ8e9chNvLjdICoshxnLGX
         Q0uO903cOnvrcOBffwLcjRAn7IQNYBDXQlR356oYo5QSfs6a9wxkqQOpupeWTHuBQx2w
         SMlPV51FD2yu2zio0r/1dA2PVBD1GnXUl/pbSWNRBhhOQN+SJPn+ljLCXaF1rM8j3LC9
         lx/g+8Ccnpa9Zq1+tEiELJACNbgGFk5QpEM9ER8yrukdGiGO0wThIItojfqSmM2gF7yC
         aVM40ObyQZ3n7vi84geQtHabcOh8YB+bZTwVNPR6peujA2kIxXer9TTXfEA0+x/tJz0c
         HkRg==
X-Gm-Message-State: AB4q+uFkPMUY9yucAY5LC02dWuOiyFSjl2yfcORF/1k+lXd45F5zrz8f
	kqwAUgtz4nSSGAyLQbqlh7CQruKP+g04TyqpSgt/+23dU1T1Vh/32Y2giUmXuMeCPsc=
X-Gm-Gg: AZFdTZcDpg6lJeKq+sgECPwOXtPagZUjHVNCJI6FkU6kF45/3wQTVlOpukjKeGesNgO
	8YhdCttDkgn579LN82Exbo49eS0sgm9A2KpVD/rYeUBxDpKcwB7Xj79IuDZqq94htcBUqeg+x+9
	mijgX6xhbJ6NJUTZPTXlln+3TVb113NyMAgFY0y5QEnBwVaeuDcUGojEYsOL5F/AG6FYS/2uysE
	FmQAkqjo7KbC6NGNxJ6TiDy8VN+tmV5vLlhsKfp39luOm7H1h25ojkASwaLZFzwQ2sStfePddex
	W7/M8ifR946WVU+qywQzuIzsFZIbe/dck3wuEFGcGFZThUExdyNxZwq3xdLpitxzYqrTkCU2B0t
	YzYjViin9oNaKzkSm4azBMVomSfmsM60UxB/vILWQ7b1aEmclQaUrpYocS3ljr+z5LlVstntqbQ
	P5zZ3zBB5eghg++gLrI3SelEksMv69k6vydlbGNYeSuZ+7yZF0+7R+4qbwm4VK5TuAk6D39Jslh
	Z0jIQg0ZNLqmdER895RWIPAC5kWs9YZEj81X6KuifCAKa1OQMX7R3aRb+Hdm2uMBF5QZRPR2ROH
	OrEb3oMxiOC004riohvD6NnKMFtpkD5VBPEzBBBN20mdAXOG6zBeb348k3DTxkTkCzo2xSlwlOL
	x+UO9xfF7jMU78lueZT+IG6UHcSJtOWok8doJhLxurWuSg5fOg3IKqasAGwSfR1LJiEgyRTmDgg
	9Vb9w3oGxTZF6mcMZDICAfbFj+UWZ6cCLeP+EMj8QRHsJCk2SO/s/yQk2/AxkhQMQhA7y1NpaS0
	UGCt2Y5ohcsfja5CV2m+8g94ayuJdMlMLn+TdZVryJcPkgNPa26JTCemCuUHYg63aeEhqGjNugJ
	QP2q2zc6UU+zUV4mdKRSpUV9knQ=
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr1631502eec.14.1797503738110;
        Thu, 17 Dec 2026 02:35:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 4/5] drbd-utils: Upgrade 9.36.1 -> 9.36.2
Date: Thu, 17 Dec 2026 02:35:29 -0800
Message-ID: <20261217103530.603318-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
References: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134541
Content-Type: text/plain; charset="utf-8"

Mostly drbdmeta fixes: restore-md handles broken or out-of-window bitmap
repeat counts and bitmap areas larger than 32 MiB without crashing,
repair-md picks the day0 UUID as the kernel does, and bits past the
device end are cleared. drbdsetup shows TLS key descriptions with
whitespace; the SELinux policy lets drbd_t read /proc/net.

drbd-headers pin is unchanged. Replace the releases-page
UPSTREAM_CHECK_URI with UPSTREAM_CHECK_GITTAGREGEX, as this is a git
recipe.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../drbd/{drbd-utils_9.36.1.bb => drbd-utils_9.36.2.bb}       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-support/drbd/{drbd-utils_9.36.1.bb => drbd-utils_9.36.2.bb} (96%)

diff --git a/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb b/meta-networking/recipes-support/drbd/drbd-utils_9.36.2.bb
similarity index 96%
rename from meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
rename to meta-networking/recipes-support/drbd/drbd-utils_9.36.2.bb
index c89f4c96ed..26daa60285 100644
--- a/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
+++ b/meta-networking/recipes-support/drbd/drbd-utils_9.36.2.bb
@@ -13,13 +13,13 @@ SRC_URI = "git://github.com/LINBIT/drbd-utils;name=drbd-utils;branch=9.36.x;prot
            ${@bb.utils.contains('DISTRO_FEATURES','usrmerge','file://0001-drbd-utils-support-usrmerge.patch','',d)} \
            file://0001-fix-the-hardcoded-legacy-helper-path.patch \
            "
-SRCREV_drbd-utils = "1089386bd64e03d7ea16b4040b5cf8b08d7680f3"
+SRCREV_drbd-utils = "dde7563092174ba246307db9d97e861623645705"
 SRCREV_drbd-headers = "4e1c1486d274c28878f1d2e98b6f9983f27fe9ca"
 
 SRCREV_FORMAT = "drbd-utils_drbd-headers"
 
 
-UPSTREAM_CHECK_URI = "https://github.com/LINBIT/drbd-utils/releases"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 SYSTEMD_SERVICE:${PN} = "drbd.service"
 SYSTEMD_AUTO_ENABLE = "disable"
