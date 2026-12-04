Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3858.1796409132571162430
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v/v2y2U7;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso266055c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409132; x=1797013932; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/MXmUg2tYuzzcGF4kVepj8qVGMublb80kAYQcF/3Bw=;
        b=v/v2y2U7Ph0I2T/E4Zf90Sm6mpUHBqpkj8IQyRJP0wFWRYsg2jTFRPccPkuy3fTqfO
         n9eBWKDLhkjFZNy0lAfBLDJDUBeLIzrsk2xb/5zscFnXiFo5utI/ms4hBqC8GcadwN3l
         j/WS7XvSptX21bGSF++otX87gE8utUzs+IlKRdEO6J8gMqNQq9QroYufadstVLvqtufn
         H9Bst7BMQa9k1vi2z9UYxbfiGMcvVayJNPn8ZkhA9h36G2fAgkChlgDES6dF64WQbQHn
         09S8RSD/ntANXuQcWFPuVOr5rXJ+qJZxkm0ZpxKEAj/o7gC2wKYI2/F+HwLLNe2HkgR7
         ERTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409132; x=1797013932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/MXmUg2tYuzzcGF4kVepj8qVGMublb80kAYQcF/3Bw=;
        b=ka11dN0Bnwo9AV6GWzUq/RebjpSyLA8t+eUzZYRpOB1J7foe8px5ncdp1MD1dQBIV1
         wdYIlj2o62nlHwb7Hmwi39QVo28nztczZC0n/APbY+O60C4VCOVgk7d7fyh8PWCg/OSM
         1fsZNFDk5C95BHwJ4xIIQ4m/Jp/Q4TXSvo56JqDdBo2sT7B6kRxlZVGSiY3YvOkNWGyt
         IZQUMc3sCvByAyRz9aZTZp9/0zQhGr47HJoxJZhbIdRQ2Z1u3sCS9M7svGJwtKAy/DlP
         SIMOULUCedUNo1geYnaYN6b6G+J1jKL56uZaUzwpzdJRHLMsFXGrmHdZESS8bV72gbB1
         C3Cg==
X-Gm-Message-State: APuU4Z9QGjod76Mt2xsBkDffHKO5Aak4jy0JPhG4lMIVyov2qDEggoHU
	1EMlPo7naSrdcy2HbVPVqETYVHaPd7+G6lk8+9PkdEvWjYkHCy9/mW5bkd/mvswn
X-Gm-Gg: AZFdTZduKtHqUW0+Ujv0HgdumqSX0HUU5c3kmGvEPqqtlmdPWWfqZHfdGXA/ZxGt2dK
	qdo3kqMR9EXhsqPk6/9iVBZZgtA3GC3TrcISJqrSA6Nqzo/1lM9Jvb+SfDmQy6kZ1/zvFJ/FSKx
	zSQeqbmYWq8k7JD1l2E1sm+9wBwkCnzmne10H97T0oq+1ZnF8EUFR252wnFmGCbLZj/HAxWRQMS
	ufsWUih/DCETFJ/bnUp8+s8pGU0Pkjbs8fB1rS2y2kXtbkNJoana6ZjwWZVfKi2s8pMos4ZpLG3
	W3ujaTb95iPkGtT+QcFATkjBjg8RsqIeU3jNNTASo86Q+07yah0EPZdnlhZmXUq6nxXXZCU3Uso
	aKYLwykqHUzTaBnshypTwd3EW1axkAvKkL8r1AgZjafWC4uwgxyAaEEyC2J4A7+3kTn+QA/AXrO
	DdkKlPIcjqDN0mtx2y2bsz+awk09WlTiOMfmqXxiJd8Q1E0b2QiPin+jglPXJH5b1OyfIJbBiao
	tARFUSR9qhbmjKu+M9nAinmk+UepC9CSPS6ZvWkIHJNHgVXQfLkFCt1uFxHTbaNl/D+E3NuNcOU
	1Ad4B3JFOEXB5oQIi1xD/14iY3HRZtyWkNBhyK7DYY3fsEKAbfSvrPDoNUvNGCtvydt5bZPzK33
	+XRLyZKYfsVfl+XPnhVknp1+7wVaPfRjiBG9Dv2RxRTTQEe4/QK3mnsLoAsEDvHvCRXURWZtTxG
	kiYdX16XWoJ8kSJ/uL5SUPeHVokx0BW6tjknZ/GqsF7ANSv9kZjZOXW7s1UQUPQSPgzLwY8eboG
	bMwMEhDDnbZ9b4c6aotzMiH17AkG6I+0yUY83+sMUQli3un7PrGOuB/v01llKio6s+ZODsvgGNZ
	L5yMeA==
X-Received: by 2002:a05:701a:844f:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b5d70e3415mr2870458c88.13.1796409131663;
        Fri, 04 Dec 2026 10:32:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm9222177c88.5.2026.12.04.10.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-filesystems][PATCH] zfs: Upgrade 2.4.4 -> 2.4.5
Date: Fri,  4 Dec 2026 10:32:10 -0800
Message-ID: <20261204183210.545995-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134037
Content-Type: text/plain; charset="utf-8"

Bug-fix release, supports Linux kernels 4.18 - 7.3. Fixes a double
free when cloning a block with a pending free, an L2ARC read-retry
use-after-free, a ZIL xattr deadlock, DDT and RAIDZ expansion issues,
and txg_sync busy-looping on a suspended pool. Adds
'zpool status -c phy' and a faster, damage-tolerant pool rewind.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-filesystems/zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-filesystems/recipes-filesystems/zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb} (98%)

diff --git a/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.4.bb b/meta-filesystems/recipes-filesystems/zfs/zfs_2.4.5.bb
similarity index 98%
rename from meta-filesystems/recipes-filesystems/zfs/zfs_2.4.4.bb
rename to meta-filesystems/recipes-filesystems/zfs/zfs_2.4.5.bb
index 4942e93140..8afeb991aa 100644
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
