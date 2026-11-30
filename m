Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43059.1796073584904766741
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GIdTXnqt;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso4894686a91.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073584; x=1796678384; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/Cnt3F/quWXs3zXGb/qUdO6ZryKHETAjxG9TsuyffE=;
        b=GIdTXnqtuDUjIqPDpxj7UrmH2pGhbbURN7CRdSrBMAkIp2yd4AVieggogCKK0HbnnA
         OWd9AFqOXvUfCRIEHFmrwU9xs2fVfj/C9hzMAx2Sg1wGorsP/0JWxnJfR5t6vwZD62ZY
         Cv1lfOGwlLOfeEzCVOQCTypDYZ0PyEcjDQfy5OizlM33YvJXA+KHiU7233lKVpeRxH7v
         AzRJuehtJHz0FdgWI3r9TEoyJvRH+Rf+3/iZsRjiXmNwM17OTMJbAgHqRigKHNfFf7Rf
         DGJTL17JOE/FCaKk6U7Ihsgjd+V9GY8e72vTXkUeBKBed6QF9xXsJEF1KpMw70XIkyp1
         cVPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073584; x=1796678384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/Cnt3F/quWXs3zXGb/qUdO6ZryKHETAjxG9TsuyffE=;
        b=AqqvcCbmynKU32Ei2YsFadNyeddzzcuQDJYzCvsGLe/jJcVmX6g6oZOT+9UehD+BcN
         elJZziVu9/wypcZn+QEevimbUnfh6ggEvXy0h0kPWmgPo67OCMMQ1rkRBcNvwUgAyXDf
         b+IB6H+Y4Vy4lsFK2lcefPLa/dus0VhtRiXaP13m7D4P6s+KBe/lF5KDCCvt2BGdn1E5
         33EsctFTIyRTtpmu0ZbUqea6XtKrv/oAxqnYwfC0lSgiv7drdhh5WD84B9Tmcz0Uyklg
         HgRy85/DrNEbNFw9Ox5BMN/TGrbAzYkk4O67hDGqEtuayeTSmaIvxqD7RFWAOjOHO2ym
         meWg==
X-Gm-Message-State: APuU4Z99FKGamAxlYp42QMNiW0/vqfvm8dJiTP7lg7HQtlDwZSmbqRTX
	QanLjuPZs3j71Dme2iiDdWYlNw1IVbO/JkYfYJIEwJM8vEbG1ZQYsHver4RVsw==
X-Gm-Gg: AZFdTZdFEw/y6zMk0w296BgY/bKecuUEPJi1847cuWiNvd16uudg8a4bLSICICzhaPV
	zt6/h8o4V830g7Snlk5iSIvd8reRPcpaxYy1Y85e7P90lfa4x2bI6cPGW+100guBPScDXicGLOZ
	aK8nvyIawchoDPrqwxq4P9ZHKzeElERN/VeVxSZCUd1z2yWPaB5FMIoRWyQ+r0T27rdZ0PL525b
	Wv7Q8ox9CwFaOXTPALU4F3IJQQ6XqR63hb02KUfSuXQM3XJTHbiaepi8P3qk0iufInnwNt+FarB
	UKpuOOPzcXdqdJ/sEgFYN5/FUj0szpG2AmciSYF1fFW3MZyKw6V644T6jN0wMW4Vt1fCp/Xrbv9
	XZahtUf2amBkwiVn00ltXehJo+IjcNC5TKRLMrKoBPVETC/73sAdn27i+EGmeRJm25K9PQGy2pe
	D7iVmks52Dx16XCnqXx5E2oModYL/jSL/30m00DUiUMreFtq8AMejgrEw7iYG0DEiOjviH8Sl8v
	6PTBXrH1RVGRU8SOvrCj14UpSVO7lTn294ro4UWg2BVd63WUlAhZ+KcVmzeypku/OPl/pkDPLik
	ywySwnWjBC5rgSheq/3Qm1IbD4vjjowdol1wVnu9NFQgLS+DPhCFpnffp+cESyMfFHS67q9Eak2
	cjysmpBofTyvW1C95FGBh2xd50fPSdOHKB+YKK3hbnqGcoIzZhlP/aXmd6nRb4n2t9LUQPZ2U8e
	MKVmaZ01hlECghwQ9oaPPholQEz7UAFUNU/xtyXWl6S7GPCvZEKP4sBNdWAMG1yl1SsXSVzzQK4
	ukD7B/i9yvZwDB/KRmyGZGToY9PCwkfjZCGg5yHwgsjnzTLYyOWBMRtElcgkoN0gQUfCk4lG2SR
	xrtJ
X-Received: by 2002:a17:90b:4ccb:b0:3ac:adce:60a9 with SMTP id 98e67ed59e1d1-3b41c7b6038mr35779578a91.9.1796073584126;
        Mon, 30 Nov 2026 13:19:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm56993020a91.11.2026.11.30.13.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH] memcached: upgrade 1.6.45 -> 1.6.46
Date: Mon, 30 Nov 2026 13:19:39 -0800
Message-ID: <20261130211939.1887419-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133612
Content-Type: text/plain; charset="utf-8"

Mostly security hardening; upstream rates these as minor, needing
significant control over the client or network, with no RCE:
- proto: incr on an all-space value leaked the old item memory
- proto: close the connection on invalid set lengths
- proto: fix cases where binary keys were not escaped
- core: restrict protocols further when authentication is in use
- tls: restrict session resumption contexts; use the noref peer cert
  method
- crawler: fix accidentally starting multiple crawler threads

New proxy features: a mutator combine step and rctx:tls_peer_ext(nid).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../memcached/{memcached_1.6.45.bb => memcached_1.6.46.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/memcached/{memcached_1.6.45.bb => memcached_1.6.46.bb} (95%)

diff --git a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb b/meta-networking/recipes-support/memcached/memcached_1.6.46.bb
similarity index 95%
rename from meta-networking/recipes-support/memcached/memcached_1.6.45.bb
rename to meta-networking/recipes-support/memcached/memcached_1.6.46.bb
index 516b97def2..d213185db4 100644
--- a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb
+++ b/meta-networking/recipes-support/memcached/memcached_1.6.46.bb
@@ -20,7 +20,7 @@ RDEPENDS:${PN} += "perl perl-module-posix perl-module-autoloader \
     "
 
 SRC_URI = "http://www.memcached.org/files/${BP}.tar.gz"
-SRC_URI[sha256sum] = "d362c64e6d8d5287153501eabf7c85b4a761432fbf53f5d7b085d0bb1653c1dd"
+SRC_URI[sha256sum] = "a2a91689bfef6b773d7c7d4ddeaf9ceaf6b765e496fe62126db04c5251d0c33e"
 
 CVE_STATUS[CVE-2022-26635] = "disputed: this is a problem of applications using php-memcached inproperly"
 
