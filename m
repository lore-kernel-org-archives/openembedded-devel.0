Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32583.1797073483753297659
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jceN3lXG;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so2794880eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073483; x=1797678283; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHZnedG7qNtkBGqkTCmWjLs6N54ojkXy28WloLP5cno=;
        b=jceN3lXGbIGM4sw7PB1crtcJOzbroyvowPrC9K3VgjENdYjNMe60jQwSWDo4P5bMsU
         X62nQtdEUHoGFyeuV6qTIapN1ihW5nqQY9ZOdenBeaiZ6TD0aKO/Gt5Y/ey/B3xyBqaN
         LrvJRL/5K8dyTeX9HOL6qqkLKgbt2nrE0zLnmXjvQkDPlvQyZy7QaQulKkPtO+td0gFS
         Mmcf6xMO4ahp3aEE1RMOtw37nUR+dV+jxbsk2qa1pGYE46NHI6spuABpwY9+XL6DxsYO
         D34Pcs907jE0dbLUUgM87vPSIn/dzMMgoBcsZmvu5lEmMgy3fxSIvsZPKzuSn6TWmA8O
         gQBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073483; x=1797678283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHZnedG7qNtkBGqkTCmWjLs6N54ojkXy28WloLP5cno=;
        b=mDgS5875PbV7TvpbBVI930xyEXLoKMpLc3WE0W060e5ngP5UHVxhx8Rk+NRzA8ldXw
         TqVjEnSJs6bHjFpCW2tKga3hxumdkVEyP9zTlSfF8HsuCBXgiUJiFcmk6ORfZkqNbnee
         wu97WZ91a+goSuZobhPx0X/PxESwzOM6eUnwwsH2xEODzC/oQrrKmqLcksS0vCIe04/W
         jkWs1XUGv7kMwTcEhaf6wRMaTpohlpjaNlnjAcSDqDAldJQffpIRyGDOmT+4SPR5YFxB
         BGMll5q4gIZqu2+in6WWsxh7HVo+K9FHd1fWVBRQib1xrKn8kvSAH/fIju5cTg+9jzMw
         KHgQ==
X-Gm-Message-State: AB4q+uE9c1dd7q7LzheJsoUdODFOj74K/6VSlb34jxA/gxgeHETbFYvS
	Q0JyURTbZFGRvHrsnBb4zpNe8fzCRccUDH4msMpnm/PF1Dp4F9ky90gCY2D5COLSeQs=
X-Gm-Gg: AZFdTZcLncbxQuRoSFDY2jr4uykboyeiGcdFjAWorP1le6D5a2zwhdyHo9ovHhUGREM
	X0M+sjmokfnWbEY0i/a1rbJL7QsHwaOUJr5kWTXj81p0+187WNlVyjrs2jGfPbULhQ7PLHWa+b1
	uzk1b+8HDfB/lz0Bg4Ucvnz2EVP+f4sy843H1h8FWQJ5MzCRzjXrWirvOddeUkKOvQiotkS062L
	Eg11IZjKb0YRRL2Vzuo0WY04AH+rXPPlR5UsmFfojEaDNpt+HqAdBaG5TOLH7oT9zPs3g7OcDQw
	0gSpd84TNhhpP8/0mJQiH4HQw/oH3Y+WeON8w2m7T5HfODHhLEBLsvMfJpSv0m90G6msDjDnCpF
	2ybxn5Izts5Ay6DO/0HV/dTkANX8ymZV5dRYAA4EUxQ9gkhekIHQTjkAbC3VLN+qA0fLX/O2km4
	sjWVh3U4ultR/fH5tcypETM4Mauj/IiQ0VO7Y1Acv+IPloDbfrd6QC5s62yMj0vKbnP64MtHHF+
	b40w7DzHXX/w+D3ogAK7CsGSbgZbqPVbg001AG0KdQaV7+BE2bGF9V+XieTdOPCYYOLj0TnRxtE
	J8AA2zL8s9ohvRSmrvGJVdGSiPDtFW8WRL8oUzW5WAjKWCvYSP0ChmFLbBy5FV+oLeBx7JMxmR4
	Cbnn+u6aGpdI6bsKP9JIiDHdGJxaDmMMYU3ZNNhDu+YFCJRmwZWYgin45FtOI+M9XtgUKghOJiF
	9Cb0Hz98g2IZj2JDVe5SCP+JhMF6OXFTgH8HlzKQS4RVTYgux7qnNgGO5AFjFFaN4UWmYndjmkP
	GrsQS1srEQ/1ieAtJiglo+BDxIRbLQO/NNIFbkbr7661MpLE3Ol/LnlwVKBeb8uCq3t1c2NFH+b
	0G9+m0jmnWuIdr1nYISThjS4Dw==
X-Received: by 2002:a05:7300:80ca:b0:389:147a:fc4d with SMTP id 5a478bee46e88-389f64011f7mr1653891eec.39.1797073483114;
        Sat, 12 Dec 2026 03:04:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/16] python3-pymongo: Upgrade 4.20.2 -> 4.20.3
Date: Sat, 12 Dec 2026 03:04:26 -0800
Message-ID: <20261212110431.3650968-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134376
Content-Type: text/plain; charset="utf-8"

- GridFSBucket.delete_by_name() and rename_by_name() raise TypeError for a
  non-string filename instead of treating a dict as query criteria
  (PYTHON-6160)

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pymongo_4.20.2.bb => python3-pymongo_4.20.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pymongo_4.20.2.bb => python3-pymongo_4.20.3.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-pymongo_4.20.2.bb b/meta-python/recipes-devtools/python/python3-pymongo_4.20.3.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-pymongo_4.20.2.bb
rename to meta-python/recipes-devtools/python/python3-pymongo_4.20.3.bb
index fc71a2aa5d..d27a23b0f3 100644
--- a/meta-python/recipes-devtools/python/python3-pymongo_4.20.2.bb
+++ b/meta-python/recipes-devtools/python/python3-pymongo_4.20.3.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "https://github.com/mongodb/mongo-python-driver"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "b6407c115176d9aef64594630b8f79ea10d8a272dc2df586b158534d7e152e16"
+SRC_URI[sha256sum] = "2dc2e0ac5a1ee464889d22673c63942dcd5bc41ce231c7d5e29208efcc9ea450"
 
 CVE_PRODUCT = "mongodb:python_driver mongodb:pymongo"
 
