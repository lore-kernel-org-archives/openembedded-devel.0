Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1961.1796453666438757713
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JHSjRQu6;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso2154798eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453666; x=1797058466; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCYcApwcWVgJecKOwP3G7fsdPgT8O3EHINuViKPIifg=;
        b=JHSjRQu6thvf7obydpJmmXwXPHd1OxGArglB2lZ1JkXwRGKQWsrxZ8g73l7BqiY2A8
         bNiS/clOPM46Yklq0VnHr7KZ1ag9X6ovSAa4AyKxy6gQu+/VL65f8FPJ0bZINOZ3yvzd
         cQkJOxJFe7GPKXXY4IrMDPpu0wgSge9TtrZFFPB8oToObXainr8dGRwlmqyE9UwJBQAK
         lpfVcIBWO7Rdnn5ysSPFJ9yzyQqJuifO1AzME/yYsSnWZ8wZ7vBP4ZJRRIY/63WRL30E
         owXDn6nvH3N2hOztg6KJhKVb21hC60qViYvzT8nBXuzwbR/aKCUyb/yLi4ZHpe6d6xYC
         41TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453666; x=1797058466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCYcApwcWVgJecKOwP3G7fsdPgT8O3EHINuViKPIifg=;
        b=HiWzAKmcv+1k0XN54HYOXLCii4P3rRWH92I4F3jd78/BWnFUlsuIW67GI84xDmw8Pl
         O0xCVLjE1taycPb2E0rc+4UWCZLdzw7+p3OHFA4DoX65D6crX4b2b/yoyNRVXmcThwOp
         0JoKjgyIIgXj0cbSHU/3r8TRX7iXRPQcwMrp2VBwPWmfVYhtJL6sxipWwEf2ziZ2FP2A
         HD9Nt67xWOgRVywc3hIUhzbn+oITLNcv+vEutvF8voa7yrOS9Bx5KFlq4+0vJTR8fgqn
         dorGvoMWeiep+DZLyrGY+BbrfV0OrLdFQinH3e51MsoULtX1HAOyDSz00d16YkaL7XGc
         po8g==
X-Gm-Message-State: AB4q+uEG9RLxfDKD+tHJTYt0ju+ojsKx9VRd3ZoCEmNA3rTLWwK+1pVG
	u4aq003cw3WtD0XxeYoagczrzlAhx6jVPey5TmsV8D40aI6IanHZL/igLUCYDWDd+gU=
X-Gm-Gg: AZFdTZd7wOJavB8EI7+wX7Zs+UAUiIZ2DLIWN/Fcy+qg/j3SaTSt9rORdzkTu8l9P+9
	kIpc0ZSgWspgoPMYfJ3BfVTpP7XrTXL4umG+x7vqI+2W82grkVcLyx7eTf7bF76JUOPOZNPeFYH
	5Us9ECj4BCIGITNTuMLT8F2yiycOLqucpewQJrWn+ZqQqDZgU6V3AmlFjR/gj5fauzevMQuB9f0
	mMNZBpN3W53Vb6QG++21HIbAl3GvF8YANVIpOFZr79q0uEEDyDE8B8VYdSf4RWrNTETsY6EXUdN
	oiKDXJtSshd4Npzdt/h2SH039MnI83U9FGjJ/L4Kbox0SUppur8WFdrmWmCWq6u5H2IDy8yaTP1
	HDrn7ZQFVVT+1KLj2SmNhIjoXXpoW0gQUCaTeQigmUNykI/jzjUbN28R8mfJoHcddXYmjM3xJGN
	YUm2v6FsCfGI6KfeR86Q8EuIlGrinMvuMtPcRzoHnRG5kcXIs0SYDpe95ZScNNzccFhzmqWZw1E
	eN3f7DBGNX7ZbkxpjxO6Nkx1RA6FwxcRokBXXqRqdIZZKgzNW0M0R2pk7kAI+caGE4EzSeI1G+9
	fYiA4gp+j7d4gWV4yWYuE0Oemac28PiXi50lfrUWCs1SQULXQYyuZt+pq4LZNb2ux4MwEUdi+ez
	64gVo2qYM8HYCR0Dj6g3BTSzkJdyvWK8u6SpOLIAxVqPPRVljX5NhRNP71E8BuC7qLAGHge0TaF
	NLfy+B8OuTzcOJSNqx1Tg/4MjhinYwsOjXqyh/24MIc8IDX+kMJ1xrHd51NSabow4OzlPgMCL5I
	IO6jkhghdMUQlG5KkExasuWNI5VHc7+9GR28iKum3yZCTB1mTAdpMOuzGDdcwdSvQqAdUBe5Kgd
	BkZT
X-Received: by 2002:a05:7300:f797:b0:376:b957:c08 with SMTP id 5a478bee46e88-387521559d6mr4130165eec.9.1796453665792;
        Fri, 04 Dec 2026 22:54:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/5] python3-filelock: Upgrade 4.3.2 -> 4.3.3
Date: Fri,  4 Dec 2026 22:54:19 -0800
Message-ID: <20261205065422.1022757-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
References: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134099
Content-Type: text/plain; charset="utf-8"

An async lock acquired in a task that has finished is released when
garbage collected, SoftFileLock cleanup handles an exhausted disk quota,
and singleton locks accept the same bound method callback again.
Security: on Unix FileLock no longer follows a symlink at the lock path
when creating the lock file is denied, so another account can no longer
probe whether the file exists.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.3.2.bb => python3-filelock_4.3.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.2.bb => python3-filelock_4.3.3.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb b/meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb
index e505d5412c..02e62ce824 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "4f0a21c70447782453c06bb20a9863ee385ead1abaef22049af79289496851b3"
+SRC_URI[sha256sum] = "91d2427a74e2a5e78a1c94fc348dc8803b5f3f64dc5d6e6bab10bad29278650f"
 
 BBCLASSEXTEND = "native nativesdk"
 
