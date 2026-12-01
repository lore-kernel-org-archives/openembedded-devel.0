Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18257.1796149597922443612
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 10:26:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=u181y5ZA;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so8716034a12.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 10:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149597; x=1796754397; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1IosCiXg7NsZBzzWaX6wVBJ3g5lRzwJOv0H+WjdpKI=;
        b=u181y5ZApdwrE/xs9Gt6ND/gWn1LUvr4l/43QinN+J7gKSj/cxn4FpjAEYWMBUczDS
         rJMrnmDq5JtDky326LdGadxnFy5ordoTqs5rq1v6/GFRcJAsGRNgZAXzUvYyMVHCNwCX
         Z4isoo/wqbQ1S2d8dRWi1D9ItOe6eVmpKCh1C04r1BoYsKtQRneaExqBw13PdSC95IUS
         ipYQJznuNqGIMBAYMRL/UHzlHfrUvQJhRw1LkB/NIoChq0UKF9W2Gj38yK1XW4sPg25l
         dVXmRCcekbxCDjkrxOzAov85oRRXSg8ap+2OEZdfwfW+c/HCkAkS0G8hivjyNLW710Dt
         Lajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149597; x=1796754397;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1IosCiXg7NsZBzzWaX6wVBJ3g5lRzwJOv0H+WjdpKI=;
        b=dWE71O+imEUu5uk6ucKuRbLB7bIvUvuoD3cKDcE0xK9LF7QIOaOlqnwDOc2dvMNsM/
         oYYGnYfD3rQVOVHV4Se6pGbJQMWBw/Dmrp+ffifmRKY6rqrSg9On0NdOC6CfI5JJYION
         6UZc2F6A/Hb0DfmxWtFgbYJwOFMKtm7ZwTNKyCJfOzk/jar/WSDC10tKRjwLvCAMWHfO
         +wx1S4txeaebyquVOfkUFvPCZ7yYI/0U3h1yGxWeUAQbEYNPXp4LKceZ/G7CLjjMMner
         lE/BAp+LZig+pMT+AaVhnuQdWblC/d0YgaPq0NIMpa8OrJ470KtV3VjEJXK2OM7/yK7x
         Wm1g==
X-Gm-Message-State: APuU4Z8b6ly46KcoPXW+bavpA0rmFxYSNCLYi6iTLfYL1TBuASN7EXjC
	Xvx8389gedcoTPn14GuC735a0CHwXu36zP1+11DTZ/w11IuskyvZQ6dLS8FM6ydijFBx6Q==
X-Gm-Gg: AZFdTZfvtBCnj1cdjrGglTCl9k49AMKk4BwkZYrlSnOojnY1eb07gc72KJu6nbvRk/w
	92Ka3mKd0T/cknUA23k8x3j8KjNGppS2sBqltXnzMLeK7rxNMj5QjShfqegdw1gGFcC0aDt4WU4
	XBMmpbVNbmJiKih5w+c8K0oOts0L3oUdpPutX6vwasA+6B3pdfYGLJxEm5NCFYgW5rG4AampphQ
	mUKmOiCa2aOfsSY8mpDkZc5CZZdDjWeHR9+GBSDL+HhPR/2VZHrRh/kD5muwxSAXg9Z1IMTaP+Z
	xqlSBfsiQSzyYW8j0Neu8XBzqG7AEWF+xg848SBwKPu68IhOZAgTHodCUdJpNzvcLeStOAUuR43
	9PnVK303wO6iHaSOqGzrzFQhgqZ4JF5m3u9TEXbCSa8ULcr96BXA4symPr1N5Xz4STUK2j/f54C
	VNzANbmIE4d6qha97bgOmIF9KqbPzzVWyuAk+M87Z2UsQzDcXOECLtulqapzC5bmY1iuUeISuc+
	7nFJ1RgAq8zB6iZq6W+x/4/iqQ6Lz+k4dPabq9BIkbULMZ5ih9M0ys9432XOHmyluovQ295WTqT
	mqcZRYQkR+G9/ZYAURxa8WwWHq2N5W7OURCur1OaqT4E1HctMJLsnj0J+g7GwQA=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b41c9758d8mr40318316a91.49.1796149597180;
        Tue, 01 Dec 2026 10:26:37 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm62113579a91.16.2026.12.01.10.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:26:36 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] pgaudit: add recipe
Date: Tue,  1 Dec 2026 18:26:36 +0000
Message-ID: <20261201182636.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 18:26:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133755
Content-Type: text/plain; charset="utf-8"

pgAudit provides session and object audit logging for PostgreSQL.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-dbs/pgaudit/pgaudit_19.0.bb | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pgaudit/pgaudit_19.0.bb

diff --git a/meta-oe/recipes-dbs/pgaudit/pgaudit_19.0.bb b/meta-oe/recipes-dbs/pgaudit/pgaudit_19.0.bb
new file mode 100644
index 0000000000..1b0e1ce82e
--- /dev/null
+++ b/meta-oe/recipes-dbs/pgaudit/pgaudit_19.0.bb
@@ -0,0 +1,15 @@
+SUMMARY = "Audit logging for PostgreSQL"
+DESCRIPTION = "pgAudit provides detailed session and object audit logging \
+through the standard PostgreSQL logging facility."
+HOMEPAGE = "https://www.pgaudit.org/"
+BUGTRACKER = "https://github.com/pgaudit/pgaudit/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=3350db487301f9819871fa9381027847"
+
+# pgAudit is tied to the current PostgreSQL major version in the layer
+SRC_URI = "git://github.com/pgaudit/pgaudit.git;protocol=https;branch=REL_19_STABLE;tag=${PV}"
+SRCREV = "ee057ae20ec67997746aa10771d696c6406d7270"
+
+UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>19(\.\d+)+)"
+
+inherit pgxs
-- 
2.43.0

