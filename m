Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34395.1798721628176164936
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X8T4oTRQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so12785205eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721628; x=1799326428; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I8JSgG5Tdm0HwNr2lQipkrkqx8fZ1ZPQB6kB1jbBrDA=;
        b=X8T4oTRQ4re9/Jb92SOsrIXQqr1SFrKtjV5w2BAjWIdlJOec0wQY9/H2aW1+1Xl7E+
         ADv/uuCBG4uU6DO8+wsNGodyMwJ5xwMjRKk7jltRfwOePynfkAX8JcwQsm/Gr6LSmurs
         gCyWNgLxG3UwiUQClk82rI+RyvXFWymI+vlxSn4dqnrfISC1N5Op/KqOq1Ma7zsRMpEo
         B5HDPAW3PwVN9epGo+C69peKz4XCtMntw0+A6KyLLfcntH90odFSv1XFwKHNnWR443ve
         Q7o5/RMArF/BGA8dQCwvKeTgiUEbIFd/H5lxGSlK5o/nbPVvGkzN83loo1Nr8ct9/G1q
         Dn6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721628; x=1799326428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=I8JSgG5Tdm0HwNr2lQipkrkqx8fZ1ZPQB6kB1jbBrDA=;
        b=oQ8i17XSK+RHoY37ONId0tmqwb3Fh7UDcbQttqJ/rBaFpzP7j6zobsQ6AFM6GfZKDC
         kvCJVSkD4b9PzC9PLOc7/fBvNQDkXk98stQK7HIw88Uf/cIfXNb/WpB1dGUrJHqLlOOZ
         mNh/QX12LISv6HyJDlShBqMpuLr5R7M7B9gkA+24oJxyW2NmrzNxBcNU5gW9RPvVfd0O
         ojW1mH8WGqdSkrFTqu7rEZhzpyYmv4dcQM5u6Nnk1AYFeUfmIENpc8qLdo1TFby5zTWz
         UM0Q/1SH0w3RcmlHCGS549Hp0LMdELDqoq9Ag74kTw3imXYnfexB28MydKIvVn75SYft
         prKA==
X-Gm-Message-State: AB4q+uFezMIutXIpW16xJ7/nS5Pyq4o1XtkaOhdMgHgtRbqCbhX9GYHP
	VD5bHXSK8t5YBVwln01ELTMDNQsE//pRk2yvPKLTrE1SAHX9X8ysXtYIRM45zeNSNDE=
X-Gm-Gg: AZFdTZf+u5tuNBgbqgik7fD++Td3l9ZGzWbTfuOUvCD1FcyIcJ9W7pgl9Kv2YgN9ACR
	nvpOxVtSVQ+etrP1Nl3vTt1ImWGwxpR+TC4TPaXkNNtxZ/6xKf7JuI2q8xT25EhrKpm3rSvvwq8
	w6ljCDnVPFDabm9GzctQcO4TO5+qGaePx1naSitDAugQAzEwAVHbxUUQGHv2AZuEmMMZByTQbTE
	7PwYKXGodAUy4CwusbNYD7tfKOKrn1SX69qkPs+YuZA7Re1jRE1IjYHB3iKkRz/v+I85RLYIPvD
	+/tOM3eb82A66sAZWHi/DTz9yMrQBbZDH8rLZYasZ+OOnVtje5wJIckT37kq/qcw3OA63v10loi
	zHAwTH+vQcljdU96YVFjnwzlRQ71WKEGrM6hXTLwo/2jsT3FSHyCy2/ePRFybe6qLpe7gRxgj4Q
	unx1ITFtv+SyV0+DmGy04PctjXI/raWmHsRRJxwI4Ix8HEQece3qJfVEzhJ5GNyvpHNUHjBLjFB
	GYT/d8s0/2oXcQLPFQ3tRIjBSTz3Wiur1Cd0/DtcpiOb1LvSg8lF2LBSEU2ChAoiHV3Rom41LMt
	V40QwYBun2Pa3we73AlRJXfJeuqpCbnUklp7f83r1mTbSL/85dyHqeBXhI9C3URlQ0IKukw4Nmn
	l2HwNghUMDKSinucf41nxd9H6yRI9JiPw7lKbCaKXzrZpj8/tugU5/41UZdSc18r63PqsNzt52l
	Z/jeJrotahrZ3j3Y5JAbALmfsDrFHiXAAX4XZlsvGvl8GUitRsdMRaPcInigE+PIDQZeUIEpzF1
	zbKiOsM6ZOPqRaQmoP+7Xoz3vBmDDDeK+mBT9SOCAE1S/FqtXwvJUTj3xQjSI4ADvtHFQqU0OW3
	mu3GjbbV6uevIgGZiSRdqmdI2w==
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr44577713eec.9.1798721627465;
        Thu, 31 Dec 2026 04:53:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 11/13] python3-texttable: Upgrade 1.7.7 -> 1.7.8
Date: Thu, 31 Dec 2026 04:53:34 -0800
Message-ID: <20261231125336.167904-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135232
Content-Type: text/plain; charset="utf-8"

Rounds Decimal and Fraction values exactly in integer columns.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-texttable_1.7.7.bb => python3-texttable_1.7.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.7.bb => python3-texttable_1.7.8.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.8.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.8.bb
index 6335bc6468..a0fb193c43 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.8.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "051b04e9f15b8c778189b035e9e204aaad234de04d41e09df9cc0102abcc85aa"
+SRC_URI[sha256sum] = "bfd1c41b70b793c994ac987a7b2a89628f7b3f8f1bfae5f125d8303d0e73521d"
 
 BBCLASSEXTEND = "native nativesdk"
