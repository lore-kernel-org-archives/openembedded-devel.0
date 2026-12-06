Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2113.1796528413844564570
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 19:40:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NkRrxa/2;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1455377b3a.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 19:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528413; x=1797133213; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUgYz8Bv+Dj8gSN5lw6JqQfmoAvXRtHYXYk2KZh2eDY=;
        b=NkRrxa/2/UfHHWiFQvQD559pPfaHjbZJ0+U8iGW6NeTxTFxBKlXDEYnUXxqfkbq9Qc
         wlNgCs3Par1m/kg49s6mEcLBPlci97a3iPc2ej2Kql6LPRie+zor/DNeQE2A596zUypZ
         hJboGu2GJti+kn6pmyF1TPv33n8dgYrAzsA9dAblGHsGVm8SENRCTagGm4iOujZ+FiHt
         e+6LDIahQVAPVdxIBBYEXR4tFLwtRAnUnqhopuFipLdFDmncapjj6kBRP7+mW3nJR8KT
         XPDLLfCJIjUtCmNMu6JDZFqtaiwHNQlhCfRRX8v0PkljDJAXNRTEiFsgYYmSmxLtBlbb
         s6qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528413; x=1797133213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OUgYz8Bv+Dj8gSN5lw6JqQfmoAvXRtHYXYk2KZh2eDY=;
        b=hMGxhFTwpXJCugPwL1SYXCxKvzD8D0nj3+92hi66FGGefTy4bbDFb6DrU9S0YZ0jW0
         Oe6zsdsCj8PtvMM1UJEDMhftQuW8/zdIH8UFwXY4kKbhzPOHOCRmWz4QICzs7zlhya8p
         M0gNpu4IMXeF4xfJOBA3kBeOzUE89fA9r/JCKmvwtq6BED/ZddN6TpbYWevSvZCPJIJ4
         JIB1GMaXY8x4wewGufJ9tsE6R26VezBL9EFa3Hc2nc5sRLd4g3niWE0Qyex3WBF9p2pg
         If/tiuE2TJU0Mnreqp5AWbEyfgIGr9xhDivx+z4NnwRtkVj7m8OJiSrJl9TnmZV6AMqQ
         +wng==
X-Gm-Message-State: AB4q+uHzIng4LrhFQVeC4fY5pXDp8UpLKe4adzEuUCTIpiXINsCE+xm/
	rojoaG9G76l6C2hJGPOfnA4p0dGSLpua6NSiHEuoFTWxaKhhEYoeqVvL3jlvjg==
X-Gm-Gg: AZFdTZf4c7tXiJm8dg2dJcrPr4eMxw92uJZJOWXXTN29W8jh95/vfqHgs/VpMUxG/hH
	nhSgs8Du7XxdaIu5OgdK4VEH+EA77tFaIqLNsq3vQYnXJtS7INbc/+3BdvThxLHawtDvLVNzPhW
	qZTX/8Fr5hKgAKn4/17sjYOKRuwKutQP9949VPQp6Gv7TkTzAMl66rNQBZWzDEjlxTXl24kGaLH
	al/HC70uAe8nA2HniplqdIO9Q3BuZCz3SbOvoaDEsgKOelZ1vT3UNJTa3Kct/PuFDfSqpCJK6jm
	bUTTOeWgP012uNzQ03DAAGNUkzWcZ4o1HRtxscZK52ODbgRhkGaUhJixschsY4JXSuduKmraF8m
	VCI0wy6PU+s0nO2Xw4v1yVHTka51povqpVlUmi8nm1i6DON0i3xTv5RxnQSGI1VEP6DNeq+V/o/
	Ijl5AlxVkhImkIcj86sT6BcPbTgUA2xuMLeGZJP1IUUGw2a5haez9AW29UXYHAGZpk3I+lpHKBL
	VwNfYjEaIbuVBQhgNGJBWfj7+sNJcuzTmz/vdOGwbCPc1PpJPw9VqDDldp1h6El/jSKQnsN+tma
	vLfMP3Rtq2PpPnU+kxpm4Dlyt9zvqciZu3V+UgPlTKj8LjQEUoTJwvVVgIupIlpyUFNrLtbhghy
	NgdoSgJFDHwgft8Sqsc0Srw==
X-Received: by 2002:a17:90b:530b:b0:3ac:9df3:6b07 with SMTP id 98e67ed59e1d1-3b5e0652ad7mr6882723a91.24.1796528413134;
        Sat, 05 Dec 2026 19:40:13 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm10915161a91.8.2026.12.05.19.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:40:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-filesystems][blacksail][PATCH 2/5] zfs: Upgrade 2.4.4 -> 2.4.5
Date: Sun,  6 Dec 2026 16:39:51 +1300
Message-ID: <20261206033955.584654-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
References: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 03:40:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134136
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug-fix release, supports Linux kernels 4.18 - 7.3. Fixes a double
free when cloning a block with a pending free, an L2ARC read-retry
use-after-free, a ZIL xattr deadlock, DDT and RAIDZ expansion issues,
and txg_sync busy-looping on a suspended pool. Adds
'zpool status -c phy' and a faster, damage-tolerant pool rewind.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f7674f7b3ccab50b509b09a69cec5a19d26e6671)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-filesystems/zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-filesystems/recipes-filesystems/zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb} (98%)

diff --git a/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.4.bb b/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.5.bb
similarity index 98%
rename from meta-filesystems/recipes-filesystems/zfs/zfs_2.4.4.bb
rename to meta-filesystems/recipes-filesystems/zfs/zfs_2.4.5.bb
index a92efec541..c971616718 100644
--- a/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.4.bb
+++ b/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.5.bb
@@ -4,7 +4,7 @@ LICENSE = "CDDL-1.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7087caaf1dc8a2856585619f4a787faa"
 HOMEPAGE = "https://github.com/openzfs/zfs"
 
-SRCREV = "71a9f9578616a90c3c14bb59629fb4d31bfd68d1"
+SRCREV = "443d76f01410fe4e9365039b6950292a6a1d6119"
 SRC_URI = "git://github.com/openzfs/zfs;protocol=https;branch=zfs-2.4-release;tag=${BP} \
            file://0001-Define-strndupa-if-it-does-not-exist.patch \
            file://aaf28a4630af60496c9d33db1d06a7d7d8983422.patch \
