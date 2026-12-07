Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12789.1796634901778646273
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sJ9KVU/g;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386d1859e1cso3011305eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634901; x=1797239701; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWtm1mrAk5Jp5hkdR/3piFbKc8IPVlTmp7VnhEf1sqg=;
        b=sJ9KVU/gh27A7MApTh0vgTNUwbRAANQzbeVe5NIb3zodxjG6n0hVI/ld2rNocBGj+N
         o+ySesMeoocQ1r8R3nrcmlJtdh5+/q6ECW4ePTM+N2V56rxeD2DsV1nHcZ0RN3e0nBmc
         7O6xNumATCRiMQ5Jj4ZHzZfvzp4pRcZxjfOO1lqLD6c1v6re2o6GayDCFhYJPryT0pVr
         6ATj1cwD2qKdGZ51mo2deadt4SNQ3R0HZAd37p59Xyetd2oeugdiZydqKFb0qVYbecMD
         mGE7YV4pION4E6vI7DLOiGsBqsbaiFRQyrViPL+gsBgruJoHUFUkyn8VVqpZtUdJ+yPT
         D1Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634901; x=1797239701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWtm1mrAk5Jp5hkdR/3piFbKc8IPVlTmp7VnhEf1sqg=;
        b=C+Kczpg1kZPkEorUNgKdSHQjrz30T4ChtLZyUSsVKV5Wv+gIemgeAdSYh3Ac68sFoR
         rb2eD22iU7xbBssvP1P6HZm1aWwcOO651KpMEfC/ba/muSuR+2CEGdqTn4BleLgFXynz
         QovXrZzU/dI2PNsQuLdhmz5EfGQso9VutFkuMlMps2gITnJanAQrK4UEJ1M5ooN4Xb2D
         nJgFkJMcc52y6TA87xuaOrqLdeXz4swg976YsY9hFLPORmYTCfvASqUonDwIq29IIftM
         wOFgVzc0WqZOCmyGFVFWA2z87uNmrH26Qhb/jTQaFnTZHCPHvOHjqPmzFeZczhQ6rV9T
         KY1Q==
X-Gm-Message-State: AB4q+uEHUB2Pu2pVflZtTdAVEIsOOvR6nrmhmpp/CNUJvwY6RzKY1wL8
	+cAIBPkWCOqORb70rtezDx9Xoi3Af7ockufvkIadMlf7sMPEEoq2vn2Jpe+t1ooRQdA=
X-Gm-Gg: AZFdTZehYqA7V+irQVVFCnk9IKuLx802g6LEUxX3/f3RhZIDlsLhotjC2UDVJZgyvwK
	jECdsklRXpdYp/+lmsPCtVNrE03I/tj5qDGNw36DszvX0nHcqIzk8SAGdodg3MOS8mDVmGXXmAJ
	PZLgdMf9rhzDws7jj3z8iXynw7J6jYGbxR0osoahtRlF66727bt6sFT6XMtsJMSipTEKZqHfC8I
	OPzfVmTfl9lCATeatj1al6D3Dpo+EEnu/hiYr5zgUFALaA9+8LOSYplwebG9HgkM5rwM461pT9z
	EyKdPTs7w8z3W1kPm9MMk9Yp6PZ9wFpzmnY4Sr+cUGpLog1dbVO5VtZQgnQAfVCTdlB2zoN8txX
	9fagZH4/r0+TzXGBaL/4K5GVMpaJeiJZB0MGoIUFxDFGsLGnt5CXsuLfYxDd5NYlKD9aXHk6JPZ
	xWF8kB4a/CbX8B03nW7uS3xGmLRta7ichgzgDQz5vL5d7pe86mlWgI/SqJJiv9mJA0cCZuMIzIK
	A1nwULK18T+0boX9teYKBJy7btblcDRlN1KRet379QlIJLdolHXMdGy2d0XOO8WbnBQN64YmAsQ
	HGbbWuRiKylK4EFPvjQZNIDmLiAigg2bm0pEIMjDFUQvzprnLfgiOyVARcjmf+yWNJTNzkqEhx8
	yhet136MIgEIxE5ozHEfPfVJDaQcvwnC91hGzArMQ/Uu4edHoKnFGHXekjl9lr8jKBRmAPtDcqg
	xpIo5EDCJwLhmaBCWQAbFZF4YurVXRwzjfgCSybpw8f5dITI05m5K6YPNFtOdSJTjuNypwdKtqr
	fuPJTNDuf3EEP6N2o0GLnM96bBSkJlhiqJY973BEVwhzrn7qWuIKbiiob4b1PEYTqr5ZR+hboWw
	5SRb
X-Received: by 2002:a05:7301:923:b0:383:9f52:e54d with SMTP id 5a478bee46e88-387520ed6aemr10558422eec.8.1796634900982;
        Mon, 07 Dec 2026 01:15:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:15:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 7/8] python3-tox: Upgrade 4.67.20 -> 4.67.21
Date: Mon,  7 Dec 2026 01:14:52 -0800
Message-ID: <20261207091453.3768259-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134190
Content-Type: text/plain; charset="utf-8"

Bug fixes only: stricter validation of TOML Command values, factor
groups and environment names; '+=' overrides work for constraints;
invalid pyproject.toml dependency groups and an env named ALL in
'tox depends' are reported instead of tracebacks.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.67.20.bb => python3-tox_4.67.21.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.20.bb => python3-tox_4.67.21.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.67.20.bb b/meta-python/recipes-devtools/python/python3-tox_4.67.21.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.67.20.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.67.21.bb
index c490c5fbfd..f05d0398bc 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.67.20.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.67.21.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "9c2eb19b0957fda391cdb9c6c16de1795387613745f34bf6cdb89fdd1ae1e3b9"
+SRC_URI[sha256sum] = "4ba07e0fba341e3b16740fd227282bbb7098b856eafab6ee2d20140cff4d77c0"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
