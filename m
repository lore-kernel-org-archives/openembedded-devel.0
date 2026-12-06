Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.495.1796519031604185915
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BmDfE+/k;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso5081563c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519031; x=1797123831; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBpr+x+/ejiL9bVxCHqMeGK9svP4gOb4nTJWB1877fk=;
        b=BmDfE+/kH8aleZRTYIj2xPqwQlIpjcd55terOXrGtOaVQ+E1NKKY4AfwW+sdIA7Vij
         LB1giLVqrVnabf/fwV6lUsCw589kQMDaZzI7OfCLkR95KGpZUwHdtMTcRlWgbYX6k8h8
         pg4wNsI5N6tFgGFiOSDCwUFwmWVrYO4pVyaQRXBp37S8RzwRhO2QJfqdF6igakDFuQ4J
         MH6oZ+ZVXfXtb/ZHqm1EnC/L6Uj9ej1VVEtqsAdzKEvLKzE+SuyPz2FfD4oreoqm3e2Z
         ALbs4ROthwFh4o931aSb1+gnnNutUXZ7OiLaiT7ysknOtCu/IXVv4kkWxGL272TYxQkU
         Hj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519031; x=1797123831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBpr+x+/ejiL9bVxCHqMeGK9svP4gOb4nTJWB1877fk=;
        b=d1jMVr2lqBzcdkmCzbBNNKLEpFPsjCoGvW4Yrjrmo2KoyHodk6lIJuDXexVOHyA2jB
         kGr8maNluaC8Rq0yuj02WMSABhGnab1vgXzmKWyifU1pbaA+EHAqDft5htkcCQ7eSTpe
         qP/GhiF8MVJ1kvL9yncbv/ECqja8qheWbXRNNghH9PRFJlqzP18UrY1OMh7xaO8UYDQE
         kDgN8g+Euyqb0+0+vngrIC5AHHZKI1hsLZqVj43v3v38EkXBjfn2kdoqNWA4xv67fhMb
         fk9u4sb2442roG+Alx8zHWk1T1Qtl5ZFQ5MUWYjtmh/t7U6ZMuoAiozWtai2r+FUC+pQ
         6sXA==
X-Gm-Message-State: APuU4Z++bfcaOX9qQZ/lsrjCADRzD0dmDzoNNMODG9P8B01xExK5SyAz
	Y60Hh1FQ2aXbUQKOZceZ+/3WxCtfpWxb+qAx4s8PgNzMb91DxvN+2UCjalYcH8OwpndzFg==
X-Gm-Gg: AZFdTZcvXAw/tOMRZdpAFg6mHfyc5pcCtvbwmtbqrJYY4iEE98zD3wiBF+HBphwicoR
	lPJUsuMqMkWjcLl99Gqd0KZmICk1uZYd57GsADmi3Bjop9jVl9Y8bX149aDSo8L1uLRMQHOi8We
	ymGRKp24IsnSgY71B0i7yInBfoHju8AXaksZOB/PHY5g/X3/u0rBO5jwMFvPMrKVM5sVNXyW3ge
	/SigaEPdY/KJb7npjogz5ZQAOFjF2vEXQlv5w+CWF8exeZmX6wFi2XLd3S9nJ/Bj46t0JT4DM6q
	P0UCzVB4tAg0NaIBtbNBoEsSvgweKckCZ4Ieyg1oG3VtN98NDc6dIsrQY6HM0N+3sF+TQhCVC9A
	5RKh2kAbp5UcJvJ5Oa58pexX9LgiqDVpl5qC8xj/joMyNNXVTkYFA7falTl5Q+4OLQ+nCtYAmeP
	8HSGZssS3I3BbkTfOHRoTAAjhHwlOnQfM9+0RoKPwuu+iM1GhxV1vyVQmENxOdQ3qrJQvdnfzj7
	yfIx5qs4VyoITgWVmw6jhaUEwhX1naSlMVONexAfE5S4BzX9/KcjVsxsSwjM0lgpFg5OawBBiZk
	LhxTY+R8TqvwAej25soca78t8aSa1P9jjaqssvkiT3ThL+XIAILy1l8aVaw1F76pFJRUOUvi6O8
	RGbt91DUY/+Xdc1Xnj5I4EJte1rsA+phIa9P2JPcrgr0P2+1/94h5GO41YDB19kH2X3M5h4YCYw
	zP63fpuHCNwmBfcvpcpHVHICtuqhcV9OLQlcdNYRJtGw3EDj7+soce8AT+kR4Lcva9DMkuURzKQ
	jcm0g2YgXKnjOAW574lK1CXObFTeNGM55xE8UNaJtemgVRcg+En0ocaYET3RJzkLAGvl0rNB+Iv
	+GqV
X-Received: by 2002:a05:7022:150a:b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b5d70f736emr8491537c88.26.1796519030580;
        Sat, 05 Dec 2026 17:03:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/9] python3-humanfriendly: Upgrade 10.0 -> 10.1
Date: Sat,  5 Dec 2026 17:03:39 -0800
Message-ID: <20261206010345.1254213-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134120
Content-Type: text/plain; charset="utf-8"

- Python 3.13 compatibility: use shlex.quote() instead of the removed
  pipes.quote()
- AutomaticSpinner.__enter__() returns self

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-humanfriendly_10.0.bb => python3-humanfriendly_10.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-humanfriendly_10.0.bb => python3-humanfriendly_10.1.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb b/meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb
rename to meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
index b1fb6947f0..e43fb0404c 100644
--- a/meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb
+++ b/meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5d178009f806c2bdd498a19be0013a7a"
 
 
-SRC_URI[sha256sum] = "6b0b831ce8f15f7300721aa49829fc4e83921a9a301cc7f606be6686a2288ddc"
+SRC_URI[sha256sum] = "d3bb27038cff25c78e64cf09b3cd55bc7016f30f8e255d11022cc5883af17784"
 
 inherit pypi setuptools3
 
