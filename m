Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17761.1797503750851487968
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZV8GbT/r;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so1192295eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503750; x=1798108550; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXelP2Fxsr+KNeWbOYsOpkxeo9JJOkvfz7Lpv3mqQtQ=;
        b=ZV8GbT/r+cZVQOjz4WM4P3nTjVZaSFxrIUDE6dvFUS0s5IkSDwShIQxklBn8gl/uM+
         dVxYteCB0mdm2hQ6G8QQxxBiryBesQikVRj0Jcq8VlZfriFRExItRnt+cFYg494Nn89j
         A0FqMAlnpw2tPneEQwlo+QqjYJV1xqRc4HMrpmwOoyB25NAMaXVd4HXmqoIGdQ4vGp5k
         xpNBtR5uauNqxyxFYkuKJutbMV+qoiu+K7vRf4fZnjUuxT+k/nxn/qdJjdnR4p6WKBYq
         2WTEXVfZUNpwY1rFeDkvxQ0AQUIHs8Fm8AgEG0DlxBYxOe5ZeY0yL5sYzW4KgiCKr5MK
         BHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503750; x=1798108550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SXelP2Fxsr+KNeWbOYsOpkxeo9JJOkvfz7Lpv3mqQtQ=;
        b=m6Swd3mOt3Wo1y7fSjhEHNIaE+h9drqOJwbD27K1q9SL3+a8DWEaA9+bZjBEZlzjC5
         nF+uUPuuXEqzSaJRKIfJgG1Sv0ecnegw0+8sdvPBDvbhZy+6ey71dKKocCMyK4M4AWS6
         TX66jsyWAPNgRnqBfkzAWdVy7iavmTeI9KUe4TKsmGWZOnBZrulogO5/nnIc5v75izZS
         SzFVSdEfC99wWAXtKPqVkBljVRNuY4DjT2wyec7uofj8GWANpF1jULH8cpbuT7gVuYYE
         6/8PhUN1zkawahHsQ7p6KCZxwpBTFemvDHrFgfBWytKN88Ig0YFGm0bzE87h/LQH56oQ
         ALJA==
X-Gm-Message-State: AB4q+uE81fu/9BXACnSYf7tDb8CKWA1NniyoQC6S8rm832YKhbX6JUpQ
	0zf/jpTpwlTfdGHZQEXM/ueV+qq68aU8N+KIi3CeZInhT7j53wlhs6uyvNMeeM7Tdbw=
X-Gm-Gg: AZFdTZfPA3WIjtrrifWQX3IQdPB4ki0U50H2dTQfG2mT4STwNuG431iVhK/ZDvIpTef
	pr+UdOySk4wboCkAGtrs/1XsFTcb/ORfzklvukDS0s1M9qsheCyAQ4lOs3BKk5E1GrQv3FDVYlB
	rMW4XV+LMwE+WsoQEWSnLRqh0lJAQzBewn9W+wISRxy6WWqM6VOfZChGXP8euv0k1c+IwceXK1V
	ot5WZdkP61D5QDtqMMLTRRJbH+5J6VpUB07F2rzl/QBbm8q/BSc3smxw+QAJlPbVHGbT1tdZuJe
	QpTIwpMUHz3TssEU5meJMQke/Ido0NT1x27teFr2NcEWmXJvEFtdBfQKztdm1JdDC1ejRRjv8vt
	ay1NsFSa5oOGjz8Taa512sveW+xxP3PZaTBjP0/hiIz2pBCt87TryPktGyBWDD7pmHvJND8Y4dH
	aeDhA00VBmFJydPgnG34C8eefTf6nGoNC/hA1EKaLYYR/oSnnVI0TwdnYX7YBedpUT86ZuGqJbj
	3KwCrXX5nrOCztvPzjwuPNF1jmv7ezAgJK0sDHm6HKZ7EfowNjckWCxtDhuBiPTONWqVww/EEQh
	7CwNVCFuIHePozeKe1faeJEWpLcNPyVZ9LR//SHPDwCphs2G3RJd4LyQlyNio42OEe0Y2ZShbpf
	1z9lwjDprIfS/aLUC2J1FhtnEiSeSx/ubxWaoL4zCOAM2sIj6En7OK4xM2XmW8NoBATP5SWP0gD
	gZobIOTQnYo6MlC+sY81Y18x19y8I/KjmvUCgzDWmXvyvJCbcr2JdPu4gdRFHhj3EnbP+lyDloE
	xNNKGbFuDNpJjiIIsXYYq5MBHhPtRPqViV8a8cnJrkOkW7SmGOqmsF5TDYaul9a+uAuP5M8TX07
	UCKdtmv4UuwmHyq/LTw5mGRz+Q==
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr2146492eec.3.1797503750184;
        Thu, 17 Dec 2026 02:35:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 07/21] ndctl: Upgrade v85 -> v86
Date: Thu, 17 Dec 2026 02:35:25 -0800
Message-ID: <20261217103539.603366-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134550
Content-Type: text/plain; charset="utf-8"

CXL support through Linux 7.4: Back-Invalidate decoder reporting,
region interleave granularity finer than the root decoder,
comma-separated target lists and validation in cxl-create-region, and
decoder lock status in cxl-list. Fixes a hang in cxl-update-firmware
--wait after a cancelled upload and daxctl memory block handling for
devices with multiple mappings.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-core/ndctl/{ndctl_v85.bb => ndctl_v86.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-core/ndctl/{ndctl_v85.bb => ndctl_v86.bb} (96%)

diff --git a/meta-oe/recipes-core/ndctl/ndctl_v85.bb b/meta-oe/recipes-core/ndctl/ndctl_v86.bb
similarity index 96%
rename from meta-oe/recipes-core/ndctl/ndctl_v85.bb
rename to meta-oe/recipes-core/ndctl/ndctl_v86.bb
index 2cd2921093..99a0f956d2 100644
--- a/meta-oe/recipes-core/ndctl/ndctl_v85.bb
+++ b/meta-oe/recipes-core/ndctl/ndctl_v86.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=74a614eac8b2657a4b8e6607421a0883"
 
 inherit meson pkgconfig bash-completion systemd
 
-SRCREV = "15e932c4e1318a9608ad9b799ad83a32a8b5970d"
+SRCREV = "1a23dd595ab1398b227b9fa359a51a6a8f927984"
 SRC_URI = "git://github.com/pmem/ndctl.git;branch=main;protocol=https;tag=${PV} \
            file://0001-include-libgen.h-for-basename.patch"
 
