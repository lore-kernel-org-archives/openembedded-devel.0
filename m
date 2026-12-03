Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11835.1796296593808598171
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g/HONkCq;
 spf=pass (domain: gmail.com, ip: 209.85.214.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f06ff94acfso71289525ad.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296593; x=1796901393; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7foB5oismVtkT7I5ByQUiARMU1G0chrqtlAGKOeKjU=;
        b=g/HONkCq3G6ghvxLznEL3+vdQq3Y9BiZxh3cF/4AMW1aPfK3eQFrkOM0EmRrwfxRTH
         nU0ij4v8DYRNeAo9iLiNh1U8xdmSOGRmxR/TO50zdhxpDFqG+1Ody9hGZqOe1Sg5RE/5
         OS91BUWdBqQryFCqNgFEJdIPydHZsCrZs/5wWTJhaAY4YeS+el4WtY09/O803GWhKAEd
         N5f8WQ1tylXjksJ3vhJ8kMWrCShfClqclcpnoDNBehGgfmKsaHd20Py7YrUh0fyTiUrp
         Chg0Qo0Kt2tYLnBtQQ4ibLf8hL8iYSjS2zwhtS1aOy+RiZSirmeB0wgWgIZ5Qb4itS7g
         hLCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296593; x=1796901393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7foB5oismVtkT7I5ByQUiARMU1G0chrqtlAGKOeKjU=;
        b=R384p8DPo2oPzf82rllQjGKBc6blJ9nPS7/EvO/6PevAiKnIRZHKgcFO4xhT8aUFXV
         huxhBTW9FVdkjMse/1Bhuwa4vxiEELbwAKgEkTHjB3XuVruRroj4Ycq+wR70JqjLmLWT
         AYDy95FiQcKYd05Xyw8HCBs4/Mg5I/8tAVs6l51OwYiJFVS0Sy7tOWodnEUOtVmo+t5s
         9aKTCaC8rrLvh/+VfxMK6PPJLKpa2VMKnb+oLACMzikTD1tPoAL5mlXh4yPBqqGU1H5n
         xd8Oit8LEgv2fMfabICfJrDuHGcQdJbt7RM15TKD0oNRhyvQgRtbP6I8r6xKlb93sdN4
         fQwA==
X-Gm-Message-State: APuU4Z/koYIwsNJu+t697bDzQaI28HVwGU4iwbS9yAz9s1ESwY5xs4s2
	nkX5DKgjnHKp7TG/oU/zEPeP+2mhPzjJZQNChScI1f8mrsoB9d7KDSjZuxVXAUZZ
X-Gm-Gg: AZFdTZdQFUDkJBhljgPWicvYbf7m0Jk55RRM746KTAu1TjtW1Re9RFB992SAby07v1M
	f2ouLAPQzmHo/5lNf/iXnMMGVXkQTTr/O4ZUH0NwnylkVNhwRoFYk/wJ4RKZAsKEHlXwpBClq9e
	H+AZKy9ObaBtZWbckd2kAQWQVKGvINe3d86BjoXvmD8xbyp6KDRTdwSZs5pN9Uc0FzPUsAXzkVc
	lHBhhMSrKpmCUFIFsrfBCQcbMP6J8hKKizF+ydyayS2X4DYFV5kbZkc3wJbARO0LO+6pk3LVmgI
	cayikdY3l5rB1A3msUGwGjpKqnvUp0WKnT9nhhDpC1RzV2/y7MefQue5iythaDe5cCU0mcglAry
	T60OmqOfSoK6p3T/Py92lpGGaevCmzMdiL3VC8YrZDNxEHMft/tMagD7AcpC3/v2XKaTus7ZG/8
	fWoZVvnuzuDw8UqhLpALNEYFonLcGE7XtsMNmf1+g4egBW1YN6qgQ0sW6ANFdKaE+1aGGgxaVxN
	HlGAlCvFtjjVO+ROupvqo0nVqwkp5oZDiEcqqJAfvly3qeY+YP0Scx8erKWYy9XvRu9hxyVaYkm
	MT2fYgW5U6YQTLqG5ea7J1jC/57WO0RCLua50QCguSLB5fSIgNEDOTmK0Jmljle6KEfs8wgAGa3
	bXB1S4notQBFtragLitnt6I/nEnCWVuGtAb5D08SRfj8=
X-Received: by 2002:a17:90b:2cce:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b41c982ee6mr43463032a91.46.1796296592623;
        Thu, 03 Dec 2026 03:16:32 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 43/95] usbids: Upgrade to 2026.11.25
Date: Fri,  4 Dec 2026 00:13:14 +1300
Message-ID: <20261203111406.4182597-43-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133933
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Move SRCREV from 5de142744250 (2025-12-13) to ccc5a57d8491 (2026-11-25), 3 commits.

New USB ID database snapshot from 2026-11-25; rename the recipe to
match.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 2e224be06c8d148ec29559364b2d39a1a3ac121f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../usbids/{usbids_2025.12.13.bb => usbids_2026.11.25.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/usbids/{usbids_2025.12.13.bb => usbids_2026.11.25.bb} (91%)

diff --git a/meta-oe/recipes-support/usbids/usbids_2025.12.13.bb b/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
similarity index 91%
rename from meta-oe/recipes-support/usbids/usbids_2025.12.13.bb
rename to meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
index 27d88ee541..a88d99bbf2 100644
--- a/meta-oe/recipes-support/usbids/usbids_2025.12.13.bb
+++ b/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=84dcc94da3adb52b53ae4fa38fe49e5d"
 SRC_URI = "git://github.com/usbids/usbids.git;branch=master;protocol=https"
 
 # December 13, 2025
-SRCREV = "5de1427442504bc8e28d35cca5397d64ea177456"
+SRCREV = "ccc5a57d84913b05486abf86696d36f7574ba483"
 
 # The database is published as a rolling git repo with no tags or releases, so
 # track new commits instead.
