Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4814.1798097504126280426
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jx637w6F;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso4673822c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097503; x=1798702303; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SpWv4dnVGUiKU8+3AbMZit2194Ah7q1wQf9JA6y+H9c=;
        b=jx637w6F0/0c0ElQlEtXjzn3wvB2rz+Y8A9q2vcplyRpIk3mokDBdZsH7VBRKXswG0
         mCTgavx2+i+AkV6FA0riRqklx9CiORFiEseX7I2VcliQeamPLv4krogy+Yt7Bsa4AVJ4
         y+Ns4sm/sERbs6mlicbaXhhkttH0b+p6bGGOuutP8Ko9FVu97OaV0d81uEH27iClAgMb
         UeZLjv6VZmYbmBQtw8Heqf1S3aGyD3OeuDS9VDUioEq0AX0zp6Ptxpz1NUFAaZXI/M3W
         QnhdmUb8T3eaKaxoCdevZPp3C9lOet/8zerhugvCZ7uD768N5duliSqY5TcFVNV1JlOq
         hyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097503; x=1798702303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SpWv4dnVGUiKU8+3AbMZit2194Ah7q1wQf9JA6y+H9c=;
        b=D//lS9q7ygg8h9ujs02lqV7EjgxdnOCWCCP+Ylcek4t2J2PQTjUr5OBaEEInQhDVth
         bTa6FhG7Mkcrqs//2OxMS6G8mi8xjPShrLbwwcbWY9RqnjfzzkppHbNyKTJcP5ZpYh9P
         gOvXheKznljfqs1K14djDNT3w59EiorGVrojpLK3CXjTVWw/sVbGz0owx2pWie8qLDOf
         4M6twoH1aR3PwavEjtne+x4IrnS65Gh/6aRLAZuTciRNtcCnLoMkGl0GQE27VrEMf2nD
         TsX3C+jhYbx3f1U3EgmVGzOjws9RDDZUf0zBIydYFEW2RZP/vemEUKU5ZurW0dtkMUN6
         E+rg==
X-Gm-Message-State: AB4q+uFVB4HEdOfqmwGLaZsx3KAWlQMPqXw9YnnUX3hST3/9Wg/nm/rP
	fL6N+3k+aImzUfl4h7ae0GQN+URSONOXxyhJU19HRqqEEzPfBUlAT5+Ou0BWQDfhszhcOv7I
X-Gm-Gg: AZFdTZe5yl+YJcu6wDYrW1JIR3jzl1Ra3vssSzc80shDeNRcAzwVQDKi70t0iHbrlgw
	H0nx+7pKYbuIQjJXckfxpz/NAcBEBONl5nTnXQsftaJ2mWWsThT5U0RlEwqaAZqQ6ttzUkLcmcW
	EIaU1mSHgxPqvv/a5a0to6cz6ZkyrCAK8bfYSERGfI3R+eLqqcWVSdpLcWVuvsA47+KCYHat5J3
	uK/whTGjdRdbew//c6JdgspIJ/uk8MeRBbx6bL4QJB/wfiQVdk8Z6e+7skk3F6uRfMQ5WRrTySQ
	Og5FreFCU4pCgEXRPVg2Rkd06A0TpgVJBOHsQpBbE/VSKW/Fblyf0F9LEvAS3NP04MajxkD7kOo
	EOSM6q5StrkmLadfVyCnSQYnzZjyXh8iIEavSbE3xG1qKZFr21gxVk8Us7mlhMcz0Ko3GnptE16
	dcUQo36jIqfNsKfuhTG/HiYLFdkVKVb3lkv8+wV2pHqrCKbu965Pr+DhkwjhPkTMQRSSNylp7YQ
	mSMKVLuVCjNXJWlwLlKtt7rKY65cDhAFHCLp2lyWdyUFoJjCHU5u14Uv9YWKj/SKJU/Qf1zoNc/
	/DfN1qAsAVA6amCcK861QbUOZQlInXZSkINOU5NfohuYhX8IMqNPtL5imuzXSygfEl8mgapkrUP
	0Q0p/9uLu02Ck2oDPgHatzP2UGRS7PVM/XoRdyD9lzSmJ1U612gWlAnNllpG5UICWsyLUDdXRRk
	5F/59W7E/sq+hMujBKIi/ufwVl7GeyfIQOhuq2Yp1qJskaR+Vy8+eqsUPoH78vYTdzgnwkB5gtF
	Wg6nhjYmDe4SJowAR+meL2cZpBuWNp0wpaZG8m6ZlrwX77vym+2zB6h4OeI/w+soTdlcxVZAUUq
	EEoZZa0/bf9Pq/3tvJwCXYwOVw==
X-Received: by 2002:a05:7023:a56:10b0:1c6:e976:ed8e with SMTP id a92af1059eb24-1c9b7132dd1mr7127582c88.13.1798097503454;
        Wed, 23 Dec 2026 23:31:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 12/17] opencl-icd-loader: Upgrade 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 23:31:17 -0800
Message-ID: <20261224073122.706848-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135013
Content-Type: text/plain; charset="utf-8"

- use the _icd2_tag dispatch fields from the headers, cl_khr_icd2.h is no
  longer needed
- fix transposed calloc arguments in khrIcdLayerAdd
- cllayerinfo reports when no layers are loaded

Matches the opencl-headers release. Add UPSTREAM_CHECK_GITTAGREGEX to
match release tags only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...cd-loader_2026.05.29.bb => opencl-icd-loader_2026.12.21.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-core/opencl/{opencl-icd-loader_2026.05.29.bb => opencl-icd-loader_2026.12.21.bb} (93%)

diff --git a/meta-oe/recipes-core/opencl/opencl-icd-loader_2026.05.29.bb b/meta-oe/recipes-core/opencl/opencl-icd-loader_2026.12.21.bb
similarity index 93%
rename from meta-oe/recipes-core/opencl/opencl-icd-loader_2026.05.29.bb
rename to meta-oe/recipes-core/opencl/opencl-icd-loader_2026.12.21.bb
index 46f7774222..14ec0f7476 100644
--- a/meta-oe/recipes-core/opencl/opencl-icd-loader_2026.05.29.bb
+++ b/meta-oe/recipes-core/opencl/opencl-icd-loader_2026.12.21.bb
@@ -12,8 +12,9 @@ DEPENDS += "opencl-headers"
 
 PROVIDES = "virtual/libopencl1"
 
-SRCREV = "b7bd2803acc779c03d96588e9ca9e9568a18698a"
+SRCREV = "0681b9e7c4dca4ce378cf09dbf299de28ff545ac"
 SRC_URI = "git://github.com/KhronosGroup/OpenCL-ICD-Loader.git;branch=main;protocol=https;tag=v${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 EXTRA_OECMAKE:append = " \
     -DOPENCL_ICD_LOADER_HEADERS_DIR=${STAGING_INCDIR} \
