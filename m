Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3898.1797998970290927586
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fd1loT8l;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f5a03b2257so10521425ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998970; x=1798603770; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJQJUsTWaBx5qiTO3Q6TqE0Iz5r1Yxc4Z81sODMKmdg=;
        b=fd1loT8l/pVe1ZUiYHc3mxSYgGgQfyD9k959ca6YOKQPJBUxeopCx8rqDMo+4H9eQt
         BRDZ3h8IAFKKwa3fG+JvYJoGm9bRVDt5Lv2EX6j6/F99FKkszoHiZVWuDr9VV190hp7/
         fD4s1D1hgllwlRB0ffOM7GDw70MgZFTka5bmKCqccLRSN3fCcTeOavW3L3nftcmYOtd6
         hvEs1aLmYtyThLqJE/3Bgm5FBrlGfUpX9KFOg29+vO3ozdiKqXaz08HoZEyv5KLFaEdT
         mRH35iPV2swiaMAxm8exc7LB2n0bPIeS+EVXiMGE01pydM5qchpu/HJfK+mJ9LCJMFyL
         uTBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998970; x=1798603770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PJQJUsTWaBx5qiTO3Q6TqE0Iz5r1Yxc4Z81sODMKmdg=;
        b=GMfFOyWlbm7O7mSb1f8ilSACZljPIxFvdUnsrCdlpg/dpRalApmqrz7xsbJRT2jOla
         mNGBRbr2K9JSsyQWt6oXFBt3zLPiaZP8DBpBsy2vxt4qFGkktOYNCrn3tqB2NAen/FwM
         3Xn9LbKj1f0eB2gghVQcRB3XIUtNkgK11qF0qGC8xsmYdJE+GoImu2UKoVeEvHKRgacq
         k0ygDJYuZY5fheF9CTcqFlkisHxyk+r0YXtrH9juTZAPRb2BDoCnzG0HeQesNAPxRDtc
         XvfwIDlJvf2yXBtFP71RDH4csavA7lZ66BtVVUwepdGIM0eV7PEiapGDNHIFJ7Qbg6nV
         NB3A==
X-Gm-Message-State: AB4q+uEv5QFBtBKdj0YI2/5Y01CI+5Q8givElbVKhrNN/kAMubN6j76l
	9Ufp9B/GMcj6T0zykI1y3Up7hSdThH0cL2kXRn3eO/1T5QI1d8VAMdLWqNMA7w==
X-Gm-Gg: AZFdTZf0WeVu7oGNvzP6+fRDRkDM3JpdrfEhTb6SwRD8/GaILgxXAYDJ/TvZEMuTbPe
	IYKNrmwgw1RKpCfwOAEOYy3fG2lP3MqoIy/gJ1KZaMKV2nNgrdzRXUGfR7NcsLGr9C67F/3+KTx
	p7Uw6C+Ra0d2hX/hDoehUpZQFs4y0gc34B6nL9vVse1WCuvrxjyrsjv1MwHwid2BeR0+dl0bnCX
	FP19Te1oauoJBoB4z/gC1wl4LQZTXt4Ah/pwlI4xr9azrGxePDFqm92gQrzQn8Ttq0hBtnAzw1S
	cs6n2ckl66BGAMg82CoVpUK3KyclUeyXdGatjItAiHpvxxFHmggrceQWhrXN6D8/se/NSjr3mBJ
	5F7dUWJH71UkDFxHO5hNCUZfqjrGhSLGlPxn58dV9iNS357wk+yko6Sv9iPLIJpZ3FuijCYW9Jh
	aYlfX1D0Mo17/QN2eFqTlg+OetFYd+SdazriYipRFf+bTASx46+tbIB2TsKVy2N2Gd++ayxlerU
	sb/FKb6BUsbIZWUIYRKaHl3yUQ71qkszkPcJ2vwZVYbs/1kSnQhmkX8IpY6p1HEX96m2UEhRxu2
	c1Ob3M1wdpUbav1HLTxDzBf/DO8rVXNkBxLj/xh+N/XPYhdboH2HSlvji+34M9AjkVdv31/Sp8x
	Jt7hn2ReFEdyLZSl1WKTNQ/i/NW0uIoXn/L0k/UyGEC587Q==
X-Received: by 2002:a17:902:f64c:b0:2f5:45df:7d3d with SMTP id d9443c01a7336-2f77210da11mr38617475ad.6.1797998969595;
        Tue, 22 Dec 2026 20:09:29 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-filesystems][blacksail][PATCH 38/39] ntfs-3g-ntfsprogs: Upgrade 2026.11.30 -> 2026.12.17
Date: Wed, 23 Dec 2026 17:07:32 +1300
Message-ID: <20261223040733.814184-38-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134931
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:
- compress.c: fix two regressions from the implicit truncation fix
  (reading compressed clusters) and undefined behaviour in
  ntfs_compressed_close.
- lowntfs-3g: possible use of an uninitialized value in
  ntfs_fuse_read, nonnegative result on getxattr errors.
- Missing malloc checks in security.c, byteswap fixes for signed
  types in several tools.
- New FS_IOC_[GET|SET]FLAGS and FS_IOC_[GET|SET]FSLABEL ioctls.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3dd93290a5879a651e962a19e1623d23c3c90864)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...-ntfsprogs_2026.11.30.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntfsprogs_2026.11.30.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} (97%)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
similarity index 97%
rename from meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
rename to meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
index f29ef108d3..20b06174d7 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552 \
 SRC_URI = "git://github.com/tuxera/ntfs-3g;protocol=https;nobranch=1;tag=${PV} \
            file://0001-libntfs-3g-Makefile.am-fix-install-failed-while-host.patch \
            "
-SRCREV = "76c5f3de5103c50889c7ad1709bb423139489eba"
+SRCREV = "54f904ce9ac2abcbc357bc67cebc9eb521f34279"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
