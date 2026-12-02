Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30611.1796191583906701940
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G1vZLqDf;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5786e099cso13080214c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191583; x=1796796383; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i5r1MGGzDDIlqY+2hu5FtkLbv3rWvZnQfuGHsFOiVjg=;
        b=G1vZLqDf6YdXSVl+efPFA4p3A9Rkq6vXd+W8aXsFXsJxBjGHG6ZmOyDx8C4JlnfprX
         VD7izcfRlNpBfMSO0x30d31lXDH/aE6GDgn74cAYgxg5LOyUnBK6FSTfrELLVhB6560W
         dENJm96Oxiar1cXXQOV5Q2LR8mxebD8pTEi3LRqjl4qiYhSMOPJrrw5AmqOzxM72Lj8e
         ZNkhnBXP7X0K06FGjqZXCuU4jCIK2Xla2pVrc9Lm2E2+/Pq7o+9SA1+ItkVqb5+U/YFB
         OTiUsFg5OgXb2Z8mC2tTiWw3xvhR3l/ESBr1DQBsmWAc0OIXDxdPwhgSAiKu/5yaYnv7
         nKSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191583; x=1796796383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i5r1MGGzDDIlqY+2hu5FtkLbv3rWvZnQfuGHsFOiVjg=;
        b=LKBdw/h86SJBxR+LfGb/cAyr57xjREKtx2PU5jqUztnlMjDNIRv+xSTHGLDVXY7tlf
         04Dd3Yc7axV4FsVBTjX5LgOQmdEGX7zs5FB9W3cYen4cbavOJxLZy2SRy3eVFd0DxrsX
         zy0tO31YQ20L6d8ww0C9wo9dT7UJY6g4GSr99ipWbyM/Fu8yXi3c02feB+tcAFfupH41
         pNOMRUG25ToKDxmFtNnywJDc0s5+55XkjzjqDy5ux2A5GTY83KcyyYu5IajnUBKNR9Ub
         5tgmrB9bhBje13lvrE+fWQn9MRAa9ZjK760dOLcjkraVy9TnjsblmX5ZmVBlaKwsuZws
         dIAg==
X-Gm-Message-State: APuU4Z9fsKZZysG7KmXi6I2TF6sjZXRDeubuCPFgGGqMosi0o0vQMVAn
	jffIfKEW6zPI8/H/gCEmpjpEibyF/WeRk8mgi+LXx2gYI1Ss2iO5yytE/eFG19rk
X-Gm-Gg: AZFdTZcXrJHrxuoWRkxxBcnMRK3t2gkraSz3yLaEG5zgyGIgR69IThcTnB90EpvDe8E
	fpd4Euti5dJPlUBG8FVONydLank4lVKwg8u2CNhQlzz0bPyJPy4Sl0DKNafsP6tRYiNAkwlMoU9
	zYLTcjta2lu/9pl3jx0JudtHQ/DlvMkbtGQXW+GpJ//SzkAhcoRj0He/5lPTpfTXZBYGi7M2UFv
	CzEOgE2Iv2LlPnn7timWfkG+8Mh8u6c+lj87RtB0jwqOeDjlIlozGfk9MJxVXYBpkjFMAZyZgHk
	5O5U1nM0C93iYbN5a8rxGe3W6D/0POyVEq73GKiccnOvrudTQPkktx+p/IAQ99ckLxQj7P6HBoY
	n09R+cX5GahhXMjC4dCpjkup7L+h2uSMhDfuYRw0UILLbC/ISk5Bi8+6xuSGfWADZJNpOnei7nK
	8rYSZ4GOZQFpIEYGVKMcyOH7NisH5SJMbUZPCnV6wZ4rtI9pV+ypH8yy+m7KOilrIl7dGIxvH6q
	XZjrJurlHMFDvGbTbaycGmNXweSdFY3f2rGrVLVsEQMjJ2Es8BvXXp7uZc7KO5xbKAy3Mqe7h3J
	iLUYKgBQjyzW/n1stwujMyyZ8KRXylQMnWbhYoAl0IuWbNcvJFjrot23Bc1rKcyNwFqPfpXdQZP
	YbU4uW5I5Xt9HyEjukRHBwzVWXlor3IGhT7nphaXVEHsPrKMzNVR9WEpqGQRDHnJOyB998yyI30
	TUJi/exUsN8/3wyKg678hfEkQ+oDbIaHvuN8/8DrqQ8cFtEOeKDyXKorPp2jwikec9hzoONTgZU
	xQyG/+IbXrr4nmDU51xQgCTxPU9Wjh6JQ+/6sg2NEDeJwb2Iw+xPQ7Dk6wrKpneWwOW62WHfGQq
	DjSDzEPLyq2DCoLwigUHL++F2Q==
X-Received: by 2002:a05:7023:a8b:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5568feb77mr38582529c88.25.1796191583226;
        Tue, 01 Dec 2026 22:06:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 10/12] ttf-takao: Use upstream's version as PV
Date: Tue,  1 Dec 2026 22:06:10 -0800
Message-ID: <20261202060612.3378528-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133820
Content-Type: text/plain; charset="utf-8"

The only Takao release tarball is TakaoFonts_00303.01, which PV
003.03.01 could not be compared with, so the recipe was declared
UPSTREAM_VERSION_UNKNOWN. Use 00303.01 as PV (it sorts above 003.03.01,
no PE needed), derive SRC_URI and S from it and check the Launchpad
download page.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{ttf-takao_003.03.01.bb => ttf-takao_00303.01.bb}  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-takao_003.03.01.bb => ttf-takao_00303.01.bb} (79%)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-takao_003.03.01.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-takao_00303.01.bb
similarity index 79%
rename from meta-oe/recipes-graphics/ttf-fonts/ttf-takao_003.03.01.bb
rename to meta-oe/recipes-graphics/ttf-fonts/ttf-takao_00303.01.bb
index d14260bdf9..5c6608a743 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-takao_003.03.01.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-takao_00303.01.bb
@@ -9,14 +9,14 @@ SECTION = "User Interface/X"
 LICENSE = "IPA"
 LIC_FILES_CHKSUM = "file://IPA_Font_License_Agreement_v1.0.txt;md5=6cd3351ba979cf9db1fad644e8221276"
 
-SRC_URI = "https://launchpad.net/takao-fonts/trunk/15.03/+download/TakaoFonts_00303.01.tar.xz"
+SRC_URI = "https://launchpad.net/takao-fonts/trunk/15.03/+download/TakaoFonts_${PV}.tar.xz"
 SRC_URI[sha256sum] = "e9871f72ac69acb3e277aebbee7ca01fbebf54800733e29fafdc46133fc3552f"
 
-# Launchpad project dormant since the 15.03 release; the only published tarballs
-# are named TakaoFonts_00303.01, which is not comparable to PV 003.03.01.
-UPSTREAM_VERSION_UNKNOWN = "1"
+# PV follows the TakaoFonts_<version> tarball names on Launchpad
+UPSTREAM_CHECK_URI = "https://launchpad.net/takao-fonts/+download"
+UPSTREAM_CHECK_REGEX = "TakaoFonts_(?P<pver>\d+\.\d+)\.tar"
 
-S = "${UNPACKDIR}/TakaoFonts_00303.01"
+S = "${UNPACKDIR}/TakaoFonts_${PV}"
 
 PACKAGES = "ttf-takao-pgothic ttf-takao-gothic ttf-takao-pmincho ttf-takao-mincho"
 FONT_PACKAGES = "ttf-takao-pgothic ttf-takao-gothic ttf-takao-pmincho ttf-takao-mincho"
