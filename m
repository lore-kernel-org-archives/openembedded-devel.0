Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34423.1798721611079045843
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o9KTITTq;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso414463eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721610; x=1799326410; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XshXYJZfKTfmZtd/VWxK15MssNapccP+GY+N7EMIq2o=;
        b=o9KTITTqFZBevsTi+4rxYTmd4H6LFOZlzTkNMsao2P52P0uZUSGjnz/zHlpeb+ydap
         f77tHaM2FlDtoEvI9wUd+jMJztCRvpeZHLpN3MZfTosE1TC58jmDjbfzCD0yAVQn3dqi
         upIZaNcEJj2Mu+Wsuvbbo9OMOQqXKZR5T8yJpxW13bo7dGI8raPqTeJ2/UA2Ugk6PnvN
         mZzbaf3VWWz5bm0fnSL+f3BnR+pOFWOVzc/A65252Ommkb2s0bvpmLkfH4b7JmMx4oFC
         1dfDkO2tYzGvlDAN1ArCsImAFZITmaP6alCAF7iSRuId5FICIbSt6xCUd+lO3hDwv+jT
         0qiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721610; x=1799326410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XshXYJZfKTfmZtd/VWxK15MssNapccP+GY+N7EMIq2o=;
        b=h0U4SYnTvdFD1w5IUZ7mAlvKKBCfIta4FDEgTCkBUZDn3jVRMNZTn8cCqAEy2Q1p9t
         f7sxBYVO0dgz7fvsAcl+X4rkZdBJFJzOrraZumYfgTjIGkNwYgFIplI0gd8EGd7pqw2o
         RrBZug7sd13FYEM6gbt4iryXsIlvlGWaUxRLNUIQe671yukRW1/a7wbkI79+EdKtTliU
         XtBL6HGEt3QkBY4Krj4zfYH00+FZLYygCIjEkwhlLV+WiCmkdVLVoQz9bnuoJEmu0B5C
         opnXkBUaH9dUABJUWQ9YGNnTNOrogaHotfy6Mv+Pz+tXy/IQmJ/rnduiifJWK0mnKIOZ
         5amw==
X-Gm-Message-State: AB4q+uG6KZ8nw0XSY6hC/sNNR8VZe9bEFCxsr1M3AuYwPTsXMOGiVbbE
	qEw4IoUMTgXMG25ofbJFazSeQ+PKZisOpvVkZbHpAoK8+jlyzRaPwaxCqDY6sW6WjNM=
X-Gm-Gg: AZFdTZdMTnWxc6HhEMChn5KZKcI1j/u3W0Tc970Mi+OaQcx8CwNZ2fWOzUQykKL28OQ
	aIjtKTYGYEAxfUc3dVETl70LSpBs3LP/uZlORY58ISKyRLX/qFDGEDxZGhJ3j44KJb5DVJkhUdo
	8IgTg6zm8z9+sCmxjSG8zE3PcIIIobPIk2pxTOkkcgz1qhc6tjyitouN+nYnJvMHTfb3+qnnfVO
	PAT8wb8Ezsrdvt/7/HmrhmiUJvyGkcLWQqJvHQk2Tv5Fdk4ZkyvtGnNI6KXa4gCKpTBJhuHp/ce
	0L+016TTgeoTJ/zaoHgf/28LKMv1wcI6iN0SId+6u/9ABl1WQw0fJQF1G8XCbytH9sTpl9W4fQq
	kZL6h2OXpSnxuyJZwY8ka3ASFLtFc6sNMipXcivhCSfJSKPRSc0rVCS0edwo++CgtcarxId5s3k
	9IaxkAHY3jqzSF0G7VPEyj6SJAtqfAKunV5gA1deuHSTSuMTVmIUN4lSNEaGHDkMWGTAADzI/WZ
	zcFVUdVFy736hthc49xn9wPJF0FkBbbZcCaoSYmioNn2YOCXWwZ29J5Nr7dmKI7aeV0Gc2/G5I6
	j23p/4NKI5GT/fi74Pfgp6adrF9Ex8WFPHfdbDO4pXMnD762FBJWK59qUi3yN4ySL/R1GDgDki0
	/ug/sKyPdZw68rsIhYf1saxrc3yG1+oM4cvLTZyx88hx+zcvhYFo9Eb1SePpApQBoXorOHFKHMo
	EnxWuJ0d5Ms5Bze1wBsuKztOKpVGnqn2dY3EV5DY7nm0iccqJHf8EW+NqcWxTuN1FmIaJqkL7vb
	9tNLEA9kpGQsqfG2eXRPK3IRGVdl95UCQkzeA+WnvgH2h0bek8WdGgCTr64HdSGw43fyXvUGa1E
	y0ynsW1YMiolMUn0Jf3sOFQe/A==
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr27132129eec.12.1798721610414;
        Thu, 31 Dec 2026 04:53:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 05/11] libpaper: Upgrade 2.3.0 -> 2.3.1
Date: Thu, 31 Dec 2026 04:53:18 -0800
Message-ID: <20261231125324.167838-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135214
Content-Type: text/plain; charset="utf-8"

Documentation of the build dependencies only, no code changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libpaper/{libpaper_2.3.0.bb => libpaper_2.3.1.bb}           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/libpaper/{libpaper_2.3.0.bb => libpaper_2.3.1.bb} (81%)

diff --git a/meta-oe/recipes-support/libpaper/libpaper_2.3.0.bb b/meta-oe/recipes-support/libpaper/libpaper_2.3.1.bb
similarity index 81%
rename from meta-oe/recipes-support/libpaper/libpaper_2.3.0.bb
rename to meta-oe/recipes-support/libpaper/libpaper_2.3.1.bb
index ed8b64b3ee..ba26edc4a7 100644
--- a/meta-oe/recipes-support/libpaper/libpaper_2.3.0.bb
+++ b/meta-oe/recipes-support/libpaper/libpaper_2.3.1.bb
@@ -2,7 +2,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI = "https://github.com/rrthomas/libpaper/releases/download/v${PV}/libpaper-${PV}.tar.gz"
-SRC_URI[sha256sum] = "882b1c7636052fc9a318caa20292b35616b588824b70e7053018262b29b1409a"
+SRC_URI[sha256sum] = "4620df57f6c9f1c95f80da63c556cb01ffbb57a77ee123f744cf97cd65f5aa84"
 
 UPSTREAM_CHECK_URI = "https://github.com/rrthomas/libpaper/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
