Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10356.1797657136716931127
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MoNtGzas;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a18d15c4cso4170430eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657136; x=1798261936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU5TiGrTUFPENVA8pDvpRCJ+0sYWZZOrNvCBn6g6tQI=;
        b=MoNtGzaswGxCsbhCfLzwoaWHa02Za3ToUiw4QbT8bl4Si8FzHB1Hh7WVVwTdtTYGp7
         BbBeB2Y8KcOUva2iS0Z6vXv83ru3KTibhx5PzzcpPgOKPYgkpLRVO4qBV22/afvFZciQ
         UVr24/XIE15mOjrMW02Vp9vDPl1jNAuLflSvYj/v39WgGfGuj2KVTv9/fyNJg1uC58Ob
         x5PeUtrqMlv1HORDF7o/94yGbIe/rgbTh8j2LFffqPs80NOfmtf7OUrK2WY1+hsf6Uta
         Rz4QQzx0oRp9moCEAsEJBvClDyXGo7CmKPeU+zYUXdeBMFcm11JLQ7FDaJ2I+15QFnjl
         f8Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657136; x=1798261936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BU5TiGrTUFPENVA8pDvpRCJ+0sYWZZOrNvCBn6g6tQI=;
        b=RvTTKb8VWnnom+KyUhzrzGhN4GPadV+XlCl+DSYVC63krrb+44ebhpqTK9/uiD63n+
         ta0p0ZDJgbnKxTPsKJp+t+2dQs04K5eTCt9sRX5+PUXAKu1KRksEwisNzBn3Kc0+yyn3
         Wj4H0q39CSJDf1ea4w2xPZXrxhcZSKHfstqDQjgrz0fHXfOq1LgFazRsGaoW/cc5mpem
         tcWWxd9KdIVJQNXBBfKRvB1s3G0WRVh7s8Q6e/OMaJYy02EQLp8Kpd4Tl8PMD/hpEh0w
         s0xWpWdMs4UqnsRwSWW1T1NOoUghMbyTJGa58fismz+fHp0FE5rDjombB9gKbgIQmH+G
         X0CA==
X-Gm-Message-State: AB4q+uFk9FfmXv3K9RrqFGh53w6FzFcv9O7W1vMXblmVJQdRhPpe4el9
	gAAMghTCUMr8gYTo302CkSDi2YS2OpAjfyLzRMvjj4ti/AsdV9gUGyAjijVEX7xGIdw=
X-Gm-Gg: AZFdTZftYIliIRp+AHmzih3uvLtjQpo1hCxTJFysYYij+ko0PY/oM+LZlCgwOU8DP5N
	Qo0YPq0yQ4UYIA9SIJsvC+PS6ArVC4/Py9HVW/tzSjuuuluK4qO2GWO/jKNPvorIGsWoJvZYPsz
	+xJGfyp+mkNfq386nAJYuzc/kdFrwWAA8NGcff5pjjNVDsIHa9ooinNMddnZiq2DI9zExHyyrDJ
	845KNcnGtfKLFhFRD8vOzrEb7MLuY7y6HX/c4wOIpZ3Kvn7Y+dmt8mrqKnE1yhoWTJyRoISYxuM
	ZNbkZVrfxxS3z5QYSlXjtRZ5v5/shihBsmjEnVVERJaz0EHZVSSEzh0VvlscFdKTeFtvmr/BhpS
	5IZ3KD/gJW/xcvTFxFTDCntRMywPNSC0siGBEn3LQ9eyhi47P+qL+iRtINwnUlcguSFcM8L+c1Q
	J9gBNAMVu7SM5sphB+juubKRMxI7wNZzCFQSA7bsBBd/MyfHhG6KkZwJ6lb47J64Zl/sOmV3DaW
	QFpvrLiE834xX41net2DPSaORLwqklaxUH3RRw3gCdFyptgpmKAlOGwXr+4Nk6k5wQWhhayeoFs
	o/4rFBHOC6Aj66bYjyT/RsuSi6nybYyk2ogB6UGqcGKeJRQELtp0ODmpxLGRjNEMK686RVQWkwb
	DpxEpOt2gdmEKXZvUbNxsB1MdF+IFo0iKRQMh0FlRdTG0mBcfO2obXsaO5Oz9fpu1Eh5mTeFzIA
	AI/n3mtMHIlPnKmFgSD5RHfLPTIGgIDm4atubAX5FmJz8MVUoebn32Xf/8B/WiRxcWhyWyhruf1
	PKrO2ogXijX5rW9Sd7idNEu+iXOprXgCVsui7WlBE+0sn4GidlVJNPXWiWVotnA03sXc1EkngoZ
	ShDzE5FGPi7q9VO+3Y30HO3HSA==
X-Received: by 2002:a05:7300:214b:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a9a38e5ddmr1087257eec.11.1797657136061;
        Fri, 18 Dec 2026 21:12:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 30/32] python3-types-python-dateutil: Upgrade 2.9.0.20261217 -> 2.9.0.20261218
Date: Fri, 18 Dec 2026 21:11:42 -0800
Message-ID: <20261219051144.75146-31-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134697
Content-Type: text/plain; charset="utf-8"

Stub update following typeshed's revert of making datetime generic over
tzinfo.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...61217.bb => python3-types-python-dateutil_2.9.0.20261218.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261217.bb => python3-types-python-dateutil_2.9.0.20261218.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb
rename to meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb
index 0648f069dc..f1701a8e61 100644
--- a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb
+++ b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/python/typeshed"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b6800000ce9352c"
 
-SRC_URI[sha256sum] = "43618d75843c6ef0fc49ff4456bcedec448f1ff8057bbf014faa5a39f965e5dd"
+SRC_URI[sha256sum] = "3fb5733ef1a632cbd01c478d7e73c545acc5e4734a877525c7c7f6178e28c6e9"
 
 inherit pypi python_setuptools_build_meta
 
