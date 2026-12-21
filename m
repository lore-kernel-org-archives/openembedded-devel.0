Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53858.1797871183950159719
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Efefq2eV;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2654811f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871182; x=1798475982; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pg8+hlLd3j3hC23tPbgCJTF7Ayf2nGpvQ8zxj2c/yrs=;
        b=Efefq2eVltpp7Kj/UH86KDR++ZZKBpzvEUAyM6ijRe8aFvp+BlcISVKC7ePKd2k6ty
         JzypSCNVsUu2fP+8o/vD/JJMK2fcGIiM1xJ4s1FjED20mjgLGMxNkjZhK4VHtCsGB4QF
         U97MXnohlpSY1MsEFxIBw3kLF7Nfb4+hoq0BI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871182; x=1798475982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pg8+hlLd3j3hC23tPbgCJTF7Ayf2nGpvQ8zxj2c/yrs=;
        b=PyJG5uAdx0kEw9sCOYJ/XXaUVK7sblwG01pWS6gWy4rh2aNBXRPY0VFU8+27JkU3VY
         59AcNWBrGOn1wzYGbq12XC2Hbggqf5c90ntVob4xYkY66mYYINq93y1ZxiLilYx4Dugl
         +1wnEaEcAm6ipfHBU1dqd6bbo14pa8tm60hRR6gxJrvSC5Xdgni/Q4ZHEo9hJfSieu6q
         EIDPp4lyLm0IGfT2u/sKFCHJaXPvYB5lDKshpR8HbGA7UmfEDK6cPYNvNhnUKZ59JYvu
         isNvQpB9BUScVdCGlG0dY1GnKMqnxdWC5rdCcl8/XjBGaDjzZutg9r3urY9hCPx1PULg
         XZtA==
X-Gm-Message-State: AB4q+uFeA4Ilyl3PIk1nB1Ah9ai0+oLb17SWktdfPjRd2MMhVzE08STo
	z2dPzJp06yvhmrWYs7Uj2ZB+9E/5cO6TQKp5OPCSOXj020ib3HeEfkH783bV7wmGkNA3//H1U4m
	5fjQJzGA=
X-Gm-Gg: AZFdTZdlTa8+lcjtTr6g+sdZ/b8JKLcKUR9rstrEsEtdK8yzVmllO5SLU5Y8uN0Peqq
	Dv8y6X9WICLOhlRpOJmRTxoo9ZcMcUbnaggvUnB1+5KhlR3m82NgUiMmo59nFFRvNWZwRrZAX/b
	4bX8LzmkL90F5I0PvapaV+IXQSeVVDbEFTgB/Zd7nyKyeNL01oDSWYNg0cxSnKrPrlf9LxqwBDb
	ULkJGR5Dr3mkfXwrk1wSKZTl86umwY15oBwq3q+JAkxSQcNXjLC3TdwrGIulMcq5vABdYg/oZxX
	doBV5kW3ebxyiwRwgTe6rlwc8qJnLeb9CpSKFbj50oY7lGzPF7WHEnhaO6nbbs/rwq+by9lth/2
	mffN831Q4DVr87FYLL/VDZE73VpI6K0njo3kYUpxBTTfqGYjgMuEHvs6NdLPjfMmY/SPydfWKrN
	qqxoU+2wqaEZZJz7pSiQKGZZPAK3PXlSVlzAtToywF1YJUt79/GcucN8ImPl7MYs7Fb0BQpS33m
	Duvrch+n0yxr/4u3CvCieYHDfyaazabTuNvjqF42zWORqT5UveHNgQtAgYOojPr4frjoaMwn0fc
	s+d5t3ih3ql8S2q5XSj3Ouwla937FLCgtClfIIoWAQsNFfRXNmFLcoYW5xEqQfIwqvvcbn4xGID
	fhA==
X-Received: by 2002:a05:600c:a46:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bdb26a58d0mr127160775e9.0.1797871181774;
        Mon, 21 Dec 2026 08:39:41 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:40 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 1/7] meta-filesystems: Use booleans for ALLOW_EMPTY and DEBIAN_NOAUTONAME
Date: Mon, 21 Dec 2026 16:39:33 +0000
Message-ID: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134790
Content-Type: text/plain; charset="utf-8"

Convert to use boolean values to match OE-Core.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb         | 2 +-
 meta-filesystems/recipes-support/fuse/fuse_2.9.9.bb           | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
index 20b06174d7..1052ed8f61 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
@@ -46,6 +46,6 @@ do_install:append() {
 }
 
 # Satisfy the -dev runtime dependency
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 CVE_PRODUCT = "tuxera:ntfs-3g"
diff --git a/meta-filesystems/recipes-support/fuse/fuse_2.9.9.bb b/meta-filesystems/recipes-support/fuse/fuse_2.9.9.bb
index 49e5023b00..7d70a51760 100644
--- a/meta-filesystems/recipes-support/fuse/fuse_2.9.9.bb
+++ b/meta-filesystems/recipes-support/fuse/fuse_2.9.9.bb
@@ -48,8 +48,8 @@ FILES:libulockmgr-dev += "${libdir}/libulock*.la"
 
 # Forbid auto-renaming to libfuse-utils
 FILES:fuse-utils = "${bindir} ${base_sbindir}"
-DEBIAN_NOAUTONAME:fuse-utils = "1"
-DEBIAN_NOAUTONAME:${PN}-dbg = "1"
+DEBIAN_NOAUTONAME:fuse-utils = True
+DEBIAN_NOAUTONAME:${PN}-dbg = True
 
 do_configure:prepend() {
     # Make this explicit so overriding base_sbindir propagates properly.
