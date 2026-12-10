Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13709.1796875495820672014
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sI5CQOFc;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso630854eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875495; x=1797480295; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVhWZiN10wJnKAXw3o//I2p80OEpsBOmxBOBnWyYgbU=;
        b=sI5CQOFcm98oqKEeF08r7oigRePv9X6pyyupp/hmUnfXirRwAHeiFVHcbtF3AJxUn4
         Y++eE8LLiGnvvjZFEPDg1EyjASd9YeISh23vqqWeJkblQ4/vTgr7MWoxFF7XzvxusS6X
         9zz/9TLEpSWqU4/jAFodBJN9BfsDt3ln6tzre97nBfYjiVxULPwLFKlh9I9Jvyt3oFSJ
         YxPjaiKxDbnZqa9tzCFqA2WG0UOGJhf9MiPp5nvA/SGoSBsrgH9EQOr/LZKjahjL49y2
         vjQ3GxnYTEsGNUsMINIXo+H8pyTuGASNi7IQ5d1AUEO88gDLwMW327+yT5Ay9YQlVWl4
         IqAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875495; x=1797480295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVhWZiN10wJnKAXw3o//I2p80OEpsBOmxBOBnWyYgbU=;
        b=J3EeHrXZh10IwzJDyALUG3VyyJtGavM2bjO1QNUWrKP3M3JC1+iBaWy+UijLOFCvKt
         Bl4O8Mk7LWR7xXomGbjRvtWclRuZkQcJPfit3UWWmj/ZjG5/djyenCpFmPZrxNfSTTV+
         zycM/DMSN+QLXdfoCoOV+u4mKKafNpbfeDuS7+gJRZSqzcMtzz/TJ9FbhzZ3Gx/lilnJ
         dcRGSWVMbWwwO127JVaI0FJZrkWiTtyNj0l3MseJB3C4MCyj4aTs78ritwTrqaoaGqGa
         v11wOqE0o+pzuaxkLmo186DBQE4N2fSJgiKBklRq7/0Pwqdh1IQL9fG7aOgBUwBydPJO
         1jNA==
X-Gm-Message-State: AB4q+uH63t72+2ldEfYMkutleVE8MivsOP/sPehlF9scExN2tM5Q7zuI
	4TRPSZDGoSxKlT9uHEpqzVvoyS7ApXeRRqebI/WvCXHqpSoqqwJjBBFc65CotLx7oiKRxw==
X-Gm-Gg: AZFdTZeEHqSwaZ97L1ORuT2bo4A1YceKpBi072HMAEtKomMA17LHzpPpaDdouKzt0BI
	jF5R7Lqnz+39lCSOl0jOkgq6NEiqXQaoLIbpPzG4CP4OWkZPjxFuQrFPrPnq8zXYCx2ZWR654bT
	T2qY9JdYrTWVE62weAcA4SpnuMjb1pDKLu9bqT+ZQGloSVWtahIalbZ5Jol4xDcmS5So4GcV6iK
	im/wGkt0nM3+9v58XDzPkCcj+M/+176a9sl8VhtRBTrtvfTTTPraEyjVobkDvuGi2qblOG2zhbx
	gfaT0nhbTFljYeAJ4m7VRgN2Zz6iKMGWAD8UFBp4EPeET6CQ6WfrdvqRPoNWuTuqTeleiurAhAi
	2Acmn/RGfDYPBYPWxou7y7EsK7f/qEuf9ChIVwskxLV+WKH1+tn+7iKVXaCZ0cAjNhPNT/qFDf3
	/lgJKd3vfPhWn4JGWCr8DRRQyIewrNEHG7vikjsvG/ztAILcgrAvVanEkQTLBj6+E9oqvNqCQmN
	A7vdEvpQ3TGelRJVUEv65Ff2Ym+Q9b0eoX/ZG66J5vjz8LEt1R3vzPbja9Kav0wskdBrvyKVK7L
	myKEPaSzJ/oVWHhWsiCq2ceXG+gzVYw9CJxwUV5q7dIip9ke6GLQl8cllNDQOdX6lCkBkDuL8Y8
	+D1iyADbpME+ZGTdlS/xCABTV+1DNzOFZM00r9V6PwzNK+vpLuOaisifwfcPDWISIkIjUwtHLHn
	JZA13y+mmlH2HI8CEQlhCXPaAGzyVS9u+Rcb44+12BvMHva7Q7Cd0AdhX8NPk8KtkQzXZCC47KO
	dFhyb9mi4vkg4HFSIqp0LDPq3aMhNs+iqs9mDiY0+GzRbeKC37GktzW5wxHNx2PlwmLwu6jGZzV
	ZpaV
X-Received: by 2002:a05:7301:705:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389ccc14b82mr1394206eec.25.1796875495152;
        Wed, 09 Dec 2026 20:04:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/12] python3-pyproject-api: Upgrade 1.12.7 -> 1.13.0
Date: Wed,  9 Dec 2026 20:04:42 -0800
Message-ID: <20261210040446.1701695-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134289
Content-Type: text/plain; charset="utf-8"

- backend-path directories now go on the backend's sys.path instead of
  PYTHONPATH, so processes the backend starts no longer inherit them
- an in-tree backend-path whose name holds the path separator is importable

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-pyproject-api_1.12.7.bb => python3-pyproject-api_1.13.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.12.7.bb => python3-pyproject-api_1.13.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pyproject-api_1.12.7.bb b/meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pyproject-api_1.12.7.bb
rename to meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb
index 1517c01119..64221415d3 100644
--- a/meta-python/recipes-devtools/python/python3-pyproject-api_1.12.7.bb
+++ b/meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://pyproject-api.readthedocs.io"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "9ee495877e7edb77e0782d8f5523088e22a1c80e95a14c91edefb49b0e84a95c"
+SRC_URI[sha256sum] = "8e6b10ef8cd3282528e72a43174b28058e5a2e518021590e8efd37c14880c5e4"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
