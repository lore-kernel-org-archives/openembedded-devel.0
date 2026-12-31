Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34394.1798721626420834290
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lgj0NyW9;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso13483324eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721626; x=1799326426; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x48PYUrjxG2QzbP3nMHk2Ob8ztqTi7XigcvzGq81/IQ=;
        b=lgj0NyW9g6a7l7tVx658QZYpVe2pgFivblJHFWQIfvaW+SLOU3Nl5H8tDriA47/rUt
         poacgq1LaLePtk07vKiXkMYLb3lvMOyHHdL/e+uVyP1XVSe3SryrSy3X32jYLVzEAM7y
         k4KpZxqCPKAdZQM1s7tpiTPchvqBmhLSsa1bOFihSMyuybzBYvYTWUT/yLb8iM4e1CYp
         jr8hJKEj6InS8mOUe0+0AZh92bRcj92vpaWpnrLjUJAeHPMI3j6AUWOFmVBGihVykERO
         WRq5v/SvMYlXr1OgMn2DUIkoSCKCI45NF7VuwocnPAjPBxk1vzW8PknhlQbAZzMfYb14
         pNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721626; x=1799326426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x48PYUrjxG2QzbP3nMHk2Ob8ztqTi7XigcvzGq81/IQ=;
        b=VliWe2xM7Ox1jWmcfQ7X4uG7NePEcPLMjR54Y4RegUs6P9RKJgzCP2ViGazY40jZJb
         1OI/K8Qg+cQ4uIjMS3n5opV/vchj4T9/vY5dqz4UBa/nURLEH7eLVMbeD0EqGbW4zPgJ
         WaLbQT9iXftHk6L2vMx8kQdDbPpO3RSTldQKp5Gz+ZFKwzpNXyv8p6Avi7UKL6kuMMij
         t4NSDlD5dhPTQJhlh5MWsuEsBpQXuyivYgq05GjSVYp2RCoGaohYm8ml1lr5zMxEYkD+
         s+999VuM0SG7d1j87LUxzBNz40U0RK5X3MsiBC/GqYT9e6gfarKTj1tG7hlJmKAieWqe
         wpSw==
X-Gm-Message-State: AB4q+uEg/ixSwl63hImpZqpJbjC7cGDq3J63jv+FNHr8oKwKHeY2ukbU
	YFkpOMwFzgKpJhKo+PUCjF0QEThXTvDdGmSuv1JwxpFNmPb8Cedfrj4zcs2iFVN9kUc=
X-Gm-Gg: AZFdTZcdyPfMHSHwrbgNA34rK7zBWPMuDNNv4unS38L1M0UcGeF0+AcWN3mKK8MApbb
	vd1cfokTYbTEg71fArhrRBsNdhErkzH7hkK8XceksdUHZVHVBevAOyjn+QAz73JaKGN9dDt499J
	ZHtz/v6asFZFd/HnTyrJZqLIqbSxj8jkS+tyFDRo7+rJn0dc/7XBGpww/dwI6OV0LOYjaxVfqQz
	vf7KG1nAqDHhLANL/Dnm6o1WbNq4doWKCtZi62UtqkHrLXLl3HmJlCRJ+ioqcTW0rBL3kXanBKF
	Iu1aaMle9WNo7sj7J39DxFhfVHw//thga1maFfoai2RyN01OdPNv4tLX/0CFii1dtXrJrdf6Y1v
	mtqW+QtfNddJt5dr2keQ/aPNSkP9iZzocVADfPGNUt7ndUiVOvTmBEKLmrCJgQPOcLnm4F0vbWD
	4E1z+0lXEgxJwacNJT46tHoLVrahLZI6L4G/V4QmJcF4uW7m8aohypQ4v6FK5CtRe/ZEctYC5vW
	X7CthJ7Aa+aeEP/57rbUrdInuXHpSJbTiL64EJXPPMFA+urJKYfIN4j7gimI7ycUBEgTXbrBOTr
	GTqn645NjRW54jQCOPBcMEmM3VtWsm5lxldUy1VOw8Gb/MP2h6abOmbFDozvm9LPxj8kzCopDqU
	qny5tc8FcQpyW7zBE9L9LaX1T/4TpkxY99mnAFR4hNpnldKhezXKqrd8XbKwjCLHfMWqbKjW/YV
	SVBg5bh15XrTnxIMJaZxJVV55mVIWtPrq4W1nKDG1zyRiyFh5ldat7JVn4wCNVgZQJjSa7Hr9bw
	k4mkQxXKph4hO9FXAd4I/rHNb6kBrff1TTy1hyqCwGQtsBYFH6YlOjhdSDln0RZ6LquAclnLfxn
	C4f5Xb+H0BYbR2hp7qurXiRvXQ==
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr45784564eec.9.1798721625765;
        Thu, 31 Dec 2026 04:53:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 09/13] python3-simple-websocket: Upgrade 1.3.1 -> 1.3.2
Date: Thu, 31 Dec 2026 04:53:32 -0800
Message-ID: <20261231125336.167904-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135230
Content-Type: text/plain; charset="utf-8"

Only sets the minimum Python version to 3.10.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ple-websocket_1.3.1.bb => python3-simple-websocket_1.3.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.3.1.bb => python3-simple-websocket_1.3.2.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-simple-websocket_1.3.1.bb b/meta-python/recipes-devtools/python/python3-simple-websocket_1.3.2.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-simple-websocket_1.3.1.bb
rename to meta-python/recipes-devtools/python/python3-simple-websocket_1.3.2.bb
index 97b49d12e1..4bdc05cd25 100644
--- a/meta-python/recipes-devtools/python/python3-simple-websocket_1.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-simple-websocket_1.3.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=9d272c9fe2437531b5bbecf4fcc82e24"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-SRC_URI[sha256sum] = "2677e5cb6046e77772aa4b286a6fafb05cadbcf62f260b9115d62990ee866682"
+SRC_URI[sha256sum] = "e2a4651c66954c395fd58fb0058633d8f033e7ca535a59e15f7b9e2b0f6e9a79"
 
 RDEPENDS:${PN} += " \
     python3-asyncio \
