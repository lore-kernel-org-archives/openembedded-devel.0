Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102491.1797348449663046931
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gYrGPiNt;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so1761613eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348449; x=1797953249; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIlChWQ4jT3v5so4PUpttgw0i1N/RdKAfMcDs/5LpYc=;
        b=gYrGPiNt2k2BFcUZ7slGo76uuOw4McUYdOseSFGTNv4Otz6S+CTXuP3VTd5uqmWxb7
         4vduysJmxF79ZQxzSfznQl9vNZUxfDvzcUjkyZrrQA36GmDJB5s/DvZTDGJsXaSibvwM
         Nsb1XaZrOL3VLiyqe9C9a24Z/VeaW1+SXW1cbE12be91vgPcmYYaiOZMjLFCH7XPTWtJ
         O782Q43gzZB4D6mfuoAUHLRpzKz2RKM1MYk2d5k2rk+jGDLHJkxkHDlj1dE+1ItKApeI
         QLe7iKeHt7vefw0p0CtPoIDvHvwY/DL0oQnO2ITeenh/bJeDg8KotBf/9+5DzFfOg4VM
         emNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348449; x=1797953249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIlChWQ4jT3v5so4PUpttgw0i1N/RdKAfMcDs/5LpYc=;
        b=Om4YqR2lE2wbkuSIXyPvy9g6GFrEYS4yw7omF0umjUgXpH0OHMF2Y4CCfmlknySNyS
         e+vhaxo0RHh1ICfzXDQkY4APxbr7qp563pz2fO7R6PWcYkNumU8dR7IJce6CivDDyBEn
         op4KD6wGA/EZOqFsKLh3BAviQrjhllLsr+dohjCVB0NktjvVfEb/RANDtWo9C2zxk8PP
         29cAAdfT/fv/ie2pEfusjNIWKHGCKYKGWDIlOrpoZKnUkdsLmIC9Pt37FW61bg4wO8E6
         f3ojRYenHtVwCv5w+QOJr5OM5MpumpHHb2CIeliYg1kwJGc8is4w0CcXe+bOwQh6YeZu
         KFDg==
X-Gm-Message-State: AB4q+uFz/ytJr+XZiowPhan96rZLu0w1ieQIZuA3SXn1WC1kc2ltsuZn
	P6EiHUlPfez3MHehTcr3HWskcUdCbayzpEaE9GleqqRTAvU5XctT4+EpmbzFuXoit4A=
X-Gm-Gg: AZFdTZfbL1ra3/pLgk5cd8Q5uninjmyNakoJbx4BsvdCmDuRp5gtl/aMwjhoCQc6nB5
	fPD85QZOcpuyb/T++gTXWRSlHWL0l6vXStW+DHPv+48dsD8tM19bCEMqCOuRs6isYrKs2aGR8t2
	brBTMOm2Pz9tJ9H1XiURpyiLMwlLR5UqM+M7zNEfgTkAbOeDl6WwW8vfuDKlAUR5q6xnbyeAdQB
	MLtKlOKMhEo/I1V1u7igjTRPqD2X+MAwg2LJeNFLyZx1Z4gp6Vq/9ujnOj16kpjA6IYPCZRJhgY
	Gv+TuVfS6AxnTqm4BrN/pABNtSeK0O5HwzGFQ1YUEbuapB4JY7htgnPUBg/ErBcHop4Nrb+Q2uc
	Ef5VOpVzaH637XiZ+5Za1KOn/SyB2k5XaIQTGsEsAVP3M/igHRCWsfwRPD/9YtzfY82mQQd584a
	lIKJU/M/JpVJGIWGS1Rg/vseuvnuor/HWt855LqrWP+blFqLJbqrD7T4WO0iXfCs/bAB2GhZ7R/
	DZOUe/tgxAHWuZIV0u/IPNhPLSFkxl/VxBMfv8WiM5QCLRuV9vMsE5Q0ljPTjn6J15MfT8pFF4G
	KnRz+29k+1dfjfbAJBWkcRfEIkqwFhLzrhquUtyaQCrycadbkshF2cGite6OHm7x4dztDG0E69T
	I8W1N8sasBizI6rVtgaUK3s6jcy7BWE+xoETiU17u6Qxobg6IiQXu/WfezLMozfggtkTT5yh5d9
	UbWJMY9m2+HdXNeiRFq5+YkxmdsZS4Jbxdf/59Ma0WfNNqpm3Ev62pQb8NNPZT8I6wTz6ps+NdS
	V/66Okl93GpJQR7SigcLvPNs8DgdpfiN2TABfJvSKA86ZTlhM7PaXQHECIcf+cnbX/ZwyXxBCEd
	XojYu8az6jw4KxQuhbXBf9KIzw==
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr13511014eec.21.1797348448966;
        Tue, 15 Dec 2026 07:27:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/6] python3-redis: Upgrade 8.2.0 -> 8.2.1
Date: Tue, 15 Dec 2026 07:27:20 -0800
Message-ID: <20261215152723.3934674-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134483
Content-Type: text/plain; charset="utf-8"

Bug fix release: cluster topology refresh and READONLY retry fixes,
async Sentinel pools no longer reuse connections to the old master,
PubSub re-auth and reconnect fixes, MONITOR parsing of trailing
backslashes, client-side cache keys keep int and float apart, and
several TS.MRANGE, vectorset and search response fixes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-redis_8.2.0.bb => python3-redis_8.2.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-redis_8.2.0.bb => python3-redis_8.2.1.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-redis_8.2.0.bb b/meta-python/recipes-devtools/python/python3-redis_8.2.1.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-redis_8.2.0.bb
rename to meta-python/recipes-devtools/python/python3-redis_8.2.1.bb
index cd8b6d17dd..fab8d8911d 100644
--- a/meta-python/recipes-devtools/python/python3-redis_8.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-redis_8.2.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=609ded3add9111c4c6e102f1d421d3f8"
 # Prefix archive to avoid clashing with the main redis archives
 PYPI_ARCHIVE_NAME_PREFIX = "pypi-"
 
-SRC_URI[sha256sum] = "58b1493d83ba8f0e3ffe6bd781194ca5c01c91267ae03d29c1087b0b3c7d79c9"
+SRC_URI[sha256sum] = "5006c60d5f9d2e907cd8e6c6c86353cac4e98373a3325f12bbfca8d160c5f9c7"
 
 inherit pypi python_hatchling
 
