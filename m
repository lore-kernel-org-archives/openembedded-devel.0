Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3725.1796409136047375399
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S3YfbXFQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so1695836eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409135; x=1797013935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CjkB+vzdDm/3mSxNoQZ87dSyhhyBBZLt5TytoAZogyc=;
        b=S3YfbXFQ0OJpxhK3KRhwPN3cPc/BGUyftRidQQH+qx0L4vzK4la3v1EsIom5HZ6E/2
         kqowKGWhcTQczlKE0PAnTpcy592NjZXkLVvCcmkUG/2GsuAPuuyIUEJQ3pX+rTw9QJbp
         JBphXgOiTxSddsynLasyAK+UVImzaQjbgzSlf6efDetk74oDEVrczuIEukhEuhCpGPsG
         df2vqomO7YCcd6LtU1tqXSPNQZk0FWHvBiIeUBTn0sMMWxJron23ZE3GwDAcvz0+GcKM
         Y42UlU54kTSEer5iPG/lc9Wa7mDmLdZw9YCQGR7YXV3Of8XsnVy9TBJjpjy0rMuHJwD/
         eILw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409135; x=1797013935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjkB+vzdDm/3mSxNoQZ87dSyhhyBBZLt5TytoAZogyc=;
        b=I1OThriQ3fI29awq3yaH9Ql7tl1ousc4Ib1ngrfXwP2BFfq9ITbdGNpaPyH8ubgbwV
         ivmYIaaGBwOK1vZ1rtlQihSFLGBijPx0OwqPW2txHZ9eav66dgcqP+7gwudCVxfF+Lcd
         5Uq0WCl8JXaSIEdHuw3Mlu2j/c8rRoqageAPX+1ckPxVT5ZoLwnlM8syOhvpXgp51vxO
         OHO8dIXufdaNvKrKYqdeO3kKJK5srtq90hdDeopiZm5bRZLSC38OTaPJru2wC7IR5GU3
         swTwiNgPiV/m260tWoSrZX73Pnn4gvE9Rf2TOKHdATPtlfSh/FQIN7Ce/ElmI3jXllmY
         JjQA==
X-Gm-Message-State: AB4q+uEE33mnLwRB8J/ooqyEpY5gUBR3cZNXIiin8wZbXQfCnJ7sAKFx
	55/8lYdpgUcFm9Y/BalwbpMe7m0ecbDvPUPGFdQwSBMdp5oWR65LQx/OMktTfLih
X-Gm-Gg: AZFdTZfPrKsgKd7tqKAt+cgyJMwt8dh01axWUy4wrH79tvtIcLAVPn9uYvvZwyzOmgq
	VfOobQ1EVyT5uSWygTkG1WtSlOu2chemZbZl1Z+MUKqRGlYWODlRIqbKXs+L3I6otgcQRstnNzE
	Nf/VAwHA/AvHQh1mgF/wNdegXr8Ni/Qg67yBztPxCsS1S4zEF+qLkQwClREeGj9aXr0ZnpYQHrY
	WO5qp9sMMf9XObpo4FzrK+jC060ESCM07J8Tz5lonbaQYMNLrp0wPuruTMDJvVyzOhmFggB7hKr
	KyvYylJPj4RR6YC1JFuapfq2zknrFKr021glz8plG8lr4loWHzU0C8x3DdfPG3kHhpCnPKEnTje
	Xju6KN/xdy74vXZwzawwAqTiByy9IPrb4FdOn2dw0u4V5UG0BZPE5MOQk2RPfCU1thpFs75WKOj
	tV5iR8sKse00+yUVI/6j8wfo9DIuoFWYNrK+eVyjOIKR4LTG4xKs1EapUGGvq2Y4angaDMzFrlZ
	dh9/nicB9L3YL/O67WuTbNw5WYe9kJC3dLNj5NB480yHNSxoRLB/8/vRotd0R0vpt1GGTSa/zl8
	xNsUyqVMaTS3xEUhq/PedjXQ3b3d6alX5vZrx/7iHlGjVm6ecBH7vOH3F2pE/69SjTMfRlqdvul
	6rLTlGwL9A5psNy66g6RVpbBzcSjfmw6Ro6qbThXoilBrFQ8SV0eqCBfCRUPizT6+Sw2VJ01Nfw
	pIOZCxf6JLHOl0yw5qUDrQT1ftDTKobzjSGVcLUPxQsoQaOMRF00b4IhwYrboNdhuvCL1kFqwYD
	wZBIqeBBTHK19kkFQunHDlpyBzTAmUpPx3y6AEAmSjugA24EXh/YMAxQyH/Ezkf5VhIRto/8n0g
	swnFSDz3T1MQrDvwXRf9VDWUsA==
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr2070549eec.36.1796409135144;
        Fri, 04 Dec 2026 10:32:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 01/13] rocksdb: Upgrade 11.13.2 -> 11.14.0
Date: Fri,  4 Dec 2026 10:31:59 -0800
Message-ID: <20261204183211.546018-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134038
Content-Type: text/plain; charset="utf-8"

New experimental APIs: pluggable SST indexes (IndexFactory), live
option tuning, SplitDB/MergeDB, GetEntityWithMetadata and an
Env::Priority::READ pool. Fixes several data-loss bugs (range tombstone
conversion with ingestion, recycled WAL truncation, blob direct write)
and format_version=8 with ReverseBytewiseComparator. Solaris support
is removed. Soname unchanged.

Move SRCBRANCH to 11.14.fb and add UPSTREAM_CHECK_GITTAGREGEX to skip
the rocksdb-* and *.fb tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rocksdb/{rocksdb_11.13.2.bb => rocksdb_11.14.0.bb}       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-dbs/rocksdb/{rocksdb_11.13.2.bb => rocksdb_11.14.0.bb} (96%)

diff --git a/meta-oe/recipes-dbs/rocksdb/rocksdb_11.13.2.bb b/meta-oe/recipes-dbs/rocksdb/rocksdb_11.14.0.bb
similarity index 96%
rename from meta-oe/recipes-dbs/rocksdb/rocksdb_11.13.2.bb
rename to meta-oe/recipes-dbs/rocksdb/rocksdb_11.14.0.bb
index d315a01edc..ab0534858c 100644
--- a/meta-oe/recipes-dbs/rocksdb/rocksdb_11.13.2.bb
+++ b/meta-oe/recipes-dbs/rocksdb/rocksdb_11.14.0.bb
@@ -6,8 +6,9 @@ LIC_FILES_CHKSUM = "file://LICENSE.Apache;md5=3b83ef96387f14655fc854ddc3c6bd57 \
                     file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
                     file://LICENSE.leveldb;md5=fb04ff57a14f308f2eed4a9b87d45837"
 
-SRCREV = "17b624b5c0d41bd42db5cf88aa867f3b26eaf1fa"
-SRCBRANCH = "11.13.fb"
+SRCREV = "3f56cbf410d680da46af16e6f19ab10da52be2f5"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
+SRCBRANCH = "11.14.fb"
 
 SRC_URI = "git://github.com/meta/${BPN}.git;branch=${SRCBRANCH};protocol=https;tag=v${PV} \
            file://0001-cmake-Add-check-for-atomic-support.patch \
