Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17791.1797503811980372099
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=knX+P7s1;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so949225eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503811; x=1798108611; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=md+vSBxgS6kbsbWSHqjJ9yal+fRXKPr+sNDlV6UU154=;
        b=knX+P7s1oEK31+WHRWXI+cPchIft96FIum1bJVubOX676NsyFcTyBqKg8EP7Sc1Aa/
         p1FmRxLkusSaw+f1mhxDxrFDUtoRoQVAfB5Z7Y7Fs3WDQYQwXoBQWyf5svStdJbHS6tP
         yTo42pPVSrEbF2EP79ItnCP+Xj4+CseZ07kuVy66Kf43mty/QTBPP7UIhYgf+ibLQpaN
         dlWeKBH/8zI3fMSUX3x1mYLtAnWlicZdag4MiYFrkU4GVTf8auz+YEmBhCFwb6JQxYYo
         974FBdu2fJkFAWpZeFSHR+XjoE55Am0LWNysJ+w0h/waqIfv5e3bkVnSgtq1RcxYJf4y
         RJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503811; x=1798108611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=md+vSBxgS6kbsbWSHqjJ9yal+fRXKPr+sNDlV6UU154=;
        b=IVe4S8zjjH4X4XSviIgcq1SG0Pu6/uODmA1JZzJsEtNSqkvZM7SgOFN9EdYH25rbiD
         jc1faPS2mmTEKJ2jnjfqUa8tfphsyimrfq6zoPrBmmH7oErOXNKXwQo23iQZbzKFbvS0
         IEBqT83I4ZYoXev26sY0H2SCW+t9DgywNAgbvEodqkeLPYytiILNG7IJAG/6AOKrKJIw
         NUnUet3jLJyv23KTKBzACHZ1hpU6Hcb3SBQQVzLqraIP8Gkkw/zseOPjyyMXIjc01FQX
         fHiAZeeJDeJxVWl7bgh4rBrCdFnrcxPFaXIW7GlGTugfSPQZo1XSsteAVvbttJ8TF7Zq
         d9DQ==
X-Gm-Message-State: AB4q+uGT8I7oKNcjjk8eZGLCwVOysgNW4Xrt1KoT3KCp12+q8wuPo3QA
	gldch4xUdWH46tAjJJ6yRbN8rNC2Sapgs42dLzWY7zbEY99FoNZhcLZ5FYuDnIgchYo=
X-Gm-Gg: AZFdTZdTVRfIh6qKGcFe5w5Hd3RieJR034kOJ5Vc61QVvczklchZ236i6o2eZxY9+w9
	EjmikzArx10wW8TcPgdIsM0kDtMqFZaYxxlabMd/QaCXiPq1AFYhYGJ88RIZNV3hUvXoKowhppT
	9LT/a49Sr0RhhzjFa2mJIJQdhmCj/ttSES8jRB0JG+NuxUPPtWQL0fMUmSr2zdIPT1NyPv3Pshh
	qnXwOtvTMunZ7evg0xr781aaJd7ZV1WBU2OeO9IETdGjKxyVEjcWNjMwwNjuPFpEDBMjoxW17ub
	THubVHf2mxtzQgM8oAHboWJ3bt7O5D0AlnpSjJNnaPzRAtqNzArrcufwb+z+J9ruhyr/6+kIfU+
	eQqapGN4QoIw5/Kf4vTxw5v3dMn88BY5HrZbc0N8TKfYgrX+DciA4txnEHJ/5kyRheNO6/2NN9C
	WL5KedWvnFCGmLBmmVTnS9W3sPtC7yQ3FKGtXK1Ry+w64OQxNCAFwGJVbnbV4//CfLVbYagH1AN
	uvESLHpm5W880Lfb09TeHBzsEaUqYNbeDXBB0zOv6CGy4DevsKGeKCdCiBoOUwp/cgXcYQz+9Mm
	AfMEbm8mzSGQokLUfXvGJTyR6XBwdsUQjgGcs/t6rOrYDnvCF8rmUYswRNbtfb3dPvt5qcm7Upr
	rI4Fa5mGEVB/o900IAO6xfYh/KGEj+XXfuIElOsRB+Erdj8bHZADO3+t3zCESjbC1hIpDnMHKG4
	pQ7dyv7kcilQ3lvCZSwZOw10f2PWAt5R44XhM5BtZNjJnjLFVaXrvOMPt6owZNjSGIDk9WJjFwp
	StHRCltB+xve6SSZ6fQPlnmUYmWlpQkXIpA1NY+Ao7/7NIKn4QhpSR7t4HjWDzl6R7PyBPKquIg
	QNVnmFhJ9Y51BBWltxc9NBnpmmQ=
X-Received: by 2002:a05:7301:9c87:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38a7221a1b5mr1852687eec.1.1797503811265;
        Thu, 17 Dec 2026 02:36:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 1/8] xfce4-dev-tools: Upgrade 4.21.3 -> 4.21.4
Date: Thu, 17 Dec 2026 02:36:41 -0800
Message-ID: <20261217103648.603687-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134599
Content-Type: text/plain; charset="utf-8"

xfce-build works with podman, xfce-do-release drops xfce-test and
xfce.cfg accepts a full path; the rest is CI container changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{xfce4-dev-tools_4.21.3.bb => xfce4-dev-tools_4.21.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/xfce4-dev-tools/{xfce4-dev-tools_4.21.3.bb => xfce4-dev-tools_4.21.4.bb} (91%)

diff --git a/meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.3.bb b/meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.4.bb
similarity index 91%
rename from meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.3.bb
rename to meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.4.bb
index 5ccbd0a22e..5e2e1cd27e 100644
--- a/meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.3.bb
+++ b/meta-xfce/recipes-xfce/xfce4-dev-tools/xfce4-dev-tools_4.21.4.bb
@@ -11,7 +11,7 @@ SRC_URI = "https://archive.xfce.org/src/xfce/${BPN}/${@'${PV}'[0:4]}/${BP}.tar.x
            file://0001-m4macros-Check-for-a-function-provided-by-libX11-in-.patch \
            "
 SRC_URI:append:class-target = " file://0001-Run-native-xdt-csource-on-tests.patch"
-SRC_URI[sha256sum] = "e3137493ed47e36a4a177843e9043c7959eaf412e50600de4ab62d3454f50902"
+SRC_URI[sha256sum] = "1c203e28dc1e48f9a9e299a221a23d9fa9f345a8da2541d2f380934b905b4fee"
 
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
 
