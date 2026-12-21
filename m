Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47413.1797848317909331298
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ao7X30GL;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2108130a12.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848317; x=1798453117; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJyfq2pAvloEG7yxKOqReQtvki+/EnOZ0Oqy2/xRu0w=;
        b=ao7X30GLu1W+XrP6KibQvA8Uk51DKHfFlf36LO3E3GM27dkl5qtRP47/j7akaE7iXO
         MgICAviqJCzqNhOV/kjdRT9GTMFkLojXKGA5KMeAKqeom+B0wKy1fX+bD4MQufMoOu8A
         aJHQWQLihyr+gnLcB7FFIhDI73NxnhpdfJVxYMR1K2FN/XGMF2v+PYXnmgIXPMBPgfCV
         vDmtuCqEqAy/XF2v7R1DVvzVyPdjGFtKY0jx97Pk44osRvahXiR4EmJ3cCow6U2pw2l0
         HoUFQx0zkrBwuZ715LeO/nDmOtmkAmMrArkBIEmg49hZLWZH/JjXwJc7ogfkrM6x4MYY
         fjqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848317; x=1798453117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TJyfq2pAvloEG7yxKOqReQtvki+/EnOZ0Oqy2/xRu0w=;
        b=USUCMZX87nG9ctdOMQFxm9FL6c+OkwU9wOyyTffeItQLIAJ/NlUICg73S0j3a2CLiB
         ay55LqWJEQcmZUuUtAjgVJhneiD2SHn4lcE8Gpru0Jgu4uB4v/pky4dIlmQwApGz/c0C
         q9A/cB/NlVrGQxTL+24z0LDPJTxVjIzzD/LcZ7Z1l9JNc+yPZQBx5JbL/VRO3tdxPC18
         8ioCNha+jIIw00lYdtUTzpDVfH1ILn7qf2Qmhey4vTF6+LonyVXrJWABY3KZBuRjDYi1
         GYQ9tByhxlqaKQ2dBSLppxEBxqr2neGxGzbxlp7iZi849/R5JEodm+uRBYwIDiG9FJBq
         F3oA==
X-Gm-Message-State: AB4q+uHL0ayAj43bqeHD1lTbmHmlQsVCQjRPBqsnGPvdFgA33u3yauyt
	hD82vbZx57ao8nGIpBmnndIuuprndc8lmADltooah4+OtI+NpOw8LR6KpEw4QA==
X-Gm-Gg: AZFdTZfQAT2JnzR3Hj8pPKM9InTJyK4uCw489CfhAvn9sRAfwXhJ0D6qZlGUPqdq7s9
	0JZ1nuVZsIA3inlYoLPVZyAYJAJYEuSSGzlbbiQWUmV/WN+C+E4GjOHWQm8stDfSm6TPsMdLrmc
	qT2tTR/BUVYkIsgoVzLEY9FQejDGB33d8NPW7HMJPp2fKXJipHTv3bWdBqeVbPAHPrOqQUbz8DB
	rdRJGAbjiSSBzfRPaGlvllcAqHDUUzqquhTOf/w9kx2lKkR0jD/jdZR2gpAeitgTaubLxmoZzfu
	nJEataqfbkXphIuSl5Ydn/Wz5uHHXWi+lTrqNR3pnBzBH9uEDfV0/EtQztjTFzl55zmdrpVTGBx
	MBX03Inx5CH/GojhbKwhqwo/512kiaQXOKStk9SKxvFALkUFYqfPOGANPtvucD95gYSGbzQZVUc
	bza/AFaQBPdv1ndDeHFkrgJWn4DrxLswRWPfE2bLRR3n1fmsdQgaN/3ypu94WC2FcsQQG6TCpap
	YEhkOzcXlpmreUrH0mOTyT2prS9Hu0ZDfpoCLowwGojjf9E5zbDkd3BX1L258bMVJg0UZUHqn4b
	wkXM1LF80sMgPbbU3+D/ueWgg6/U9cInEUY1o4B6eqNceQqbXN0dkcvan8cs8I6Gxq9V7vjSkTf
	SnDuT1zoZg0IWMTpsswZtPRamUgMxpMvTx5y0UhZnH+Hs
X-Received: by 2002:a05:6a20:10ce:b0:429:7523:e521 with SMTP id adf61e73a8af0-42cd11ac5c8mr6029893637.65.1797848317275;
        Mon, 21 Dec 2026 02:18:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:36 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 20/25] assimp: mark CVE-2026-19968 and CVE-2026-19999 fixed
Date: Mon, 21 Dec 2026 23:17:30 +1300
Message-ID: <20261221101736.2032361-20-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134751
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

CVE-2026-19968
Commit[1] identified by NVD[2] is already included in current hash.

/tmp/work/cortexa57-poky-linux/assimp/5.x+git/sources/assimp-5.x+git$ git log | grep c39d8c15dbbe03174af61d8eedbbf90120f4eb9f
commit c39d8c15dbbe03174af61d8eedbbf90120f4eb9f

[1]https://github.com/assimp/assimp/commit/c39d8c15dbbe03174af61d8eedbbf90120f4eb9f
[2]https://nvd.nist.gov/vuln/detail/cve-2026-19968

CVE-2026-19999
Commit[3] identified by NVD[4] is already included in current hash.

/tmp/work/cortexa57-poky-linux/assimp/5.x+git/sources/assimp-5.x+git$ git log | grep 50d767984e78d51b53e2020fdf0967fd624bc377
commit 50d767984e78d51b53e2020fdf0967fd624bc377

[3]https://github.com/assimp/assimp/commit/50d767984e78d51b53e2020fdf0967fd624bc377
[4]https://nvd.nist.gov/vuln/detail/cve-2026-19999

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-graphics/assimp/assimp_git.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-graphics/assimp/assimp_git.bb b/meta-oe/recipes-graphics/assimp/assimp_git.bb
index 5fd56f719d..e0657cda3a 100644
--- a/meta-oe/recipes-graphics/assimp/assimp_git.bb
+++ b/meta-oe/recipes-graphics/assimp/assimp_git.bb
@@ -15,6 +15,9 @@ SRC_URI = "git://github.com/assimp/assimp.git;protocol=https;branch=master \
 
 SRCREV = "fe1965b3e73f7c241265e8e5b3015764936a6ce5"
 
+CVE_STATUS[CVE-2026-19968] = "fixed-version: patched in current git hash"
+CVE_STATUS[CVE-2026-19999] = "fixed-version: patched in current git hash"
+
 PV = "5.x+git${SRCPV}"
 
 inherit cmake
