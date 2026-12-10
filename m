Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13828.1796875491074449750
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GMVMVr8q;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so2710751eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875490; x=1797480290; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqpWer/XEij9bFqhY9WD8rAHo3mG9BmNZceOR0HLBKI=;
        b=GMVMVr8qkLD3CtNORiqPZALhnqZ20PWBAVRUQpTdLztu+vNSV+1ucRCCRigJEu0dHW
         B2A9oEWKTdsZqpP0Wlo1KSsvwEYFVZcxRJjXHi7zUEgYxsytDm98NMYN2cNNWoYK5YUr
         T1UJKT+tm43Djfrvn3ImLHDY4+zrSPTxQE07R6OG89Bqb72RvkRvjGf/V3QLsU06Kof3
         PpMKEqNzmSJWiH4FWCXNYCk7ihCqrRfs1Qbp1Jbr4K2lN78aTvBNihgXjjr22uzzBFFg
         z+zTVz+GYWxkCm5nZ0Q6INYBdudOQpSm8YgEj1BLMnold+YqXxkYmAhWzphfvR/dH2oi
         4KmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875490; x=1797480290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqpWer/XEij9bFqhY9WD8rAHo3mG9BmNZceOR0HLBKI=;
        b=ciOmCpe0eWTrQ8F6RGieUwV06wlqsK9bwpzXuxNFTPTGfDDD0elJG3yNz0/dycXTNM
         eNmxt1N/E1K0rx4qBWqt7jBacdcQzA3AxFLGyZg0Ygof0+PbxVNscoYYqRF6KKf4C4Xl
         y03D24/iV6TmniUHxWwhwj5/v51i008X/Y0Wiadlj2TR6B6d7KI4Lpw/27emJ9AZ3Qrp
         8eM61YjFmPoFBhRnOwC++msaBbAd4VDk9dejIwY5gfVDFxhv0mG1aP1wENP4srU0AQle
         1pDPamj3au25iUFzQs+M7V81Y+XeqqpnA1RHTUFvN7JS+tE+rro6Xz0+v2FXHwfL5ZBN
         GO6Q==
X-Gm-Message-State: AB4q+uHsy6zou3HOKd0J6exk6/kGzpHeTlQkBRs7bShc/vG4qVVrH0hg
	k4g2/eGWLegRyW51Ty9ulEqfl6+AfsHc2b9N47LrESXE0C2AOLVMUtYsS/kKcXhlWb63Ng==
X-Gm-Gg: AZFdTZfkV/FBcMx7/6nXSYLgLmZuOrcUa79fXGnN1jIAI3qbdQEuIYpMu+E9ADsCnpd
	RgjDhT85D8t3z+QHHFVw5hXtjR3ore530qkfBI9Z4ahs91TIMEqR4CKH7qaccTb64ORdB6VqTGy
	7Al2RJ/KRoV59SW6cEi4367aevmxP5C/FekwRkgLRpC0scTOrFuT+gcy10n2FcmU27W8SFtFvg+
	ZyNato0fxkXHAyJEZBHfnKC4Bh6AGPCtgZdxHznXX/3kaBqzciKZ7bno+T70Yu25bAJ51ZsFEDJ
	GTTycti2S3y23ZmpfqqfpoIdmfIBEv+tEsJUaOleQOL15316w2pSLY50hdBU8sw9zvlZjigKloH
	UfR8hEWHRHsAWBNLGellM9codv7NqOpo6M/DrTcGXKkY65z0TqsJGIFNw0un6LRLXDZUV/1yiYL
	Maw/PyDcqJ1SKURW/L00WmkRs7D7/LjD7eQ4atSWZv+SXqO68HXUUKJGuEPUROpCWX8Hr6DKWdg
	R+17y1zCYDO8l7BX65227w0hAsFRovmbIvqVrMsqao/W2WRdMwJ06KuBeaSARfSR2aa4ZeFECVu
	nklNGOIMbrtmS64lzqpWv3yHJTQev6dQjFdv7g2Kxj6uVPqWZfIIyx+tr669d5JC+pa5ShOtRLS
	33WeuvF9CBj0MpBpFJAwf84q0gC4bNWR4dMgP7GLI2EDOYMdXj36N8G7MUDqnVO4A4ImbE1dUDJ
	x532ttgCU0BvDkPZAJ1/N7lE0iGwSL/9fEP55yUHCzf7fUM8YifTla4Ujaucxuq9RaYrst3DRkA
	mHdL6qoQxId4HCMxaS/3mN1lIqrIX0Eb3neVoaYogy/pAM9SOcpUh6dfv67bx8afrIZVrMuRldc
	+dXd
X-Received: by 2002:a05:7300:ea90:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389bc32a593mr4319128eec.13.1796875490409;
        Wed, 09 Dec 2026 20:04:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/12] python3-google-api-python-client: Upgrade 2.203.0 -> 2.204.0
Date: Wed,  9 Dec 2026 20:04:37 -0800
Message-ID: <20261210040446.1701695-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134284
Content-Type: text/plain; charset="utf-8"

Regenerated API discovery documents (admob, aiplatform, backupdr, batch,
chat, cloudbilling and others).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...t_2.203.0.bb => python3-google-api-python-client_2.204.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.203.0.bb => python3-google-api-python-client_2.204.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb
rename to meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb
index eb0bd05310..aad93bda4b 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/googleapis/google-api-python-client"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "1ab7d533e189950ba7d1650949cf024363c259ff471d48f4d6c9420140977092"
+SRC_URI[sha256sum] = "383e30162a18d39854ef119163b624cf31ae40473842ccc5baed2375c67abafd"
 
 inherit pypi setuptools3
 
