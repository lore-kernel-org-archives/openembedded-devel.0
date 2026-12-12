Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32502.1797073491392445601
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GsbVORGi;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1534696c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073491; x=1797678291; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPKyldj4FNsGwg4FAQqvL1rZ33y00SqcIq4cdtvHOO4=;
        b=GsbVORGi8VsRNdfASHDme7YCtomRRgyGItWuDI9wuj2j938oFa+1HZHZ5e83cGyTDj
         qzuIUa2vdOb4dBL0PXH2wg/b+KvtBas2+7Bwn8pOco6w6AW70QObQTgIZ7Agn3m5MNMg
         2dE4OVuCe+2Be4r6QWZuWE3V7KBOqBuwSyoQLpNKzAGZI3mIT2Dj98qsnxkNCDhZaK1o
         oGDW8GTynSJPWqUXZbuCFfqK8ve9oKa2xhED5pu+xxkW1urmoHD31L+0bKRoCDL5edp5
         yHF8AKhQ9mQX9cvieVusMXTeqdby42+MxAIvOB4kzI4sATTYBiDDRTFrSQYBf+xkLseL
         MqUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073491; x=1797678291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPKyldj4FNsGwg4FAQqvL1rZ33y00SqcIq4cdtvHOO4=;
        b=jSJNRtqeqgcI1fjnIkYf51gx3+d7cjdceUec6xuxQoOP8QxDjrpEwk1uQkn2Yiq11M
         h+/PQWpNSD0KVRFpUl/qj1rmNUQ4hw/SX/xYtQKZvdIOE08lEgU6AE673zwRrQXjlEGf
         Ge5F041i8wFbDtxSubG9wzwKfcfoxF3EKrVckClSyaoh6ztOZzu00lVQvXFROXU5mkRR
         Gd8KIu1GY7DtYPvpPhIH0SH11fGQaVEh5GHxce3YbXOk0bLaZsdxNk7ha54duQ3tEz8X
         tKYYlsMBXH9SzOt7Smd8BKLbG7IfimZolcgi8CcQBMPTDnmhT4WmvntDBM9bA+0G2xmx
         C4qw==
X-Gm-Message-State: APuU4Z+/dYm/p3YhgLMaSXs89XDlYzwssbhvMZYgM1HImmlbzsBI0sCn
	VrwurpdClrECcVlJ18L3yRe5xRBcb9JVUOVsmWFKZg506CldJBUXaTReNEjoiSZ28RI=
X-Gm-Gg: AZFdTZdH3KuPkiOnsokrIk0pcTzlvFYaAHVz7SSymMhiEA4Hjauz7C9NQBS2C7QcewS
	YhbknO2oQvkpy7cV2NYk3+thsa1qAB2eoDQ+/j1Q1Fvn0PfDmae2azUlO+eXUu4C5/YzwwBQE2Z
	CVKF44crlxx4w5ra4079kTQ6c9YSGH2lwvZbnK14eZ96bQcSrIg122y6q3ll7jHJHx7e8pK0Dim
	N71xKS4mQIPW4Sn/7nlq2CsMN+WIvFFH19FZkCG70vekVT+NRw69V9aT5iO1DOL2n4Abr3V3G3T
	2Hxfpdg7mSq1COMnlLHJgs/RG73QkMURrdaYLxCYGWE6KuUS4sw1FXPSpoCxhMK2qBU+lfmgXUh
	gBcjrQS2B31b3/XYgS6UWgcYcdUGAV4IUbiycEWWmBPb+Irz0vDyiDVcoN4V2n3MXfg3Uw4oYLs
	X85q4mqgBbwUbk7j19kbgzUrRzeB/4Pb8Kk++/YtdQgabNys5pmsEBHl1iALGyRMpSpx32GBhUF
	wzIbRGet3QY5E/SYI29zGvGlqHfWfLy7uSiXNsxudzA7CYc2RcLXGTjP0cAP8kzUV+4lNsc6CJ4
	XFTYp6dBMw6kX1R7/4j2xMdWls1ikvVWicDy7vkstBTRMuqQUSqj1eM24S8mfBWca/xEh0u5LlM
	417at8R2ZtZtfc6eGkPZjR7DQQRrUERzuNAjpqHKLQRPfySsnuMetoNJP+1kyT9s80pawIByyro
	gdW2ZLPxJSdwsUS+IDiuJIs2QYQwl9gu4HdAkIvhgvm9dH9nzzUJcFS5JlZoCA7DtvNYOHyeGqv
	NEMe5z8FA30ydj4OTWFuijnt93gzKksY0zT5oeYfEIXA3+jJYnK/ZowmWaRYCMglV+B/q4sVY1Y
	NSB4N7644xTJLqfUEZnpH73CEA==
X-Received: by 2002:a05:701a:cc88:10b0:1b5:e787:3178 with SMTP id a92af1059eb24-1b621b51a05mr987959c88.22.1797073490682;
        Sat, 12 Dec 2026 03:04:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm4629315c88.7.2026.12.12.03.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH] monkey: Upgrade 1.8.10 -> 1.8.11
Date: Sat, 12 Dec 2026 03:04:49 -0800
Message-ID: <20261212110449.3651371-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134382
Content-Type: text/plain; charset="utf-8"

- http: keep chunked body positions when the buffer grows
- parser: preserve request body boundaries and reject ambiguous request
  framing
- release sockets, listeners, vhost and mimetype configuration on setup and
  load errors
- add the 429 Too Many Requests status

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-httpd/monkey/{monkey_1.8.10.bb => monkey_1.8.11.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/monkey/{monkey_1.8.10.bb => monkey_1.8.11.bb} (98%)

diff --git a/meta-webserver/recipes-httpd/monkey/monkey_1.8.10.bb b/meta-webserver/recipes-httpd/monkey/monkey_1.8.11.bb
similarity index 98%
rename from meta-webserver/recipes-httpd/monkey/monkey_1.8.10.bb
rename to meta-webserver/recipes-httpd/monkey/monkey_1.8.11.bb
index 8d624a618f..1cc87143ef 100644
--- a/meta-webserver/recipes-httpd/monkey/monkey_1.8.10.bb
+++ b/meta-webserver/recipes-httpd/monkey/monkey_1.8.11.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/monkey/monkey;branch=master;protocol=https;tag=v${PV
            file://monkey.init \
            "
 
-SRCREV = "e257e6383585ac281ab7de2797fbc5eca64f804f"
+SRCREV = "82da3d5fc16f6239f982c8850531e5891913c07d"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
