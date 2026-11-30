Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42649.1796073591399653563
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zfCDFaos;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7178287b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073591; x=1796678391; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6qBnWvXuNgsv254/PH10aHiNhdatTpCIocjYusVTTos=;
        b=zfCDFaosnwmvAxugSDg6HRHzn/UfQNFHPWw4KJf2toxJhl+zVWF+/1dkWg5z+L88Uo
         OOAA0Qzgu4jrh2O1xUpqlXoZNEZvKg5sBLG+4qdtHcgxq08cZ0ovzO9ioA8bwc2HEJo0
         zU/FRDO9n11f16Jh7Awe+bpI8TEdA/0N8hfjm4cZrOeyqPtJ6mSgUbSoKF9c0Xn1oxVs
         EG/dAAoMoI3VaLIlKBieWPS8cp4XY3YmRnu6vMCSfb0DtlyR8KcxyrKIgYdOosN87gqp
         WcNv4gZWY5ips+6x4taWvZHPNpJ31q22JB9kqdFPcww/PERfpcpbFPZonY6a9wVuvcOQ
         gX8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073591; x=1796678391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6qBnWvXuNgsv254/PH10aHiNhdatTpCIocjYusVTTos=;
        b=HmalEvr502xQlxs8MsSoPOZUVxeXxnv1r2QymXd9dmnC7+Ob9YPg/9kMBAwrcrqMvG
         avVhBiRdGLviPksnNWu/lC98AyQv6W9woze711NBphD492MS1bShIJ5Ib4QaNDvCQ6VB
         +YqquCSmevnPBEivzvPlWxqxhB21Swcx8V15Ho64v6tZtpHiY5bxdAm3NY+J9Wh23kjz
         QU54EZo4twvmiT/MW8shU3tDcRdTgq1EZUIolnSgwNFXea2+D+KMjYj01PRoVSYC66Zc
         WVJtu2DOt0C2rBdFKjwSHnztbjgg4LDBBD0XHbJ88XWZvGtqHvByiEFZDboku6MRMSMd
         WYnw==
X-Gm-Message-State: APuU4Z8BjK1POqsS6WlUD/X1CVWhshTezy9WPK6ifLEna1B+rJk+0Y0o
	iJ5aTI9/Su1h52azzXEZVknxPL4ab2FpyzurCQiE2Fra0ldJ558AmX8gyiFrC6op
X-Gm-Gg: AZFdTZfspp/1igvjOKW9l15qzJ07jJWwUJVVnkfP0hhZQdtWxwsUrpwWYVny/6RqWdf
	KxEwNPUoIzPl+O2cY7XfoZF+2oEo1Egk80cQ/lVCowQwUHsBdu6qMxMeDLxJniFmHlerA3rX75B
	gg/XvrK67emIzoQatqgbfMZ+YRg3Fe5GX/fknAw/eHaKdN4sMEctRWN7P28YvYRcHoYizQQiLPd
	n3Sw4JPmntVsU8Fc9WW3ggAEr8+yfK+natwYJpj0m6Me9xg7UGsYYzPkfKtc2XcJ66fAYSGjTkc
	/berEZ8KtB66Yh8K318pQWsgSjxO8GPFW+Ix+d1jbVPIqr6zuvlNHZg9T9GLFVSC05Mqth6BFER
	yjHoa8KogroIiFQZLcRUtgav8fpX7UDDj4JJo1ddbD4Brt0+LK9YY9KG1L+B37bbnPhOrwVY/Kl
	9yLcGXC4qjELmuoXEZ9Ua92yCvnHiTABp2eh5npXRtuxW61CsxKcqpoWXSXu/9ltn5FN3rzNcT1
	qrXu8sAXSWWg126pDShHKR6M5Ful7GH30BmNL56rDnXi18grNg+fyCrE5ckC3uuNBrn96d33mKU
	6RukoWiwemciYLawplImzBR+AoZlCCZfn1RBPMEpR2TtgunPhiVfCdHqBH/OS4dEiSmHkOtwHB2
	/gPVtM/qdqjHVSY6qGClGpyF6sRwGDR3o6ltNkFNoUR8yy2uoxKm2vroE/VsAsP4JNCEt+uMFQe
	lvtSvVSzDqRd/+vRnF7ajTB5CKAntZMfNtF//b8QADFO/gVuieWRWauGZC9+38LuKmflr+gJdms
	Uz3D+xoed/HUWZsOJYqz06100CAxSkTBO0JLXAUsOoxpXvKdsm0yv1pCxmVizeiSbQsaMUF7q6+
	Tggm
X-Received: by 2002:a05:6a00:4d8f:b0:870:c2db:da2c with SMTP id d2e1a72fcca58-8d7141cf1d8mr5460370b3a.25.1796073590749;
        Mon, 30 Nov 2026 13:19:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm18661274b3a.2.2026.11.30.13.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-filesystems][PATCH] ntfs-3g-ntfsprogs: upgrade 2026.11.23 -> 2026.11.30
Date: Mon, 30 Nov 2026 13:19:48 -0800
Message-ID: <20261130211948.1887491-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133614
Content-Type: text/plain; charset="utf-8"

- xattrs.c: fix a build failure from the changed FILEREADER return type
- ntfsrecover: fix a theoretical 16-bit overflow in searchlikely()

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-ntfsprogs_2026.11.23.bb => ntfs-3g-ntfsprogs_2026.11.30.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntfsprogs_2026.11.23.bb => ntfs-3g-ntfsprogs_2026.11.30.bb} (97%)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
similarity index 97%
rename from meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb
rename to meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
index ec4b8e8919..f29ef108d3 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552 \
 SRC_URI = "git://github.com/tuxera/ntfs-3g;protocol=https;nobranch=1;tag=${PV} \
            file://0001-libntfs-3g-Makefile.am-fix-install-failed-while-host.patch \
            "
-SRCREV = "a0cd6f5ade9a496caa967f748ad75f7fa99323b5"
+SRCREV = "76c5f3de5103c50889c7ad1709bb423139489eba"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
