Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1960.1796453665697669464
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r16eMOuz;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so3959495c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453665; x=1797058465; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKoSuun7QdbTXMTl7bEYIsk+o1v/gyxMluM24Zp86Iw=;
        b=r16eMOuz002SflsIjvKiRk75MminWa233hEK/R4WrTJj1VOxXuaOWMWXz1g7pQYVAl
         PksOFX0BUc24GSihciROWqkeogGOK4fWHepDgk5RaLr9ZjFTpiSc+8l08N58NnTQMmag
         GX63/Ea9RJdPs6Y3ss1SHlWr4wh6yLqzsk7l7H69qxY2gPzpAikUGxBU776+zA0T5Fvt
         CASgD7iTHGTG3Zpf7Nwmv4v38nunPF/ucMGZ9A+4qQ0+G0T4RcfwH43WLu8C+4Z+uUMP
         IoptW3BlVXXMmc9a+uQIkmTvXYQKZ1QYRtze0u5jdUQ43ab4T/YACdehXldgOH29Lw28
         bSmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453665; x=1797058465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKoSuun7QdbTXMTl7bEYIsk+o1v/gyxMluM24Zp86Iw=;
        b=dGbwGIGyAMB+t2dakPawa5dlfvEPCWoi8ZxwscA5/A9OcrD15SRghlru18qu5p9Efw
         oJuQuXKj30ueI9sk2rHaEGpdQcbtkskzOhGVhNRtGfWAX7mqxdSd9BPWmsf2uMKdyWen
         Ri8kyWG9S3RaqAvCpCJaqID6ooHfOH1ffS8dML3hc4/8yTNYhfEgi0InsV2fpkzB/ZIu
         cFGYN/qSbTzuAqfw54+Ij/V39PthSVXuZRKWWaGK3/u1W3wXeHZhJF3PapYm2AVF4NrI
         V3Md/70Q38Sz8V3j6Dub1RE1HXTiasYCJU/6GM7G+yOBGL0vtlfAJdSQ1MxU26yHhlqB
         trxg==
X-Gm-Message-State: APuU4Z9fOxgktcquw8HpQ0T0Bt/jv/EdxNlOra3yI5mCSZIGH1MWUsVy
	KIH0MgpYHCgs9ePtNEDwV0X1yUI8AncTdcYi76bELih+9ezG0iCkKP1A5RfMOyxafw4=
X-Gm-Gg: AZFdTZebDtsIOMkIeN8tkjqLU231EwujsWcgO2/HOezBBNTnoOaB1Pkq6tjdM1EfCZw
	a/6H9GTXHsGLRMCZ709MXf/tIJ4S/KYjpqIRuQ45KO7bqJUQXDa0689Z7rLQti/Gs1xnpZJoklU
	XFt4ScaYRQVf77HASrS5HXGbMManbTdY0cQlmSc2x2DI8NJMh5Cm3rO8rM+wyghhEvys4UV+cuQ
	B1KFeyuGZkVMTTTkxobYpulpjHHSzmErzyPM0UVAl4ajFM1yWJcnpEuH1ZvX0v5f5jVN5XfcJ3Y
	CtGphMk9GruvR6kB8DBq2Z19kBDAddo31RWPFNdedqN1wjr8EKvx7zF+UGrwIb6MyRkjYzhVD24
	WgO8oz5bdrqPo8npg/Ai2v4in39UvH0pglMgcj5PkGO79ICe5ZKflnh1EIc+1Pb/WsXKAAIfOi4
	PeeNbgpHGREoGoj4EF2dUzfQoJS6tKYlk4mV3XMMFRz+AbEE/3CI4NM2VoRPerZ6ZcATnpp6iBm
	iwN/0G6xJI3Ah2SoaiQIifk7VzBey8AaLW7yvKHd2pHczTAHifnyq7PIdLNlDj9xLAN+awjJbnp
	YaqnZGtampugSJV/MEERUJ6aKkvfwWPrmcIeVIxaY73nD9hLdnHTRfEnvQMiuXBpLEwFca6xBRT
	XTiVyUk9BbtVIUwtB1c6g2aX2fLyVhdOvuzgPmDRO/nYoEJJiJya3E8gEeiQJjgdIFkXIm1TGYw
	fRV5iJUet5Bmyg6usFva5ClQo8RferSSeOXILK0Y7fI0WdoISLhgJIFoQ/MegkOpgC3rOwZt8Av
	dKqn6hcNOIbQkqECfaW+Gr0Y9a5YoLuneLILz38MvVMhcB4aC5mgNm9Xjv7yDOSAOEyUYVtdaqO
	CBeYlHZQnYYPdJMlgO0zKr/e/g==
X-Received: by 2002:a05:701b:290b:b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5d70ccb87mr4594906c88.13.1796453664881;
        Fri, 04 Dec 2026 22:54:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/5] python3-eventlet: Upgrade 0.41.3 -> 0.41.4
Date: Fri,  4 Dec 2026 22:54:18 -0800
Message-ID: <20261205065422.1022757-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
References: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134098
Content-Type: text/plain; charset="utf-8"

greendns resolves hosts-file aliases with AI_CANONNAME and imports the
real trio before greening dnspython.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb b/meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
rename to meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
index cc003096d0..3bd23ca6e1 100644
--- a/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
+++ b/meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=56472ad6de4caf50e05332a34b66e778"
 
 SRC_URI += "file://d19ad6cc086684ee74db250f5fd35227c98e678a.patch"
-SRC_URI[sha256sum] = "66d1883f276e94d040d007e99d7085e6aa5f2738c5b8783d165a137050dc8fb6"
+SRC_URI[sha256sum] = "8921bea095741145b8a075e0d1ea3395b9518512926256a41ea0cb60bd57f73b"
 
 CVE_PRODUCT = "eventlet"
 
