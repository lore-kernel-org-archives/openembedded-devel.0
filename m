Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3926.1797998964529045967
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FP+FX2A1;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f738ca2c22so9744255ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998964; x=1798603764; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSTAxlz4iFVMoE++b/0Oh8QUOYr49QJ0X+1nQKOTero=;
        b=FP+FX2A1qwAwFlMol72WLSNJ2ZrGzyOqmzWsQ7OTVq6GujevnYTFZCKDHxjA3LjyYt
         7xaNhLjoEOfmXuI+IKHaVe2O3NNvJoQEXvbk3d79VJ2tLwu/W3wX7/1SczN9D78oITc2
         rydNYYF1XcaH+S219cW3/Z4o9wpGd/TSJ1iPxNGRUy2XLqj6g8GPiuoPc8v6VnJ2gQPC
         9u+hJ37QYxX8oDOenuCjUT6m4nuMcdZEEaoeXEcbcXnSLgXaZXFuWP9FoWik0OShjoZB
         OfXcWcbDG8LeyaYLEA4YFAEP9/+li0yD5OBWNgdBHEBB9HN6O1uDQXoIW8ogWl1kbz1X
         blfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998964; x=1798603764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSTAxlz4iFVMoE++b/0Oh8QUOYr49QJ0X+1nQKOTero=;
        b=bb3WCHQhr1qS9ieco/z2Zg/l/guT9rpAG944WqNEL6qbp3a2Qdv3PBe23Ba4SZvihf
         2Zp5aDUsrrpqsc0x7iDfJ7hX3NsNHNFZYS4fb5Yj6512SnSzSRoLHDr7WjoqLpmrNpid
         BMmVUKMUjwSsBQyeAA0iC5Y/xRlQy5vx0xDecuWoTMCcdOcGYHAfD7r6JNeWAwwGNXta
         hSpYO+LLjk/T0m8A4NBoa+pomIAfwqQDaq5qjrZpTCwxxhyVcdwYG8gI/tYmmwwFexp5
         0QLKmOH7CDoHrRknJlxbmnkRRibRFMSYp3XCunZJRH/rhDviMH/bhskL3WoyK0wHY29C
         P8aA==
X-Gm-Message-State: AB4q+uFpkJPsBJrc07OBqVW5cDtzMnE9AwYbLNHcEsCfPcmcGoVA6OxK
	Zya5VJDrtbB+7MeVIrkbBC7vd7KAjlM3jMqyM3L0gGthfcAaHqjvF6psY4q81Q==
X-Gm-Gg: AZFdTZfEvwZcXoCGfp+yKUWCUK2AUcBPOmWhFQgfgtE+UCMnNquxOWfnJEcSEs44Nwh
	XTHqq1GhWNvHFTiZLkJrpC2eOisBwLQXmCtGMWmS0xtpYYoa5D56y46I2qj3tqF1Sp2v9/qGk6s
	40swtUpPHz/KSsXWMCU1a/Ly6YoN4kzIDv9eIgzC5I8i9jd2OfdXMIP4uufynF409dIv9NvMJKA
	chIsl5c1vUevJalyt+cy1w2sX137vbf+Dm0zhpQ7g5IKjHaUOD/mpmnGlQhSCvAHFTEzgVGyEZ8
	OzqIyn9FtItWHqCr7xjlpCLrTMl6Ef+loEculmmi7NNpA1f2pLN/Tb98+pV+GGCI6KXotRtwE+Z
	LqnqMVa17ovJM2179JSt+wJYLlh0RtGJCy6rOeeWmtap5aKJUkymV3Lrv61T9/uUfAXJfR1lnwX
	jGcknew+sotba2VD2tg6cmbi8Z34h9eh84fCAetJs5LZdT1F0bapB50EA8R/UAUCqjsn6zj7wZd
	eOZ4XfPJE8SAfbALWPjHEl6837DFzsPHe8wUVeZ5suomHy5tWG6HTnIzHkdTEXvtIkg2HmGiPVU
	dM9/4hmVAlrYtFQ0aoHQIrI2EQN3ZA00a7u6qaUHIwDY/nh8CgYn4KhnWpIGru4sMhb/I+uk34/
	NyYfC6AlHJd/i0ZFS6fNhFOE3/rcf7XU4qm5a9jD9eTJRwg==
X-Received: by 2002:a17:902:e84b:b0:2f7:6094:2dbb with SMTP id d9443c01a7336-2f7722e6b46mr40435955ad.19.1797998963764;
        Tue, 22 Dec 2026 20:09:23 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:23 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-filesystems][blacksail][PATCH 36/39] ntfs-3g-ntfsprogs: Upgrade 2026.9.28 -> 2026.11.23
Date: Wed, 23 Dec 2026 17:07:30 +1300
Message-ID: <20261223040733.814184-36-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134929
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release: validates attribute list entries, MFT record header
areas and mapping pair run lengths, among other fixes for security and
non-security bugs; fixes many compiler warnings and supports recent
libfuse versions.

The release tag is not on the edge branch (or any other branch) yet, so
fetch it with nobranch=1.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 070321fe48b8d9d299a21af38a08d7381de4a016)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...ntfsprogs_2026.9.28.bb => ntfs-3g-ntfsprogs_2026.11.23.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntfsprogs_2026.9.28.bb => ntfs-3g-ntfsprogs_2026.11.23.bb} (92%)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.9.28.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb
similarity index 92%
rename from meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.9.28.bb
rename to meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb
index 795afa3b6b..ec4b8e8919 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.9.28.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.23.bb
@@ -6,10 +6,10 @@ LICENSE = "GPL-2.0-only AND LGPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552 \
                     file://COPYING.LIB;md5=f30a9716ef3762e3467a2f62bf790f0a"
 
-SRC_URI = "git://github.com/tuxera/ntfs-3g;protocol=https;branch=edge;tag=${PV} \
+SRC_URI = "git://github.com/tuxera/ntfs-3g;protocol=https;nobranch=1;tag=${PV} \
            file://0001-libntfs-3g-Makefile.am-fix-install-failed-while-host.patch \
            "
-SRCREV = "7f0f841fc52cf719106c5c93bafe465004e36816"
+SRCREV = "a0cd6f5ade9a496caa967f748ad75f7fa99323b5"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
