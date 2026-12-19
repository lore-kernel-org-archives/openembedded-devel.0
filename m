Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10288.1797657115987774212
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZEWF3vR5;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so3263169eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657115; x=1798261915; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U73Xl3R/9wA2qyHqQwch/Agz+ujJMqSe/BEqoTSK9rM=;
        b=ZEWF3vR5Lglu7JUJOUYw3s8XfZ7feabYHTUX9iMffzLFqfVFzcifk+RGsSGehYrkG3
         loyfASgM88gvZMxGuITBCUZuh4vOwkM0oAxNTshGQVvG5ieFAJlgq5OF2OIl9fbpmJis
         5vTuUeaBEFbGRND0nv73hlAnLw8MzGM+R3i+JIXdvMTD8/u6cTozLWIdqZrhRFlHBJiV
         J5AmRJgQwdBYnjXIxf4960ITDVUREwVhZ39jNSI3KlqTTdQ8Rm8qGGTjrqzSNPqWksjj
         kBvVhLlEkEIogOyCXzUSJoF9dY7252YXE5BtB4fiOd51Bi7rS4WrPWykI0Th14dE5ApZ
         Eokw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657115; x=1798261915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U73Xl3R/9wA2qyHqQwch/Agz+ujJMqSe/BEqoTSK9rM=;
        b=SJ2zWTydDSlHqsYejz5wnJj1Lj26iAa1ACke5ijpFiiVwSsIrvlThwoWMqQr1ezqeb
         sZQ2/Fa3wHoQNF35iasYXfu2cbSZkANPGF5Jlx9w3rN/r7FNqjbXbgpl7G3GTcKuNMON
         8Q46p9lD+xpvhiMQvmhZX3Xu8+3+NQ6ljrGslonP8id+OVIIbB0NrqNan3SZIWuPm7j4
         GrOFsyBm95WqPJzUw7ReQ7hoFdKjfMi36vMUUzNlIcLc09OkXloiW/CnoIraq4aoXuJw
         /rJeJvnw86NOyeQZPL2v/zYjX6Z/3fkuQnjsR7o/EUYXsvizKZAATPIQ8no5Ojd7tDpY
         v+Pw==
X-Gm-Message-State: AB4q+uFLcDu7h8tFEoDZRFoD5sS/+9GGgElaOp46x5aGaEqmTKe+iPIG
	G0r3nnG7MNIeIJDTiHHIGecZukcUQlJQfP1brLut/eupVGZ9hHxDlzraRHVx1wpttlM=
X-Gm-Gg: AZFdTZceOAXqqObLA0CkLt1vbmydS0D8eFwtWwwFOBUcLFUydJBious6c2+ifLWZM1B
	YoKYjee5Od7A/PlwR/7PXD72QMMyJ0KSkQmUlyCmaV9l4z4DpuRjCBLZ3FpReWAG79i6etw4Pv3
	J3I2r/fZlC+cU0HG+33Gc60YQne6B1TaUWziREgd/vSAjO8YNFLdb4nb5AZAP1WRXZlqNOZh/b6
	pRXB792WELeEtQJt36/Xrym94Gjt9DTHGp5krD0klqaw+mBp3ocZTxlRAfeplXSag6l2LpXZhor
	SxEuam/pdDSA5Shu9gG9KVJBN1MIWnkHx4YGloX/sbi9EsmieiR6YRPgAqw/JcNadkG+LKALTrV
	MDR0lKMZNeHLPf8sIhlQxNe9hSmCl1rbVA6STwbTt1I9cfuVFT31DrWykB/KxqUDVENO+Qqvh+x
	8BNNMTSPtvp+XiyWZqUPomGPEgdTseI5bP4UiE0wNS0BjCJw4UUYo8YGg9drBT4ah7N8lK9CJga
	R/hGmGdvWTcntsqTl8fg/tMR5rY/9fIS4I2ihDso4zLzZbUxgCyqG4dJlondDre899X0SfQKEjw
	4mFwBsaSN/tG3PtjMPD+xwa6dG6DOPmEZSdjKu2Dymdk8p0w70giJTVcg3FWbsNr73zd7tdu0QO
	vxrIcVV9OaclC6O1UpvHA2X+BdFklzxn0/GEzQ6CYeMNfA3ULD0qpFCKfjjdXYImk4cknqb8yQN
	KNNLFCK5UZVH1Gunjtd84lfwQvtbIt2VKv+oaM9wEJkKYdcm++0Do1MttJQ4lBGJANXe9y1XWpo
	S0SkDBtYiHoMSvb9d6nHOreV7TAjnVqMvY3D5Mgye+GPIPa47fyPn3HhnBXEnK8KRfco394kOj+
	m9j8cFDG9LcxuT18bB/m4KiTBQ==
X-Received: by 2002:a05:7300:8196:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a9a383264mr1061083eec.14.1797657115330;
        Fri, 18 Dec 2026 21:11:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/32]  python3-opentelemetry-semantic-conventions: Upgrade 0.67b1 -> 0.67b2
Date: Fri, 18 Dec 2026 21:11:21 -0800
Message-ID: <20261219051144.75146-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134676
Content-Type: text/plain; charset="utf-8"

Patch release to match opentelemetry-api 1.46.2; no changes to the
conventions.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ....bb => python3-opentelemetry-semantic-conventions_0.67b2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-semantic-conventions_0.67b1.bb => python3-opentelemetry-semantic-conventions_0.67b2.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b2.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b2.bb
index 78bb4b8aa4..df49f90a51 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b2.bb
@@ -5,7 +5,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "5df8882bf844fb44d1a8e9be1ac71264fbb8a810e3a88bc677677f486c8e6208"
+SRC_URI[sha256sum] = "cdde2abfd9599c97a4bcf297a1554806e5b006f86e5213897ec6c14505bc4f90"
 
 inherit pypi python_hatchling
 
