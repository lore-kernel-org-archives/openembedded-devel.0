Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4834.1798097501378054673
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QFIWIQ5n;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so2037644eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097501; x=1798702301; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pjzIrUk69Vkz9CWtUPXmyyscaNTRvVyBjjaq6WoLxn4=;
        b=QFIWIQ5nZR209UbCeu3jdGX9Mc+6icEma2GToTgxPeDrQlo8+tkawLrZTB5M2sa0mh
         J3CyO1gTiWYmY+aq54Ebzb1TUJuNJmO1XKxt9DtwLHSCcKhZHcE7pqBiefsJf3ckj0eH
         x//pKfqxuYcJ73f//96OlgYRPtv4oRozSdf8pXxYBnvMmmalTBn9gjo/Wo/EnQuXdvfs
         xOzhKdJ0vZUKhmjooYOzyAv6O1yqN+hWAHSkfC/WB9ne9uNh8kGO03crlSuYyieErag+
         OIqFjBa7CaeDeUCS70gypmvlY3jtiYZ3HrwmeUoheQZKUiSQjubvfIwOZB/1dQVoPwAA
         RaOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097501; x=1798702301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pjzIrUk69Vkz9CWtUPXmyyscaNTRvVyBjjaq6WoLxn4=;
        b=YVEl7CJIoMyDF66gJ68nQpLNi3NgReR2mGoe6mXVXMUQMvPiOlSBTGtJJRj7BLJczy
         L0luGggdPbpvyvKaTZxEt+7h+2WNEo8JOoD+Eu/8o6PKHNK5rSGIIQ9mXqJWlTIlUtXL
         JMDBqh8BzzhU8krPZLboilHFW555fASjVICkRoNDG1Bn+D3t/+bMQYZVM3Umtr+NNuZ9
         eNRB86n/gqcEWF4ESw50mULtxYPZZAFDpTwsdWVeEmxW5b+7UtNYU2wyVka3U49u+055
         GLKbONgygMKxjn2YL2T84eS2Jmw1kBF1DTSHjQyX6rJK9TUo/3EknamBRtYtf4K+henL
         XBgQ==
X-Gm-Message-State: AB4q+uHiPIi0LX2uUwNAJjCIA5SyWI1flnjJznYICR6N5+qmONAHwQmu
	x4CGiLJmMjzasuTvAoOWTp/w72z0rEqb2CLNHjenP4MrOIUeG4gwdOkaoHxdwvKNadt3clyE
X-Gm-Gg: AZFdTZcBlqBtH2GXUApM5YeMi+yJpmvaIqZZMD5ytt0Ub4OX5QLhX0jJUnnER76fKc2
	A2l9vK6xk0LGJ9Lak/yPRYSkPhkwT0HtSy8vXGs7NosGi6txTYNCeRmBFOQswLRCOmxQkq2xUQC
	UETSM0IGMSkcZAdwjyrDJaw7ZzH8QHyosgYyzmP8iHm0r96WeZQ7HtxLZFto8t2plZQBWnkoR6w
	FwZheD++MkLtPTM2HMoTYo5gDMg5TZEwDrvVC+7Zi/hwuOMwH69v22Gsz3lgzSQoawpjU8iFeLD
	1J1JVVez/OAWGTwHM5h8QU+nX/LElkbZO3URgfaEdNxgfU65SbnbhnzaUOJZk9mnAHnjCO2J4bI
	RaCu4yGKRHvFg4yZdGMk2BpvjJ4H86uzgGj53/eOUHJF69nw8lqo2ZaxizeFUl71KIu8or5Oh7H
	K407w+YG5uJujWGBXII5mkNqXcfiZ5EII6zqpy3KMPhkVmvDOAkr8bhinGFKwJ8wC0OIdZZnocx
	KEYMMyb4DG0TOpneKNpSAy60NggP7+L+kA29E3lD4CuKOcF3/ueyyNJRzhPvgdcJNBnd3DiJ2g9
	SwNgeILke4jjSX0crx9m8xXuzjUfYEQFsuyBhzbAGnwUC2mw6Ipdv0yRa6LRMjkBZwFMlGAV1+S
	EYvCNB2MBevgq8KVZn6pdfOcusUvPHEMqS17A/5MV4tRevKLie83+6FYPUYkJyvKR/FKBABEOu/
	EoUhO4v0+NEowiWgfzMveF1HKstJ9LbPK4FGb2ZqIzlNo57GdHDCIya90L6i7tZuRrkGVk8YXAS
	PM/kx/r+ndF3GUTujc395DW1QRWY0m1h8sEMKGd7x/6YoQOKFD8NvHrmed8jiVxAGrpf4tCYv11
	/JvcBP7uLNS1V/oy4O/89/GyZE6RUjSj3fUXzVR9Zh5zYBg=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr11636643eec.16.1798097500662;
        Wed, 23 Dec 2026 23:31:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.39
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 09/10] python3-types-psutil: Upgrade 7.2.2.20261217 -> 7.2.2.20261223
Date: Wed, 23 Dec 2026 23:31:21 -0800
Message-ID: <20261224073122.706846-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135009
Content-Type: text/plain; charset="utf-8"

wait_procs() keeps the process subtype in its results and callback.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...7.2.2.20261217.bb => python3-types-psutil_7.2.2.20261223.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261217.bb => python3-types-psutil_7.2.2.20261223.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261223.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb
rename to meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261223.bb
index 4f8be79ebf..7a129d1f3c 100644
--- a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb
+++ b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261223.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=ec038232ab86edd7354b091c54e190e2"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "750b33c29a19f4932df8de26f583c29220c2b830261a682310dc09520d468697"
+SRC_URI[sha256sum] = "c6b3dedeaf7ec401db8cf2a2965f5dd2e295dd205fd931f3448263af453cac8b"
 
 BBCLASSEXTEND = "native"
 
