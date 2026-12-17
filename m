Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17957.1797503778569651664
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oqkwHC2d;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso1464661c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503778; x=1798108578; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FC4Yk9BxbAkvws/Es1em8FTqO7KVlUwS0Y2Ihkgn5xI=;
        b=oqkwHC2dZwg4wTY0OUtFPpPHWLFmaiiLGlVEHZYyzAkgDa8nSjKukPLr13l0kcq560
         S551p7ZNqUmELJEYA4ba1y6k/zpNFXWH0AViQTERXTjWcFHe4G3Zka+Hd+9fpIL0m6t9
         f7YuqD0nInL+bnQrnL2C2cYfFL+t1X6t04QDfoR7xwUSs1njHSHKbPaHduug8SVOfbSC
         0/3oi69GM3nAv8ysagvCienr3q1PNkYj8OQVO31kZCrwf/CH2QZZBGT6+vNPYRn3rvwc
         GUTvo2zYJ40EFr+MP5i1KARNFMPjd7HOXrkXEB92m3pXUN4OC9RqOdGi0xhnALPn2DD7
         yrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503778; x=1798108578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FC4Yk9BxbAkvws/Es1em8FTqO7KVlUwS0Y2Ihkgn5xI=;
        b=Ar8yAzW4ROGcM4w2Zc41vJ502uY8SbgdrZAOLRqCfwqe0A0FGofeKIeDV5u+CSdPaL
         s0NIPKU3P05GftQrY6FOGKQe+FQu0iIoC8AbayYiLnZ6RPx/f7QI9lR/Sf87s1hSXjE9
         dyKMt4GO64l070hHRv0TZ+ijceXWcig7nePItCZB43qyMwoUBX48L970JsZlQDt28p0g
         Nd/Xq4GDMwlr141Jv+U1ng26vheLbLzoTULRdMQvSBizO/F+7fLliuRqJ1K39bAFS/e/
         Y0Vvc1uPGjdiPl+h3Zqo1Qiwu/57Ne3w5YgOssdTlFG/JNkdtIA+gUp1N+1NmbLjO5Ar
         ZI5Q==
X-Gm-Message-State: AB4q+uFWEtlgPTrUP3e8+sxw7ROPPEfkFAXr5rx4EDMxc12epmhqKllb
	MHIKlKmCK4+E/O3KAubvp8a+P/QBghzPYWd7ipNFs+V1n64iG/UK+zKtPZIuWVCaI2M=
X-Gm-Gg: AZFdTZdggQHVmiYTynMj+sNVvk9iknMAat4a5Aqo4WPVgclzsk0U4g5VfCeJN31BS5z
	PGqz7+jPTPs7P2ChbR/sgor0/vc8dE11Xu4fgXscybG32seu8b12a9QnE0Ipuv61iN7X525FEpd
	6lnDityaEx0EOLZVu8Ej+cLr1EpvZQSTC6wpyNqSxH64Fv9gtK8wo/F2L9eU+oH3uH+9visnEky
	+8Vhxksl9FmCdlfD5crFoUZTUDd16JxIe52MvIQmp4u7Nd/k1j5WN7UGh5jxbyV6Hzta54Durs9
	KKZHEZD41pUGh3bZkc3kFhGYPq+snAYqbLRFYCLNBhod+fXs9YQp/fsW48llyt+DGNkLQLkwb6b
	bwOSG5dGsKJo8IjyInCT0dIKCM6zIiN7dLyClQviMnDovtzAndeDRNg+7vcubSr5EWwV3mTGxvX
	8tuMcOe8WYoO8WZeDXu5+NY6U81G5cANA94bUSzSW57aoJpuYDVH3SH5iT0riiwLMxl5iUoTv8R
	xfSDpioNBUpB6SGd9VLdNvvcXz9pZL1qdYy5Vz8r0mN0U6fyeeBV720zCly+XT7+0TISs39RIsn
	dMfmD72GHXZadg2FeQ5RJuXI31cGd5/04YQ7AxpcFw69dvDVgPLfCwGzTmMiJ1YP0gHzWlK6DOG
	OXNwPLy3OyRqymNKlflrL7dUWEiKzb5WMYh3MBZj9cdiJ+LffT2sgV7VsKP+HWx1XFFPxWJSH1F
	m2j2S3+n7zJhWt6cEsllfLNSojVZAOB5tVYUb/jDg+t2dPHEDfTJtskCsr3KTimPU5999T5CQS0
	ZvD9BJnYqzzTpJVdxD0qxK7ctHQp9s5MRwR9UwE4Yo6uch7a/3hFZ1Gm2m1hSMf/y9FgYeqsbDy
	jTz+QYbLaZoPcalo3cr/X/eeuaeOLbrbUeynpThRWduyQes=
X-Received: by 2002:a05:7300:3b2b:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38a725f4ea7mr1780298eec.22.1797503777796;
        Thu, 17 Dec 2026 02:36:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/30] python3-google-auth: Upgrade 2.63.5 -> 2.63.6
Date: Thu, 17 Dec 2026 02:35:45 -0800
Message-ID: <20261217103610.603544-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134571
Content-Type: text/plain; charset="utf-8"

Documentation only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-google-auth_2.63.5.bb => python3-google-auth_2.63.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.5.bb => python3-google-auth_2.63.6.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb
index a0de2e80b3..5c01859ded 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "bfe8f0e09f8e58e8e4c84cb05852a6ec7cfc41f843700b5ff79f3fd77e06914f"
+SRC_URI[sha256sum] = "726e51026e783101621746efabc8331ab2bf5551dd752e18f9f3af5f7e1a694f"
 
 RDEPENDS:${PN}-ptest += " \
         python3-aioresponses \
