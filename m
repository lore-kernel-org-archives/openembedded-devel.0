Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.652.1798569920581964016
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rOxgggVc;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so7544499c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569920; x=1799174720; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDq0MWxuwFPXaCA+v/plV4804yjOlb9vZNcJOo1WmqE=;
        b=rOxgggVc8CTSF9ccCpRWfuFLBR2/gQTLhnZ0CYHlEHQODh55PyuvHJSXJRyKe8wLNk
         gPTSyhylLRpZPPrFGTLhKz/4VJjK0jyPDX7GMTjVdUCwK2HDzfqTvxmKlIVdX2kzR8KI
         C0Fkyepf8wJdorF2Yo8VDkRfFrMFqJIv8KPohSaAILw1xuiwBbrjhJu6Fy/kO1SrkWO7
         PA3SCwF3BWgMomRmirILCz2OWyie0zSGV0+n0EskJHSH3Y7s2geml/LeQs+XWNEH/bsI
         Qi82JMdhaJNaCL99o9vEozoZ4H3KNYRBWsBv9KdMJVSUWdcHuWjMbHQfCaroHgnL5hGL
         vzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569920; x=1799174720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vDq0MWxuwFPXaCA+v/plV4804yjOlb9vZNcJOo1WmqE=;
        b=XHIXQHgADJivF3iTCS82FR8gd+Gpa7lwGPqMQNsnV9+D2ruJ0wrGb3sKZZP8ePXc8X
         pUR2omUeDM562GrrAJnQ8YAaeEvpS40HNkeyXt6MZOewYR1OmCIgOx4NtVf2qBoXIQ05
         fG81uRyUwOWcM0p1wm7H3gxeLg37X4pzWjX7SUQ1i8+NQm51XBZI+5UQRmimXnDIsGVk
         /M6u0ApJJ1Nj6pXrSQ8PoaWQtneY5cRwCZz6nNtMFPradD2pdfLmhxnDxBenevMEL8QQ
         OPSKUADMsD1V5War3JznewFQ2TO5+jxt9HoPYA+SaadlA8LPFkutORzWs+Mmyto3UEMh
         iRvQ==
X-Gm-Message-State: AB4q+uGyITa1EGvjLd+2282KIamaKZQ7X8UZGcighKan76K57I8bjSHz
	7i+OoJuG9EVPaCNpsvoBU9za42cfDk9bauecTxkCpDMzpjzWopAH43BSlbo7qmJtEI0=
X-Gm-Gg: AZFdTZdEt+PR+W4JwiyW+SDywSxYkhLy7PbjqU1I60SdQWLt0Em2SU5Ir0uBHcAgFuG
	vXPwwMxPtyJ1m/Na2XFBgelIMrfq3nYbJOjh8k5e7+zaDtNqlBrogROMLNd8jfevc42TwXzsljy
	TdnKiaQVv4yYXyuL6jPzE+JTuecbCIdLqAUwW1o8tihE40MXFGvAyJxpHu/hKYAJxduCXLSzHFZ
	cDtrP/dsdoaK5fKOS6GiZSCb/fISIDvfeu9EWBBh6ODg55b0oI8gwn+P11s7fd/Y0B2WaSfv3wS
	PMssFGs33Af8X2qiw2Qs+6mRIUFzeuxfPTTQBNk4TZP8eHPcYHME2ZbZH7ozjuwDKv+SrS3kiiG
	KySkQXJxFjE9w4FxhzZ/wJV32XmbwRCO6DPS/UslemY5qRbdmXdghIg45m0gN6pO/7puM4TyQ0N
	/QLsUwl8n9lglJCsWMCUsOZ6cYya0Z3thth1qzc/mLAxdIB8FgIrLWwhZ6K2KbNjSWHI6K+05in
	zrZXwDzVAQTEO+9/uJHf5t0v/IuNp1s+jX7nO+VqWEDLHNek5AlcolZHO4qPvDJ0MxiCuHNwZJn
	/myx4CbHp3U8DQQMesdognuOdZIci+6B3Kkv6/LIzlNPPPcqj6M4IUa3LuEn5ci5AWgwTdI2z3f
	GLJR73haeLzSGQUGJKFiUMxCQ8TOTiElle49XQRZ+HQtondXgq7JctioliV/fJTNft25ubXHTih
	uHp27QMgFw0dwCZCAQMMQwy63iu9waXbsEB31E5/5k7a22407J1E4hTmxCR+6tCnb4nAnvgmkqa
	4AT3hu8c2/iNJIxqS/eImvwDlPO9ICS/5aj4++7nIPRVxJpkBQRqcnm9n9aH7vpgTmlydRImvhI
	akBj7ZZg8vs75UXphQ==
X-Received: by 2002:a05:701a:694e:20b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c9b731b751mr23120026c88.20.1798569919914;
        Tue, 29 Dec 2026 10:45:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 8/9] python3-typer: Upgrade 0.30.1 -> 0.30.3
Date: Tue, 29 Dec 2026 10:45:09 -0800
Message-ID: <20261229184510.3644310-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135150
Content-Type: text/plain; charset="utf-8"

Fixes ignored Pydantic constraints on Decimal parameters and ignored
parsers and validators on file parameters. Files opened for parameters are
closed when parsing fails.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-typer_0.30.1.bb => python3-typer_0.30.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typer_0.30.1.bb => python3-typer_0.30.3.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-typer_0.30.1.bb b/meta-python/recipes-devtools/python/python3-typer_0.30.3.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-typer_0.30.1.bb
rename to meta-python/recipes-devtools/python/python3-typer_0.30.3.bb
index ac5c86e727..a189ff5450 100644
--- a/meta-python/recipes-devtools/python/python3-typer_0.30.1.bb
+++ b/meta-python/recipes-devtools/python/python3-typer_0.30.3.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/fastapi/typer"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=173d405eb704b1499218013178722617"
 
-SRC_URI[sha256sum] = "bd3dc915be19531d07f0414cef6b93353168238b323a310b48175d1c11aaedb0"
+SRC_URI[sha256sum] = "fff2bdd2c6e32764c61227ce9c3a631a94af0d049e8a4f01fef528ab5314b9b4"
 
 inherit pypi python_pdm ptest
 
