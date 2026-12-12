Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32575.1797073475370858076
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FKAIkroi;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so2794763eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073475; x=1797678275; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4chg3NmzzDjRisEtK542k87mrDKEghVq+6owb78Ibdo=;
        b=FKAIkroiBf3DxOTi/Q4Vmi3zIoWNFZTLyUPdiHW7N0+VbA1dHA9zhg8/bzVkT6K4f8
         H6158Ii0KNPVfxsI79iSZN4d/04VNQVGZV2E+ml67yZKv9gtYamRuwtOyA65XRTa420K
         feEX4Z3tayHp1WIQ0G7HACYdlnCgdEF7Q5A1vxvaJinLvhlO84yrSV6VPRl9SLZZB8xF
         mKubWbg+ZjWvZ0w8qJvLexkk1p4a3E1OnX7rhynJGQu5c5ftqnTFXjD1EGicFaKk98sR
         dWMT/4nAC6sInXVF/IF+U8tVpFjMrUwmYxpoccwQa7GEEfvxh6i/ey4WsZDJYSGwOS+y
         kNXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073475; x=1797678275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4chg3NmzzDjRisEtK542k87mrDKEghVq+6owb78Ibdo=;
        b=IeIobC+1sLNaWyBAQZJy3s2CsqLxaivHLx8TQ671cO6BP8RXq/Wl+bU05ES00VhRWV
         P4splfAVqw51lSSZ8OlHAM9UaPBGHx2hCQ9DeKafkY/jAz5dIm/1Cov1L8yasIiLxvYx
         S24TCPawoW/fYzrVTpn9j41y9+tNbhqjuqdndfdAHAl2IKpvQNjnunsCA/PrezC+cs4V
         0Lr88UztiP81iQNVo1wNBbt5Ug0CuTGOC/yscCtZwnn8NAp1bnwp9iePxo6z7AAGHnE7
         iUlKEM+7AZEfRBVAWBejppffaYf5c3D3gMekF+J4PjXNEWVQ8dnDnDcWq1Q8joLxqPC8
         pf7g==
X-Gm-Message-State: AB4q+uHlmqI3dIIKyiM1BCzaOkBVY5S3JW+iezRIVm4ns5tI3Etye9qB
	hZiGA9Ks8Jt56kacNiUYdmpYG45mGHz6ywKToaP8wtYEBYBDAP1YaSdRYztIABP9AsU=
X-Gm-Gg: AZFdTZe5R9JwpAoPfqJE2ceiAc/IbayS4zsyZgimC/sCKOtoIJJQ2e67rvPYl9XekMd
	Eo4+N9hoYUlFvS/J3kKpKtM5vTUBgQQYKgZclU8vTSp85FUfUo0t5q3VpzvSMSI3wPtrm3pVpPK
	k9Ca6wcYCquxshTx6KrEaN0bLZg/qsWSsvdGIOrV+KcS8IYJDpVlBWJrRce7b+CxNkpZh6pBpw/
	S3TSySdT1kwbDkQfZm+5NOg0u9W24e5Qkv3vMAdajDtdAOtFMe42AujltKIgaEnvLEVH36C9ynG
	qKh0mmwcmcdRgVxomaWv0FzzDHedf+I2M+pVX4a8Pq1fYxx9ZDEhkJz9C9SleGszrS+TAxOV11Y
	c87KTCv1eCMnPfBjzbZrSN9hInPF932p+E+h9uxOXxwKWiaL1ch+DJbNizzuM2+B70VO6dAO+zJ
	Z0uOGa8yibA/qTvktZYaZnkkz30CJSGWALd8xEzCpwQINEwhKuE02QCbVviQ1MtUXxBIONqTYVK
	KgHvyffjBKZtPCgTZxOMb7XeQjZDzmpp/utQ+Y5x/hxCn9PoJX79Ngckkwi5O3iFnRRpbwVFAr6
	tCnuzknvErz+pwlJ5BIf06JvEw4fc2lh2P7kkl+aXmhm/k7vG746MFLOguHDnb4vYs2rYU+AvSI
	PJ45Uv79LSGxTo52n7AUGb0FKadKOwjPsz3Lo9dyDEB1akN7oi5xMWI7/0oLpRhkE0AEUlc/LW7
	iDcGISOCReM8ohibh+lxyCWU+hdkWHMsWZANKRx2CUwroYCscmL2GNogUk4wZRP/ALB4+Xv1ULt
	xjNzV+xMNOl7rIZQ0C4V3UEwFTx9+YXfMVfMrtgmNZ9XuMsKfjWjO/k0oLBFZWAjFVwBnkCospR
	8DTz98qH69eiyVMzK0pN4uc/fw==
X-Received: by 2002:a05:7300:bc11:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-389f61e3bdbmr1645488eec.1.1797073474713;
        Sat, 12 Dec 2026 03:04:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/16] python3-argcomplete: Upgrade 3.8.0 -> 3.9.1
Date: Sat, 12 Dec 2026 03:04:17 -0800
Message-ID: <20261212110431.3650968-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134367
Content-Type: text/plain; charset="utf-8"

- require -P for global completion discovery and protect it against local
  module imports from the current working directory
- set PYTHONSAFEPATH for shell completion processes
- keep bash from globbing quoted completions
- fix activate-global-python-argcomplete --dest with a bare directory name

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-argcomplete_3.8.0.bb => python3-argcomplete_3.9.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-argcomplete_3.8.0.bb => python3-argcomplete_3.9.1.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-argcomplete_3.8.0.bb b/meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-argcomplete_3.8.0.bb
rename to meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb
index 362aee596a..771fe7a1cf 100644
--- a/meta-python/recipes-devtools/python/python3-argcomplete_3.8.0.bb
+++ b/meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/kislyuk/argcomplete"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=2ee41112a44fe7014dce33e26468ba93"
 
-SRC_URI[sha256sum] = "0114d634013e11ac92cc329b3a7d886c3506e98ddc7bb23c99b1782aacc8b8bd"
+SRC_URI[sha256sum] = "d69812b827ca8e5fb8fdac2c2732660f23bc5aa79ff2311379ae4d0c547abbe0"
 
 
 inherit pypi python_hatchling
