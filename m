Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11628.1796296569888241912
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=USor6Pyt;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd69954c755so10322385a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296569; x=1796901369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnkQUjliH0EXvaQPivdCPrA/AzCEFxJl9xtS+0+eJRk=;
        b=USor6PytzR+V8HEfhD+d9Kkn3oYPNe7XBhM0iFZGmhdazKV2Z75X302iK/oEkQc6B6
         FPcGFvw+axvCj/2chL6yjWnbWOrL1VMS9tqzxXjKNjS14BzfWKa7QXi+zT+ozipdM2iZ
         RnE1E1Xf0TxDaCXLOAtyKtKoLs3hJlcnCC61bukkSYgTsQ8Rst0m8A94hMvrzGIRsjIc
         MnRK0rnucnOx/TRGdeD1B7iTqz6p7rbOGgelkn3gmzdhqtN029Z7R27k9THhb7mEcyCL
         ZAw0TmIJ7oQT2toBmGYeF9YlQU4XfcYYWZdXsgDTlBrcOXNsn2zlmqfBOoFCkcfS8GNU
         x4pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296569; x=1796901369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnkQUjliH0EXvaQPivdCPrA/AzCEFxJl9xtS+0+eJRk=;
        b=FyPGLvvpdXN2Altg7P6/Sar5949IZT59vb8U8ZgGT/JrKw+uIACy81ZCXG3j75xlpt
         QCM37YvWt9BkMIbTU/fujD5QJ6ZUm7rXNIl3hwAlhI3KpVp4bqjsSN240UyY8DoB1P92
         cl3k79SZcusKQc7QnrtrSPu0zTc9XD7xpjvShJwEY3UmTPlagSfhlC7YsAB2JAdgwqX0
         wBeNV0Em8uWOwoorwDgSdCC/8h4yFgOwltx8YGI4c+q+24sgDmVHWL4p8ZzdKWh3Fzs4
         Y58vxEuAHf7JiM5jbxnizuUoMskuZkkelat4+k2Dx+I+hf/dNHqTyesBwLdS1SyqlsJx
         9r+Q==
X-Gm-Message-State: APuU4Z8Avm786yBrLgX6KIuUsaYGqBHeVXWznMjSVFM6YRWBggDa7nWP
	yncHlECio5qOUq9hy2MgzXi+QbJEGI/tfM2N5tzHhxRKcQg3Ju59hWa7gpadg8yR
X-Gm-Gg: AZFdTZeBaP3KEsT5MNQWKkFpIC8gnXSkMLZnDAw8bIcKNoMmCCmKzsKCqPCQUD4TnXe
	zyXa/WxDG2kFlThBAOFBeWtjvXXlBqihc+F5ncpFRZE3/eql0n2gU0LGR79AXkzhfZ5l2hpIasO
	Z9YF8KwVg4bX6hXokF2n0Zs1e8jlYp+sBUjyv+LnzZOTFJ695nHFetVuXo/s++/h/WA0RkROKHC
	Qm5JQO6ULj9TIqZb9wFUH+46O6RqanzK2P1ItEN5Rfa/zaT+0YdlZ9YbY/d/F68ji89q7axyBNE
	XVtZwXQH1VI1RFkzesi3Dyzz2TpsLLOgVh66605ODSEsJHgctzkP7mKjuiX+OU5+aGeo4KbBT/h
	6Mt6dT0/imHfBVOu4YwNkTk5BYHW79xM1QtdUzQpo+fmAiwmC2b+grPpFYL+4UAS5ciA1l99Hip
	PksAyWpAM5a7IKuR/0RF7aQQnmj/VcsrLRr0XIYZ3cLvjtPX45Ps1KK4GOSPT08a2SUCY9PAOo0
	L6xD3kAb4qaYPfhcZo6fpRaXiW85TLMBjOtO8cBjw5Plvhe8J6m4LJ0aJ6+sxnI9OCXJAxcnGen
	9feQmpxVw52fUf/NTS4+7UFOjO5A3YyQVwCZQzYfd8IeyCkemolXLgDvKCkNL1Ju0Cy+dU9TYeq
	s72eVCTlTf4cQMs7X1rDubRQ6IVlDkyeUgaSbc8PRRW8=
X-Received: by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b41cafdc52mr42780269a91.44.1796296569239;
        Thu, 03 Dec 2026 03:16:09 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:08 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 36/95] pcsc-lite: upgrade 2.5.3 -> 2.5.4
Date: Fri,  4 Dec 2026 00:13:07 +1300
Message-ID: <20261203111406.4182597-36-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133926
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: the systemd unit no longer uses PrivateUsers=,
fixing a regression introduced in 2.5.3, and a polkit bug is avoided.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0623a8100439cb106bb95d3ee22573e95dbe9362)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../pcsc-lite/{pcsc-lite_2.5.3.bb => pcsc-lite_2.5.4.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.3.bb => pcsc-lite_2.5.4.bb} (97%)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
similarity index 97%
rename from meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb
rename to meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
index b4494ef6bb..c9f41b5e21 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=9637dc508442c2f458df6444fca97e09"
 DEPENDS = "autoconf-archive-native flex-native"
 
 SRC_URI = "https://pcsclite.apdu.fr/files/${BP}.tar.xz"
-SRC_URI[sha256sum] = "fe2bb733ecf95e52768907eb00da9f9f3daf180960283e514a05dcc090afa3bd"
+SRC_URI[sha256sum] = "23b1c644ab4f13269d3a9ff26734f473f622deff6ed60492171a9a25f603f078"
 
 inherit meson systemd pkgconfig perlnative useradd
 
