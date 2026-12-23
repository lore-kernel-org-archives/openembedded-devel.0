Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3897.1797998967355826857
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MGCj22PZ;
 spf=pass (domain: gmail.com, ip: 209.85.214.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f715bcb8fcso9895595ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998967; x=1798603767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYnbclVfCk8PaHJz9ezsUfbzmSZoM4x407OrksfuHGM=;
        b=MGCj22PZznMJJzgxsrftWm/5+bozxIBdehahsgOCLy3TtN2TuNX9D2AlZftvrGW35Y
         K5hi3kxl1DcyE+DzxnmyGgfkfmCEX2iVzJdbiyKi5EEcMw21W1cobL2YH40nioDmu9/8
         gxkB1L5uvtO+IuLf+YiSR1N7C8II3gvo4rFVaVpATRdr/Bee5Ujg5qAb2Rlz5R0gDgq1
         MGLJQAg2UtkmjHDQX10MW7D2UJaeKhLUFfWtvNHUgwxsKLa5lRV/ChTk9vCMvYmg6Uk8
         0Vh4nmST3R4f2uRfAsYoklz+bqsbFQW3SJaboLZu7302DkTjRzn0viMoCDVB3YfuDH9C
         Uv4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998967; x=1798603767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYnbclVfCk8PaHJz9ezsUfbzmSZoM4x407OrksfuHGM=;
        b=nKeBrcibw3r3pedrgtpcA7ATD2bYbOPiIfgPiKAZlyhob6JxqIOmVWaBvK6RJgvp3R
         COa82jynh40/2BQOy6eXvVo3sAD++4NGpq4llz5lmey+YXEEuXUqivpY8L2SP8JMQLCA
         XsWr5oaHYSTzuIqdK+4zAAbyFYtpUrmm6Xga/NBaD9qebGFvIoJ1cUngFzCRyv4oYscS
         uijsZyNokYNU4GGBl4eg0uokxle0pg4FyQmZQrAK0BShKAqTPmo+JTm4WlpSZ+7AE6i/
         ql+8825A6u7V7OabVCGr/TVfafBW7Vo3t6pgECoPtr+FwnPHCw0/GAraLgW7e+wkQvqu
         2qPA==
X-Gm-Message-State: AB4q+uEbJ7CbVqqeYrcPkT1tFE/LuhjUjJ1Ue1Gru1lFJfhop3cxffBY
	Qgl8444tFaEov8UA/mKVBz/7jm0bbMYUdOXyCPLhjLSsLu5aXXtzS+rxbLv0Cw==
X-Gm-Gg: AZFdTZdceuvBt8WfKir8g+NxDoUt6e5c/JwgrkV4YGvGCl3w5Dx4DyaN6Z9PBXLc87I
	VkBmZicSkonsT6LOapC5hTXzfOJb8WOPoMs/uGru4iqu4N2CHnKy/6l0vU3NuY+GYlqRFW1N7fd
	9cc5cUDiZ2n70gweIejwuQ4YCuPpspHMX1nXP0kVWoR4SFvC4JfwPE8Wd8zQ0TPlgwYPo7+IyNe
	THcMAp8YjsrwdlKhkWHgB9cQvHje+McFU1X50QT45r1z0eBrCrGdnHLfJjet0md4sKYulZcBI7G
	qfKkdTOB3wTvjMZiVOyF0Gr+gu8YzG7c5dGKMVJcSVDGcdD6j81ZEi2j1DJozpfagGBXqWMyFG+
	TvbAA5qIbhZieWS7sNhwb9GRppXQs/pY83PdR6z771jB6Rpzkob0PFkv0tk4RnsOOUyLQuxgkNW
	l3WBHj26vBNOAyzJK2Txe3jshBUhkpxFUmXUy0RtXkgD45bewpqcabtCe3t5h8iONQVZRgH0hHn
	mPuaWWHC7NyfxOVCFfFgnR8dO7JDGN8JmdNzWcwGS3xj3g6VFXQBQA9g/JHCyAY+tklc0KTO1G1
	SDiQaz4kINhlkeXl6VWHKRB5V9ZSVBpG8yutr2c8JYooRv2q9zMdSYEdqKYh1rlgcs96Lsg0Aeb
	XWpkWBFVRzNNuSABvIUEoj7MQTOyWLgTYaCssDBd0EJHTmw==
X-Received: by 2002:a17:903:3783:b0:2f7:77e7:aae3 with SMTP id d9443c01a7336-2f777e7ab1bmr43651335ad.51.1797998966737;
        Tue, 22 Dec 2026 20:09:26 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:26 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-filesystems][blacksail][PATCH 37/39] ntfs-3g-ntfsprogs: upgrade 2026.11.23 -> 2026.11.30
Date: Wed, 23 Dec 2026 17:07:31 +1300
Message-ID: <20261223040733.814184-37-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134930
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- xattrs.c: fix a build failure from the changed FILEREADER return type
- ntfsrecover: fix a theoretical 16-bit overflow in searchlikely()

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a79f10dbf4645b4c45cdfd8c1008e687b53ec2b3)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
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
 
