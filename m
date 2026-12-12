Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32577.1797073478030784572
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EoTmp5rg;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3254402eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073477; x=1797678277; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbJB32nKpIeLFX8YcUkylv8Wi/XqEbHCfP0Hi7xwiNc=;
        b=EoTmp5rgTJdybbq4KXA6Hs/eyib9fXJwIwQUml4YFR+EeysuAoJG+UAxSLoiSi5w56
         5AYpwMuYUQmB9HZzKKvr1+af1DXmDZaMDltLJIAxcFDGGX06bFLjJ7dG4JDuxAmaBiv4
         s1MPDBuq/cVraBunK8NyolbVNfn2oXQaLXkiISA5y0SzurS5FEZche+d3o75IEXbl80D
         /irPYVCg2AzQqM39rYyQmHdqk5RmsDagVtiXivLKAcUZ9diQiqQSONdKaQtl4IX4o1y8
         Yt1Qxr4HXha8RlePAoHS9WArzUeq6DiErn0DrRMPJewr6vzhtpzZC0tcVzKVa9BW+3/4
         /d5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073477; x=1797678277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HbJB32nKpIeLFX8YcUkylv8Wi/XqEbHCfP0Hi7xwiNc=;
        b=uvw/PRGzUyZkAy/r2bigzg5rH4/PLCYbK9ZuY4CURLb9wwp2TXJ2FNiQ3zDHSzDxVJ
         EvFQrbY6aWdXiRc1Ye2HKeudRqjLlMNtWa+zvtgZNRm5ilfBAuL7/8+BHl5PBvAvX0t+
         hpozDfNn2bththhZBzf++QHpTzpPsfpWP6CNqlx7hRUKKeWf0tgQBqbBh8/WUqZdSQZj
         B/A38Nk+SUYLT7EH8Sy3dcaMdZ+Iec2erHocypZBhOkEa4oUubyBmcWJ10MYBwt5C5Lo
         ywbQC1sjXlv0fa1twUgeYBe0OiySAybqwrTMKFY1eUKRaYFm9qEgp60qY2FjPiHPu/tC
         YIHg==
X-Gm-Message-State: AB4q+uEh2OjiCPhJv8/y5E5gafarTH2JCFs11J7gtSZLERgwcvaGjaaf
	WAskCymw9MeO3/oII6t4Meg+amTcnwJ+lE8Nvfr1bqoBMIIsfmhTmeRbMiZcQu00zo8=
X-Gm-Gg: AZFdTZeJUVnyQcsEFmzpWk+cl4LNnGyekj4WJw5zfWK48U0QNwQuFK0jawNLVOhNEHP
	SpUXJIvSxPuz7MVuuIPdsOMgSdUCVhE5U6tgSdXo3YZrGkvRfbT2rkou4hB53fhMP5Bgt/KLyVz
	6RT5yx1ggFLOu5Y4LdIk0UgJPZr3VMB453Nb7NIx/DpGzc/JZMv1t0Y3qPgDr1qV1WBOlb6pmzR
	cRcb5VbYaZp7UYK2lnfK6vQvLiq5M7ab0gRIPwFZCwkKDIZCPOM6sNHgYSZsJHrBsTTIIYp0tOO
	4v60cxjl+KBUf6rYPCq4Cm9vFuJSqNpVH0ZweFlygcGitetYuLIo34De5VkMH/U8MirWwZeEtMW
	thruh2OSDe+nIGsBpgxT/O3coi/KtrrbiIll2yF7Z8VapyG1Equ4kWNFlPcHKHQwOSStr5zIpgU
	qash0zPFUDBgKB9j9w4FSr55j+voQVYZn9fJvlxl0CR8B7Ua9mM6cB79iTsxCMmg37Ps9XphWkK
	ceUOm1SW/sZX/VJXiqqwcxEDwHXc8+6U/GCbKbszXU32qWwzjhsxnIGGAcpLilA6TeAY39FM5lc
	u6Szd2xwCdbicEDewXVpw4JGtxqPLpVrcqcu9w1NErYwAYd76eg72GliUBKF5ynuTMsAYCjwGLI
	DdSjdwGdeqbVZU834ULfazGTegBygLB6xFxp8TinV9gI3S51ExoAWP/OUiA4+d6vSI5iZg+uWJD
	Rx5xdTRPnxeFU/q/cWddzAUY1oXqASA259dS/KvFP7ZEANXN3LEycOYp1hNWGcUMLZcdI4Qmdbt
	80e8o505uLqt7dOKDZvAgwFHm2TNfyr2zUa+zWQ9G6Tk6Eu3JajD67ZdNbq9+ruRYiT73mOvPXK
	FAG8uQZ9IcweFEY+exjPntqNCrPoVR4wPX8ou42iwaUpT1A=
X-Received: by 2002:a05:7301:5f16:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389f6393dbdmr1735854eec.11.1797073477408;
        Sat, 12 Dec 2026 03:04:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/16] python3-google-api-core: Upgrade 2.46.0 -> 2.46.1
Date: Sat, 12 Dec 2026 03:04:20 -0800
Message-ID: <20261212110431.3650968-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134370
Content-Type: text/plain; charset="utf-8"

- harden is_googleapis_host input guards and trailing-dot handling

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...gle-api-core_2.46.0.bb => python3-google-api-core_2.46.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.46.0.bb => python3-google-api-core_2.46.1.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-core_2.46.0.bb b/meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-google-api-core_2.46.0.bb
rename to meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb
index f88c2c6bc3..55b8db4a70 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-core_2.46.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "366e15efcac99677d83dc5f8abc3a533b9e41be771389624e307c44d60819f9b"
+SRC_URI[sha256sum] = "38799a020795873a0292d5a0a9d427639f35d817c42e43d67de06c7cfe4b4b4c"
 
 RDEPENDS:${PN} += "\
     python3-asyncio \
