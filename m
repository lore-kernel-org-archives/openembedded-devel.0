Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70376.1797233321053604753
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JkAp8D/W;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so2951988eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233320; x=1797838120; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpFlDPoqeXy/pB8+ysx8/SsQGMjWNIMTa/cL6a1c4Lc=;
        b=JkAp8D/WupHKJE2GPNnfWkmal02khWJxAsfoH/8MSqAy5AEpzBKytqtQNvbsalyVb+
         Iu2HGaCUKGt/q3t5ZRf1MMLgawedWcmRVAOaiOn+zXgzliwAUBuURRUtPKTamut35SVs
         Aek0+f7CykK/KXoL6zJc1KBz3CbXTqv+db0orjEzRKCkBwH3LmWhZ244VcbjWspHG3+z
         BihMtZKHPO7MFEunDwN8v+JcthFbm9A0v2QlwGyhaF+oocRivfFI0ldoQ9IRmn5mOrrf
         8AgaX+XOxvQdyTbKj75CXvBzWG+0DSoqj2AkbBC0BB5eX2XwB+E0IvsN8JZLMCvch8XC
         Ulug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233320; x=1797838120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpFlDPoqeXy/pB8+ysx8/SsQGMjWNIMTa/cL6a1c4Lc=;
        b=24sMcVfSlUY3RXOpiTg+iGNVGDq5ByTxVVoLiBsASAMd9ytVdNWWILf9vVc3oAwkwk
         aWarq+yzQ7ZYfJUGu1Gt/OL0LKdXUH8DUdkhmGiGPAwTddwkzcWqjA0kYW5dzk8Y8Grw
         atUUJPy9vYnweRkwJY4S6hag/LjYR784koCmoMYbFOPhbhEX59MIg0Yp50GkmukBYzTp
         Q3D0DNxm9EpY6idTXrcGZUUmBgywQgcReJaHZO6Kds1ZUZvvWhfwzv7ykIsvoBiGA6H+
         gga3tl9YD3Qi7bybkg2FmCimI6gZjWtk/zeilKExpotlewZ2d+t22V0AaypoA451Waeu
         CabA==
X-Gm-Message-State: AB4q+uHsEgpYyMCzQwVEiHPNvPak7p4Tl5ErjUVQhrNPYz36tqF5pegg
	wXjjvAfpaHtNUXGxCsIGd0oih6k25Jo0hWhpPBK3qmtpqNqiilhnJleXyU0KWV/J+IYh35nk
X-Gm-Gg: AZFdTZfNPGYJWUqq/NWOHtvv8zKUmdCZ2VGh7P9CRn8BYXrpfLT+aBVR4/soEf8p/VH
	7LVnzXZ4T4QfGGQZYnYFPjvXjyIMYW4LUMsnkXvcSduq1WYs6JlAnZ1Z79zjFFP8lYRotBUMf9I
	4Ona5BQGHpc7hX9au34RBxeRVzPjedDaWXJ7ye2pj1kHgmAogCchcbnThxISGR7ME429SfHWzsm
	I1Ru0rMAI7aRfdIQUefPxWTCB+gL3C+o7SJnIqBxAy3VTCGs/Ar8EkwvO/BaPE0z+hI2itYJjSz
	oolTjTu2ScYiovhDY/NuHbThNpVs5Cpfpo35MRQDlj3RVB5TuXV3PPYeJjQCgPnqsMaJmWpv0BX
	IeDyHEGK4vO6Rvijo0zpgCo7YPbxdsfG5AdiXI1V65fuEpORzljEFIK/rfEkaeBXAiAIE/wNASR
	rZafeOJXHQpGBe+XrLBpdKtv1g/kHVp1B5KSdaXvTFElPiLnC4mzw2bAYasxCYvwwHHfcaUuUQw
	4xTVm73jT2q99559qg/w9Lw0G3WlMelyzRTCxT8gzswL+SAsfgcqcJ0EyoVXAxoHxHrdwqBYxSA
	SjDf97W6n8QBHOnDmVqgou07j9SBFeTIiH+abA3L11PQYipgATnaSYsu+/BGV7hkjYz6dda9qtE
	XKcZ6tYpUZ2p/oAMvdJsDnzAdQCf5EtgRjgrHaEqPNwJ9wiyI+WZpFlmGwOmu345zbFgpcRJ01e
	bewIFj7mHsHM3nlwFNMQ8E0oyFlLeTM3l7sBg45WzVHwjH9VxuVu37HZ5k4tNuiafr3vTOddohx
	KnPRoL4FtFI8Kh0GB+UtZZMut9G1DQS446dpPLSbODu5kiN34xMClda0Liao9434TTDGI/2fyB/
	nB1OT+t5HCkybL8Mwhfyx9lqsQ==
X-Received: by 2002:a05:693c:8956:10b0:384:fef7:5876 with SMTP id 5a478bee46e88-389f4953808mr5117742eec.24.1797233320313;
        Sun, 13 Dec 2026 23:28:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/10] python3-filelock: Upgrade 4.5.1 -> 4.5.3
Date: Sun, 13 Dec 2026 23:28:28 -0800
Message-ID: <20261214072837.1844204-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134417
Content-Type: text/plain; charset="utf-8"

Bug fixes: AsyncFileLock and AsyncSoftFileLock raise BrokenThreadPool
instead of hanging when a worker fails to start, soft lock markers with
an extra hard link are not treated as ours, SoftFileLock can reclaim
stale locks on big-endian ppc64 Linux, and SoftFileLease keeps late
heartbeat failures with the claim that lost renewal.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.5.1.bb => python3-filelock_4.5.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.1.bb => python3-filelock_4.5.3.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb b/meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb
index 2a39675871..74c649e58b 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "12898bdcbcf55f9e8aaca891edb9d8005cec14e6526e5f8e76d35046e168d405"
+SRC_URI[sha256sum] = "d61a1ef06e7eb38e07eff592fc365bbb57e1811fc3f916cd571518a1f2743f60"
 
 BBCLASSEXTEND = "native nativesdk"
 
