Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7583.1796977449558770213
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 00:24:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.tatrai.ext@siemens.com header.s=fm2 header.b=fW2BCPsQ;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1328017-20261211082406df361f41d200020723-gmajuw@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261211082406df361f41d200020723
        for <openembedded-devel@lists.openembedded.org>;
        Fri, 11 Dec 2026 09:24:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.tatrai.ext@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=mIT7OoNilOEC+XaM9nv+DrlbQ2PqP9nplPZ8X5r5ihk=;
 b=fW2BCPsQk3Ny81OmSIcXkCjK53F+f2tmCirVIWHT8EcAQ4kXWgoALq1gpBmRjO+35TObYw
 8Ffhq+UPHaDljxLTlKN55TcF0fJyJlkuQ0EUN1SdJe7nSyHrK4+qgYPS39JlvuKovhUg8Mho
 5NzbALBIYB+7INchNmu0WHgwrZOhbFl6F6mqmuahSaMi0xXutFn0IpVrKPUz7w1TEQcC5TdU
 EAxKFHPYLkjiGEP86jquchKxpNOLTWQfqtln865bOOfv7F8hRhcQVxmAE82BycJMKoPt0OXs
 tHsD/k3WJd5pvcoy6DYauU5CZ6qOHalHEY40Jv9hrNbf1i1tWzZYgmXA==;
From: "P. Tatrai" <peter.tatrai.ext@siemens.com>
To: openembedded-devel@lists.openembedded.org
Cc: Peter Tatrai <peter.tatrai.ext@siemens.com>
Subject: [meta-python][PATCH] python3-colorzero: remove trailing space from HOMEPAGE
Date: Fri, 11 Dec 2026 09:24:02 +0100
Message-Id: <20261211082402.3815-1-peter.tatrai.ext@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328017:519-21489:flowmailer
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 08:24:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134340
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

