Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7498.1796976832602176327
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 00:13:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.tatrai.ext@siemens.com header.s=fm2 header.b=Ko6Wqa9T;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.228, mailfrom: fm-1328017-202612110813490a0994f4c5000207cd-8kwfup@rts-flowmailer.siemens.com)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 202612110813490a0994f4c5000207cd
        for <openembedded-devel@lists.openembedded.org>;
        Fri, 11 Dec 2026 09:13:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.tatrai.ext@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=mIT7OoNilOEC+XaM9nv+DrlbQ2PqP9nplPZ8X5r5ihk=;
 b=Ko6Wqa9TDBxQh9pXSKZzrnaTO5HUrywxJUdcI8larGZiejNugZNrqYVCQo9/3X1mHrDasv
 EveT/ItxvbU5N3datiLoyMH6cNy9nCvvD83fqKYIiwPMcJhV89gIw0MSXOqxJ/6Lqzxb+vo6
 jLQnaFLEALFCzt63F/Qp3ZRo0Hf2Mo0hwcuDHUu+ZJmGRQ8WZtbIcg86Wnpet5coxoufDv+y
 63aKY3AsWJltOFM7zVE69g6vneL4BYYlnXfSm1+m7DVUZlMM8YuUch9XnzzBTx5/3VcZiwQt
 ClPtAIKW8kKHQRlajox0Swq1LAcK5Vrpk1xqgSFEk8qOGZHu1l76+5sw==;
From: "Tatrai, Peter" <peter.tatrai.ext@siemens.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH] python3-colorzero: remove trailing space from HOMEPAGE
Date: Fri, 11 Dec 2026 09:13:49 +0100
Message-Id: <20261211081349.3676-1-peter.tatrai.ext@siemens.com>
MIME-Version: 1.0
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328017:519-21489:flowmailer
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 08:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134341
Content-Type: text/plain; charset="utf-8"

From: Peter Tatrai <peter.tatrai.ext@siemens.com>

Remove the trailing space so HOMEPAGE contains only the project URL.

Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
---
 meta-python/recipes-devtools/python/python3-colorzero_2.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-colorzero_2.0.bb b/meta-python/recipes-devtools/python/python3-colorzero_2.0.bb
index 4f0706f8..ec89a443 100644
--- a/meta-python/recipes-devtools/python/python3-colorzero_2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-colorzero_2.0.bb
@@ -2,7 +2,7 @@ SUMMARY = "colorzero is a color manipulation library for Python"
 DESCRIPTION = "colorzero is a color manipulation library for Python \
 (yes, another one) which aims to be reasonably simple to use and \
 "pythonic" in nature."
-HOMEPAGE = "https://github.com/waveform80/colorzero "
+HOMEPAGE = "https://github.com/waveform80/colorzero"
 
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=ae6c62710c0646f3c60d1ad812ea9bf9"
-- 
2.39.5

