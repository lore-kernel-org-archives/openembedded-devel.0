Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3897.1797998898158137026
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=babwyr3L;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f76f7542edso10059015ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998897; x=1798603697; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsAAiQS/KX80S8DkZieOM2TGd2W+1ZCgjPRp2Yp1cPs=;
        b=babwyr3L9OeDGEPy26SY6FU7nViCiCnU6dVhvZlgxxna55fx9hlRqDkkGYF6Ht34bO
         WtNID0stsk9RCrInZnmpdqCCpbwA9s7AvlsGs6AqIDWVOqb7Z/My+Mo1+LWRJCFMMNND
         exNUTz/3fXT7SeiLByszHkx0IVUt0Xh50FcjeXY9gmhBrCeMy7BtlnQoyRhuBDhnamQl
         f6t+nFUBcHq8xpYwUS+nIvXPzMNoTv5bfIKY4XIzxbPXPiMhcIDg72LtvnQWCSEB2UGR
         zQSpqP8/DSmu9nop6AsJLu9wqmpeL6rmZKpnygUCt3TIu2+2B8FW6U4CEcMyZP85t/Uk
         QY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998897; x=1798603697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsAAiQS/KX80S8DkZieOM2TGd2W+1ZCgjPRp2Yp1cPs=;
        b=gfCktKb99x/dEmf7KnsZZ2MBg95QRqgdMAAuANTGgMf445ykRGMQCJKPmAWTv/aFjC
         JYtiuaj/2yxYFCnfVRvAJu0skKL8H6HOIVQgEll5cyUw3BXYx5ehqASuHgjHOW62UPqu
         1U2Er6nvF50Tsm3aU+6AyIGAC5Uy733rQ2eF5kxoHiPYJ3RYUJUpwAqelEVFIXDExMEu
         T9HnCRqTg3R6aQD7/oIAtnv7tppcDwtGPtbtVfnygrtgvLhdP7Dl5EwzduhY15U6g3hi
         dVMZhlocf+0TQ8kAgMWi4TvtHcUcC4S04w6VKsBZNzByDWxSpKW0KJP+PYaE0x9QiFfD
         qgug==
X-Gm-Message-State: AB4q+uEDF7xHwzs9hlqqyDFGbQMhtrHOzYB/D3HoFvQm1EeSg9UrCyJj
	bAu/hJ5d0//ZcR3GVCRLhDP6lHuTxoZwgIuxwTd9nnJdprXa2YAb1uFaPlyRHQ==
X-Gm-Gg: AZFdTZcAkcsm2WJ0RVBR/FwNc2212pQGGnXLWUBtobzlguaaVoUtUGwP5qwcRxXB8UP
	2UZkOvGTjTJ0hABb+/Gm6lbQ5HdtdlOEEVhQmj8cPOVeKblbEZPBUZ4Gk9lao6OE/99vTE9OAxp
	dEvxxY4ptI6SEl0IY7Ul2lUoqWdF6BLw8MHuqLbCrL0pnKYIO63RgT9HqN2ahpMrLgcZLvSXXkC
	oBf+zFKrt4s6t8bCeHhhM8tsVmIWT/kbVqo27KL7XqzUOzkDBNewo9NuKUbz5PwpbSptwneXOdZ
	m/neRWehLikZsMZHndLX9jRt9Exctoa5ryzj9kYOFPJF4DdOCr9Sf51gEaol1fQhopIgGdeFt0m
	x054WuGqYCc7M9tvg4MEbKB9tKoAkMi3L0QZPDPvn1Af4AKBggGczbb8ZmW+JYXecevR44JbkmC
	0ArmXYXDp00GUZSSGnkgHcoOfbJRcfeDWCHRai+wz2Mz/W9J07ygzdJxtnZz7O4DSIWQxjEbjEr
	WZ+RAcUGjmCHomjUVlkK1ddpSd+/F9xIvtuUdXCPeW8ZYqEeR8HH0oIHVUnzb+sao2lKYYr1ja2
	zqD3dWJxzy2QhVYD/CFsikIxfbj4BDSSoayMyueAXnNc82FwxeeLcQoEB3Lwxorr9Eygrlos7Iz
	WAMJChDC7Hmnt1v+/duNSsY1VMu0JFL6+v4yrk5muCpAq4Q==
X-Received: by 2002:a17:903:98d:b0:2f5:7f05:d4db with SMTP id d9443c01a7336-2f7723206d9mr38257065ad.30.1797998897493;
        Tue, 22 Dec 2026 20:08:17 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:17 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 13/39] python3-xxhash: Upgrade 4.0.1 -> 4.0.2
Date: Wed, 23 Dec 2026 17:07:07 +1300
Message-ID: <20261223040733.814184-13-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134906
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 4.0.2:

- Improve type annotation compatibility with hashlib

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4542e0a69b4c8c5981529bc6942b9e1ebc75b355)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-xxhash_4.0.1.bb => python3-xxhash_4.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-xxhash_4.0.1.bb => python3-xxhash_4.0.2.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-xxhash_4.0.1.bb b/meta-python/recipes-devtools/python/python3-xxhash_4.0.2.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-xxhash_4.0.1.bb
rename to meta-python/recipes-devtools/python/python3-xxhash_4.0.2.bb
index 4a9a995414..fd2ce3be5a 100644
--- a/meta-python/recipes-devtools/python/python3-xxhash_4.0.1.bb
+++ b/meta-python/recipes-devtools/python/python3-xxhash_4.0.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=c6a4f6d709b13927e4d5e9ff13cf8956"
 
 DEPENDS += "python3-setuptools-scm-native"
 
-SRC_URI[sha256sum] = "d55bf4ef10eb09b8b6866790e083d26d087d84caa3cc0946ba87c3ca7ecaf7b7"
+SRC_URI[sha256sum] = "af3d1b3cfa5280e84d8968e9f30c9eca75781db4915eb6d6acb0dd4fc93e0f47"
 
 SRC_URI += " \
     file://run-ptest \
