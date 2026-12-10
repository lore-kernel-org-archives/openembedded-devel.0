Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13822.1796875484523554628
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=POxgr1jH;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so2642149eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875484; x=1797480284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=To+9gDRxBsxsQw184qhCirLubySrNfRxWK8bZ6JZEVo=;
        b=POxgr1jHAl3+ORZJvQoc2RBveTVhSMHDQ5cZov+DPyNzKzCfaY3FqE2EhzLrBDUbWh
         KJRV7+rf4ZXBY8kD+/ilfvHZQBjzszzY3Mo5Oi9ppaa0mnbldHMcds0TlSMhxPIy9DBH
         pRTyaivHcBCZ1JfrbG7mgLP4efUOCB9RZtYd68yun/pcLwYpVxw3hSSM2nBOBF+6U0zg
         nLpNJ5AlWUH2WnaE0VvmbE5JHjL90Us+0ggYcWcaew2cwZFMpawokythwmPBWqEUj3eE
         vhCk6NRFsSF6De4ivIWSax0LXDGBzqnVAMMgbnkjJRLuRVXPhChuTXiznIgUK0DDg0ht
         BlDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875484; x=1797480284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=To+9gDRxBsxsQw184qhCirLubySrNfRxWK8bZ6JZEVo=;
        b=rALO2rVWCBSuWRYA8dYl+QeWJEnPN4+f5+qReJhNKBhAgJeBrw5abpyGb2jwxsgDhQ
         0ASiYzQ/qzccCE3rfmia2tZTnfuXj7acTmtqCF2zMyISvap7F9uJVDJ2LxrzgnZJ9VZd
         rHXy5bfYVymFzEtJo7f0J8veqXWMT7iauAb1X963FjEZcBVLGI+pUeUAZduCrC/5m3rq
         PaqLu5WUXoE03rpwXxNfclj0BlMUSvtOdkf/pQvfqesGQo9ilqUqK44wjX4PJJ9T3rqe
         /6RFQS6iYsYK1aZSPV1ja9m6Q0oHpUGvdFZZ4qCkfNTOk3PnTb7DGQMzf+KsZVTtAqpo
         cohA==
X-Gm-Message-State: AB4q+uH4uXx3Ad4L+RWfKtCmil4xyqJADbfCd6tFP8X5fH28DeswNcPJ
	HcbeKeDmLOvV2oJKnAiHOlnPuF4PRZQ9rcR1skLbxytG86pXavB6ALgmLgcsc7DGHlJsEA==
X-Gm-Gg: AZFdTZeYNaXIngE7MmhknDix4n3MHg4P0Ptnf49ntQRWjh34vuhExMlRWC93i3zejCk
	pYHvLK1y5j6SMmAnxZK91h54XHaNX1+0wvIDiZB3qoIYpxFRbX2Ktu+c6Fp5zrHaqbMSIQ3VhuP
	M63JStjpgUHnwtxjGeha1Q9NvjVo5o3BASlve012/Xskh+rGU+dbQNxQLBracp0/vNU8PWGg25F
	dPnRjLFnp4bCjxb/iorE1zP6/tJcF+SXmUj7p3a4GJd3R6os+5VshcuV6ynyPIWZiQUOG72GMR3
	ElEGmA7jMp/0jzgGZXtYbOxA6ccgpK6ctpUDDszpyfABmgKVj84eH0W/p0MroTmu7lLTxisjSt9
	wSBLNKmAJ3mpVcZUqAlpU1QNlkP189UN/R0lBBjjEsquz3UF8FCWh2zRiF2yNk0Avvn+ftTII3x
	JDf/Vqpm4k081HZsXUkQ05Ku1ew7+lf8wwohVM5mpqsjvhFeXPsvEidMzGJZurTPOv/Rx5e6xwO
	E7k1ZLbvWEE37mYHt2VnGfek+Bs1k5wKR3OpRWxiGO2yhcHstba28o4eoUsgcZEo/AioNePd7p7
	ryXraN46zFNdb1FQ9GzuDcRBBqYzNYnVaMy1SXlSMAjRCihWpOo9gOJIpVD7rcR5TxkNy9J0jCs
	rCxLzIlJT+7gvt8ezIPC64qxRcfAy/CRlo89gmpzp52cfns2vJ1jqAPYxk1TOBcz8KSZw+LmJa0
	Cz5G3FFyP2XGW0NDF2Kmi6r80WIDZXZKSjJMN+pVAQnlE+zso505ezDy3nFGkgioxpt9gdr4KzP
	ibpZU5nXSO2faBwCpc/hpfmHHnHd+2UbLj4Gc/sokU1aqiZFIMqG3ET1GEywQnt5gCSx9WI3cVV
	VTkt
X-Received: by 2002:a05:7301:5808:b0:389:cc60:a569 with SMTP id 5a478bee46e88-389cc60a835mr2250051eec.3.1796875483938;
        Wed, 09 Dec 2026 20:04:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 7/9] python3-gammu: Upgrade 3.5.1 -> 3.5.2
Date: Wed,  9 Dec 2026 20:04:32 -0800
Message-ID: <20261210040434.1701628-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134278
Content-Type: text/plain; charset="utf-8"

Only packaging and CI changes (wider binary wheel coverage).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gammu/{python3-gammu_3.5.1.bb => python3-gammu_3.5.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/gammu/{python3-gammu_3.5.1.bb => python3-gammu_3.5.2.bb} (86%)

diff --git a/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb b/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
similarity index 86%
rename from meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb
rename to meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
index b312b7eb05..c25a75ba56 100644
--- a/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb
+++ b/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
@@ -11,7 +11,7 @@ PYPI_PACKAGE_SDIST = "python_gammu"
 inherit pypi python_setuptools_build_meta pkgconfig
 
 SRC_URI += ""
-SRC_URI[sha256sum] = "d6082d685983d898f9ab6b401b96a620857bf337bf07e38b80f6b8ab08fe459a"
+SRC_URI[sha256sum] = "43a3af154e9d06b5617e9ecdfa14cf5e1d399043822f8b385244b45c11851b13"
 
 DEPENDS += "gammu python3-packaging-native"
 
