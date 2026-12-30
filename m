Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8701.1798599038522651218
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uSg+JS6/;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11413798eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599038; x=1799203838; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t1sa012yJX3W+1eqSmMsmS/fhdWruFU036kcsGZBS+o=;
        b=uSg+JS6/8XskOnkry3h4/5rT4IEiWDNIiMzkQm6CehHOh5CA+gHqVPf/0UIhvgSHCc
         aHef6ASIuPQP4DBOVJUXpYu+FtWNPQFXx1GzEKrbOXH0f1lACGoNLBvfe6bU+1WXQBWc
         uFSzsvkjZIQnYn317jkqeHxqcTwaC5ec3VU3FOB1ezvA8kejCm9KJY7YjDOeI04Ztk9D
         XbdQ6HyS4cwENHSZIaRqwjYEC0Q+DprM7aq0Cg/JjJKdRUiHDEOCpHWlS8NzCJVEbz2Z
         UAM2t16aRffZq0+qYH0HudQGqwNzAkz0YjQk5FuACDaZeTU6UDvuCSjlJnHVMFUGuYyX
         msmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599038; x=1799203838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t1sa012yJX3W+1eqSmMsmS/fhdWruFU036kcsGZBS+o=;
        b=YtdO2AgOzSaoJqhmNOePBxRhO0ONwjpUGqL0uCWpthz2f6rKEouAiu+9J072FKckqq
         9bmA+uLIVNsrGIenGpuPtl6mCmolBsZZzyN3GyW8y/PEdldjwMfjX2CiuBpTkHkn7lSj
         gTJ/w1k6RyEy5VUO8uiattd9RD2hLtM49dt+/nou/WZhMFGlfkev8j4lPhndnpaQ0EVV
         ZgBUCKBzLfRxHVz1f2B9sJsjkAzikwO33+IR0PjAvUKmHW8mzyEeCxbBcYGncpo11xGP
         Fee826IqvDe4k+atzxQEPg7tiDUlhdOjtHgVjRG7b9YiMweNvsEM3NdJ0QL1V0m+UxS3
         y+yg==
X-Gm-Message-State: AB4q+uHuruxltkFcfL7N5i5ZILT4HfPQQigSwQd5Vdn+e+xvvkq5QP5G
	f7EEi7lmA21IPl1uAYHMn3kVjOOk0DfzXGn52Z4jihJRVXATGoVFJgeJDzDk/wMPcc0=
X-Gm-Gg: AZFdTZfnMBCK0cJwVXFPTg31rvSa3atLfW4aYk1pc+rRbCbosqOIy1HcxE8X97iqJY3
	d9fUuH07slvmMjsRlorrDGI+SMj3zB3e6h8x7KKbccNNsB5o7mA8TLQHseKgeS/qeD94l4+xEWr
	93bkYgInCap2XCrvu3tmq28aEvCAsM5uUWoHDQMUKKtGNHKi+xSXLHILY6cEGc6gWGi/iHP7hNa
	naNhzAvrw+xG+8Dy7etGl7intb4Tvr7I2oVTLlar7H4vUAmmX3hf73G2DPEQQLCDDTqwuQcTRT4
	gz+QqHhiqG7aut1ZR9cc9PwsVvsGtzBpZC0d0lTC0YUV+AE0rnpP74/uk447gayA1wBYGXX+nyG
	XfhLBls2R2vGsOp0LsMW+4kMKaPXE1Qc417TyIyNl/BND+Zpg8n99emusF/J9gRI8kBUoxqHxjz
	RWbQimTGli0//JPOB8hggY6UkNEYfY/4SccKBDq3C/ZxPgEfT4g2ZlWF2IxFLZsP2fWIoE2wCnP
	sZoooraxYs8BhcXkg0iALwexeHsw0f3bw0zY9+egnaqhqfVbvtr85ps9r3037ASaK3JFWZK0UiW
	pLCFoJLXsZux67YJ2x93I0kmlDOthLBGExMbtJ/pPHASeI7vj5r/9IHp44FTIdXMfkAQKJrF29M
	ENbShHvCWAO+kcfhgbcfn50irFjf8FpUYVgVoHJimR6DZ+zmmENOff4kQH5S0JiK7uO1/TSwMSC
	DF3fYaDtNIzP9Sh2m898AX6z6nNMkQrA7Pt8R0wCsR2y8YF5DL5QeF/cfUyDJBfs85oqxjHrRZW
	RAzPewbuE2cjAFsF3AnjddvlsfZTAhXl88Y4p+QJkC7oSbRy0cFbKFiZIsAHRvyAAeppj+ksWqh
	QasVTjJWYO/EgM3VFA==
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr35116741eec.3.1798599037832;
        Tue, 29 Dec 2026 18:50:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/5] python3-coloredlogs: Upgrade 15.0.1 -> 15.0.2
Date: Tue, 29 Dec 2026 18:50:31 -0800
Message-ID: <20261230025035.67221-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
References: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135162
Content-Type: text/plain; charset="utf-8"

Replaces the pipes module, which Python 3.13 removed, so that the
coloredlogs command and coloredlogs.converter work again. Needs
humanfriendly 10.1.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-coloredlogs_15.0.1.bb => python3-coloredlogs_15.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-coloredlogs_15.0.1.bb => python3-coloredlogs_15.0.2.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-coloredlogs_15.0.1.bb b/meta-python/recipes-devtools/python/python3-coloredlogs_15.0.2.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-coloredlogs_15.0.1.bb
rename to meta-python/recipes-devtools/python/python3-coloredlogs_15.0.2.bb
index 31f75eef62..78591cb8d6 100644
--- a/meta-python/recipes-devtools/python/python3-coloredlogs_15.0.1.bb
+++ b/meta-python/recipes-devtools/python/python3-coloredlogs_15.0.2.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=764e737b117a38d773609885e8d04f0b"
 
-SRC_URI[sha256sum] = "7c991aa71a4577af2f82600d8f8f3a89f936baeaf9b50a9c197da014e5bf16b0"
+SRC_URI[sha256sum] = "c84a74f0db021a6af3a22bd99f545b1123cd9a8c35f04935c2eae2c7d5d4f4f8"
 
 inherit pypi setuptools3
 
