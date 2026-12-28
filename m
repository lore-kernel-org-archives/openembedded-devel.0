Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25856.1798440322151342826
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IL3FOWCY;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so5041590eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440321; x=1799045121; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hb2GISTYT4yQ9JYEpqV53w3gevZu/SlD8oc9ewf9Bpw=;
        b=IL3FOWCYFP+lALuOHX+npLAfO8rUQ7NlQXVziFWdJR8z+slg2pWt+Xgatyc8Uoy5+J
         Kxl5RflJa+IeDNtB64ynp4jHnijU0GLOiezeYpHKBPSahFDpQabZKPDuu+EnX+l7B4Uc
         pID18u/zBPXv0dW8SyrN7VsI15YbCR4qBKxosULamw5caSt+imdGrOiztT7LPwSMt4qZ
         aM2mm89/guTp0v4bS/oylX/Ui0XF0JU55E+F44mk9wE5zpY5kgk9pm1LXndTlz4rfqgn
         VHxKzBtLsh1xYEV2Yy92rRcwqHdzbiucMxoQbBHestg65E0ddwif7tqZwcmLA/3q6Exr
         dWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440321; x=1799045121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hb2GISTYT4yQ9JYEpqV53w3gevZu/SlD8oc9ewf9Bpw=;
        b=ijY4U5M/675T7YWNoFqAkG/CKjzIAABsL2H7T6bt/ryWXeJwT+c2sZOnBbs9zO1X/5
         DV17SxD2a5nvaohaweJwI7YmhofUQe5OXvTFYGlutFrQEidW+SGI0YQgojxt6FIWmSaG
         LCygu8mY1w7X1ykGr1Zqy8J3KuUV6u2+WvZ8HqIrF02E/8uEp5COzfgZnlp+lXVWF0+l
         GmfHvib2lQ/3qCTbFV0yi+3xAuQQ1brUXr96FmOsWEczbUWY6K78eP+UDnF3moC21m/o
         /EVS2SzJDnNMl5ON0r7NtojzByaG0Y1yJlUTSRHh5cytcaXVf/8ZCzyJ7VE91Mfe+0L4
         SlzA==
X-Gm-Message-State: AB4q+uHSmftAAl2OhR46iKIluX3k9fKg2J9rl5cMp/sKwIdm6XMURh4d
	LtLbJSoO/+0u1PermYpI72VC0hxwWRZtkgTq7EexXxWCBop+eJ+EVFbubK8s8IpvBTc=
X-Gm-Gg: AZFdTZdiXBU2+XJPUrxsBiqmbJQC/YuZO0KjrfNpiK+5Tf1yToFlunVsD9QYKxQ+FFp
	Yg56yv+vTaRQ1xIcDii7i9OHMhTFN6oUKprq4IdAHGgz2dovHZ/dETpSmndtkyFz0oSow7nWfeo
	t10yHeAvM/MygzjpXSVg/p0UDt8vuvqM3YKxq57jCBEqM07ZqggB6Ix+TTk4PYWsyadGJWXJRf7
	fT+lC78Am3kkTtdqXdMWw5aU6/bS/2YYrcHjTskr9J8EYeWNj17XMp2HGhPOUY+ucPSlJfiuVUj
	/L63jEysXZWUlKFl0bLPtaX5FpJExAKAJzC7NVCGWg6DfO7AKdvhVc9W8scYEpz9No6NbZFGaDU
	gMdTSH6UJmJCLU2ArzBEve5P6xTRJEenV41CwF/tBNaLLR4/FOuS59z/m1FeHqLV4lywgudrexY
	/pqKxaI/SI6T/l+lEQCyH0lbek+9279SJnbQ2hs/BVRZuq8xroZV+xZsWGGiyHGdhUHL43E1DEb
	G58LC1g+l8GAmAmB73rr7MSA2qQqlZxFBUg2+P+IbfHL7XgEBFzUYyKO71eZvRQe+3fL9uI/GbE
	uc/c/xjVKtQGADW2D8YF0bGWyM9fYgCHkuEPLfKDzcJz8MaYMutmn9yBPgjvXnz4d8INEdVj5Lb
	yIca/FCV43gbEmE9WK2GvZa9kp3Q8c+kF5IvqafGbE+uxWT9F/nhCYhu3bpD5pyOEZ0D7z7oUVn
	EIomQEK/73dIkEjcaujfmfe8bpl4BVZuSPeOCIXu8DCLh6goq4gwdQsFiyBr+HyxtOfagZqiOFR
	k8qO2Zt2CB4DeFvin7WEaBwHtEPvM3A82QZzAByNHahvDL2B3t+dFS+8hdO3yoLBqGyRXhPVZ86
	SiFjwsSrUeTWTs1MpmzhxvUG5Co=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr31414506eec.1.1798440321446;
        Sun, 27 Dec 2026 22:45:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm63494087eec.3.2026.12.27.22.45.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/2] python3-fastapi: Upgrade 0.168.5 -> 0.169.0
Date: Sun, 27 Dec 2026 22:45:17 -0800
Message-ID: <20261228064518.1121396-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064518.1121396-1-khem.raj@oss.qualcomm.com>
References: <20261228064518.1121396-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135120
Content-Type: text/plain; charset="utf-8"

Adds app.mcp() to serve MCP tools from an application. It needs the
optional fastmcp package, which is not in OE; the new tests skip without
it.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.168.5.bb => python3-fastapi_0.169.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.5.bb => python3-fastapi_0.169.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.5.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.168.5.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb
index 4757944cdc..e88a5fffc0 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.5.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "7d3b4f4377ac398b9e5ccb4bce7aa51f59151b871c6589cb09d5f6ec13e49706"
+SRC_URI[sha256sum] = "570fb89e968688a9e7714eb7b193f9c6b069c6339f2bce15f6864c97bd40eb87"
 
 SRC_URI += "file://run-ptest"
 
